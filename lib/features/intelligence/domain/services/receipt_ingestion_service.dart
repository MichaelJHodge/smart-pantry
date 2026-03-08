import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/ai/ai_exceptions.dart';
import '../../../../core/ai/orchestration/ai_orchestrator.dart';
import '../../../../core/ai/orchestration/ai_request.dart';
import '../../../../core/ai/orchestration/ai_result.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../entities/price_history_entry.dart';
import '../entities/receipt.dart';
import '../entities/receipt_ingestion_result.dart';
import '../entities/receipt_item.dart';

class ReceiptIngestionService {
  ReceiptIngestionService({
    required AIOrchestrator aiOrchestrator,
  })  : _uuid = const Uuid(),
        _aiOrchestrator = aiOrchestrator;

  final Uuid _uuid;
  final AIOrchestrator _aiOrchestrator;
  final _textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

  Future<void> dispose() async {
    await _textRecognizer.close();
  }

  static const _shelfLifeByCategory = {
    'Produce': 5,
    'Dairy': 7,
    'Meat': 3,
    'Frozen': 90,
    'Pantry': 180,
    'Bakery': 4,
  };
  static final _pricePattern =
      RegExp(r'(\d+(?:\.\d{2}))\s*(?:[A-Z])?\s*$', caseSensitive: false);
  static final _quantityUnitPattern = RegExp(
    r'(\d+(?:\.\d+)?)\s*(kg|g|lb|lbs|oz|l|ml|ct|pk|pack|doz)\b',
    caseSensitive: false,
  );
  static final _metaLinePattern = RegExp(
    r'^(subtotal|total|tax|change due|change|credit tend|approved|account|terminal|items sold|# items sold|auth#|ref#|tc#|balance|cash|visa|mastercard|debit)\b',
    caseSensitive: false,
  );
  static final _nonFoodNamePattern = RegExp(
    r'(shirt|towel|pins?|battery|detergent|soap|toothpaste|toothbrush|razor|lotion|shampoo|conditioner)',
    caseSensitive: false,
  );

  Future<ReceiptIngestionResult> ingestFromImage(String imagePath) async {
    final ocrText = await _extractTextFromImage(imagePath);
    if (ocrText.trim().isNotEmpty) {
      final ocrResult = ingestFromRawText(ocrText);
      if (ocrResult.pantryItemsToUpsert.isNotEmpty) {
        return ocrResult;
      }
    }

    final aiResult = await _aiOrchestrator.execute(
      ReceiptParsingRequest(
        imagePath: imagePath,
        ocrRawText: ocrText,
      ),
    );
    if (aiResult case AIFailure<Receipt>()) {
      throw AIParsingException(aiResult.error.message);
    }

    final receipt = (aiResult as AISuccess<Receipt>).data;
    final parsed = _buildResult(receipt);
    return parsed;
  }

