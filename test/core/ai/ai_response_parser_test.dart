import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/ai_exceptions.dart';
import 'package:smart_pantry/core/ai/ai_response_parser.dart';
import 'package:smart_pantry/core/ai/schema_validator.dart';

void main() {
  late AIResponseParser parser;

  setUp(() {
    final validator = AISchemaValidator(
      schemaContentLoader: (assetPath) => File(assetPath).readAsString(),
    );
    parser = AIResponseParser(validator);
  });

  test('invalid numeric range fails for receipt confidence', () async {
    final payload = {
      'schemaVersion': 'receipt-parsing.v1',
      'storeName': 'Fresh Market',
      'purchaseDate': '2026-03-03T18:24:00Z',
      'currency': 'USD',
      'totalAmount': 42.17,
      'items': [
        {
          'rawLineText': 'Milk 1 gal 4.99',
          'normalizedName': 'Milk',
          'brand': null,
          'quantity': 1,
          'unit': 'gal',
          'pricePerUnit': 4.99,
          'totalPrice': 4.99,
          'category': 'Dairy',
          'estimatedShelfLifeDays': 7,
          'confidenceScore': 1.5
        }
      ]
    };

    expect(
      () => parser.parseReceiptParsing(jsonEncode(payload)),
      throwsA(isA<SchemaValidationException>()),
    );
  });

  test('semantic date inversion fails for weekly insight', () async {
    final payload = {
      'schemaVersion': 'weekly-waste-insight.v1',
      'weekStartDate': '2026-03-08',
      'weekEndDate': '2026-03-02',
      'totalWasteCost': 10,
      'wasteRatePercentage': 12,
      'mostWastedItems': [],
      'categoryWasteBreakdown': [],
      'behavioralInsights': [],
      'suggestedAdjustments': [],
      'pantryHealthScore': 80,
      'summaryMessage': 'ok'
    };

    expect(
      () => parser.parseWeeklyWasteInsight(jsonEncode(payload)),
      throwsA(isA<SemanticValidationException>()),
    );
  });
}