  Future<String> _extractTextFromImage(String imagePath) async {
    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final recognized = await _textRecognizer.processImage(inputImage);
      return recognized.text;
    } catch (_) {
      return '';
    }
  }

  ReceiptIngestionResult ingestFromRawText(String rawText) {
    final lines = rawText
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);

    final items = <ReceiptItem>[];
    for (final line in lines) {
      final parsed = _parseLine(line);
      if (parsed != null) items.add(parsed);
    }

    final now = DateTime.now();
    final receipt = Receipt(
      id: _uuid.v4(),
      storeName: 'Unknown Store',
      purchasedAt: now,
      items: items,
      total: items.fold<double>(0, (sum, item) => sum + item.price),
    );

    return _buildResult(receipt);
  }

  ReceiptIngestionResult _buildResult(Receipt receipt) {
    final pantryItems = receipt.items.map((item) {
      final expiration =
          receipt.purchasedAt.add(Duration(days: item.defaultShelfLifeDays));
      return PantryItem(
        id: _uuid.v4(),
        name: item.normalizedName,
        quantity: item.quantity,
        unit: item.unit,
        expirationDate: expiration,
        category: item.category,
        createdAt: receipt.purchasedAt,
      );
    }).toList(growable: false);

    final priceEntries = receipt.items
        .map(
          (item) => PriceHistoryEntry(
            itemName: item.normalizedName,
            price: item.price,
            currency: 'USD',
            purchasedAt: receipt.purchasedAt,
            storeName: receipt.storeName,
          ),
        )
        .toList(growable: false);

    final lowConfidence = receipt.items
        .where((item) => item.confidence < 0.75)
        .toList(growable: false);

    return ReceiptIngestionResult(
      receipt: receipt,
      pantryItemsToUpsert: pantryItems,
      priceHistoryEntries: priceEntries,
      lowConfidenceItems: lowConfidence,
    );
  }

  ReceiptItem? _parseLine(String line) {
    final compact = line.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (compact.isEmpty ||
        _metaLinePattern.hasMatch(compact) ||
        !RegExp(r'[A-Za-z]').hasMatch(compact)) {
      return null;
    }

    final priceMatch = _pricePattern.firstMatch(compact);
    if (priceMatch == null) return null;

    final price = double.tryParse(priceMatch.group(1) ?? '');
    if (price == null || price <= 0) return null;

    var rawName = compact.substring(0, priceMatch.start).trim();
    rawName = rawName.replaceAll(RegExp(r'\b\d{6,}\b'), '').trim();
    rawName = rawName.replaceAll(RegExp(r'\s{2,}'), ' ').trim();
    if (rawName.isEmpty || _nonFoodNamePattern.hasMatch(rawName)) {
      return null;
    }

    var quantity = 1.0;
    var unit = 'unit';
    final qtyUnit = _quantityUnitPattern.firstMatch(rawName);
    if (qtyUnit != null) {
      quantity = double.tryParse(qtyUnit.group(1) ?? '1') ?? 1;
      unit = (qtyUnit.group(2) ?? 'unit').toLowerCase();
      rawName = rawName.replaceFirst(qtyUnit.group(0)!, '').trim();
    }

    if (rawName.isEmpty) return null;

    final normalizedName = _normalizeName(rawName);
    final category = _categoryFor(normalizedName);

    return ReceiptItem(
      rawName: rawName,
      normalizedName: normalizedName,
      quantity: quantity,
      unit: unit,
      price: price,
      confidence: _lineConfidence(compact),
      category: category,
      defaultShelfLifeDays: _shelfLifeByCategory[category] ?? 7,
    );
  }

  double _lineConfidence(String line) {
    final hasPrice = _pricePattern.hasMatch(line);
    final hasName = RegExp(r'[A-Za-z]{3,}').hasMatch(line);
    final hasQuantity = _quantityUnitPattern.hasMatch(line);
    if (hasPrice && hasName && hasQuantity) return 0.92;
    if (hasPrice && hasName) return 0.84;
    if (hasPrice || hasName) return 0.72;
    return 0.45;
  }

  String _normalizeName(String input) {
    final lowered = input.toLowerCase().trim();
    const aliases = {
      'whole milk': 'Milk',
      '2% milk': 'Milk',
      'roma tomato': 'Tomato',
      'baby spinach': 'Spinach',
      'greek yog': 'Greek yogurt',
    };
    final canonical = aliases[lowered] ?? lowered;
    return canonical
        .split(' ')
        .where((chunk) => chunk.isNotEmpty)
        .map((chunk) => '${chunk[0].toUpperCase()}${chunk.substring(1)}')
        .join(' ');
  }

  String _categoryFor(String normalizedName) {
    final name = normalizedName.toLowerCase();
    if (name.contains('milk') ||
        name.contains('yogurt') ||
        name.contains('cheese')) {
      return 'Dairy';
    }
    if (name.contains('chicken') ||
        name.contains('beef') ||
        name.contains('fish')) {
      return 'Meat';
    }
    if (name.contains('spinach') ||
        name.contains('tomato') ||
        name.contains('apple')) {
      return 'Produce';
    }
    if (name.contains('bread')) return 'Bakery';
    if (name.contains('frozen')) return 'Frozen';
    return 'Pantry';
  }
}
