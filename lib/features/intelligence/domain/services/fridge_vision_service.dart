import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

import '../entities/fridge_scan_result.dart';

class FridgeVisionService {
  const FridgeVisionService();

  Future<FridgeScanResult> scanFridge(String imagePath) async {
    final labeler = ImageLabeler(
      options: ImageLabelerOptions(confidenceThreshold: 0.2),
    );
    final detections = <FridgeDetection>[];

    try {
      final inputImage = InputImage.fromFilePath(imagePath);
      final labels = await labeler.processImage(inputImage);
      final mapped = _mapLabelsToDetections(labels);
      detections.addAll(mapped);
    } catch (_) {
      // fall through to conservative fallback below
    } finally {
      await labeler.close();
    }

    if (detections.isEmpty) {
      return FridgeScanResult(imagePath: imagePath, detections: const []);
    }

    return FridgeScanResult(
      imagePath: imagePath,
      detections: detections,
    );
  }

  List<FridgeDetection> _mapLabelsToDetections(List<ImageLabel> labels) {
    final byName = <String, FridgeDetection>{};
    var sawGenericFood = false;

    for (final label in labels) {
      final text = label.label.toLowerCase();

      FridgeDetection? mapped;
      if (text.contains('food') ||
          text.contains('produce') ||
          text.contains('ingredient')) {
        sawGenericFood = true;
      }
      if (text.contains('egg')) {
        mapped = FridgeDetection(
          name: 'Eggs',
          estimatedCount: 6,
          confidence: label.confidence,
        );
      } else if (text.contains('milk') || text.contains('dairy')) {
        mapped = FridgeDetection(
          name: 'Milk',
          estimatedCount: 1,
          confidence: label.confidence,
        );
      } else if (text.contains('broccoli')) {
        mapped = FridgeDetection(
          name: 'Broccoli',
          estimatedCount: 1,
          confidence: label.confidence,
        );
      } else if (text.contains('carrot')) {
        mapped = FridgeDetection(
          name: 'Carrots',
          estimatedCount: 2,
          confidence: label.confidence,
        );
      } else if (text.contains('pepper')) {
        mapped = FridgeDetection(
          name: 'Bell Pepper',
          estimatedCount: 2,
          confidence: label.confidence,
        );
      } else if (text.contains('citrus') || text.contains('orange')) {
        mapped = FridgeDetection(
          name: 'Oranges',
          estimatedCount: 3,
          confidence: label.confidence,
        );
      } else if (text.contains('cabbage')) {
        mapped = FridgeDetection(
          name: 'Cabbage',
          estimatedCount: 1,
          confidence: label.confidence,
        );
      } else if (text.contains('fruit')) {
        mapped = FridgeDetection(
          name: 'Mixed Fruit',
          estimatedCount: 3,
          confidence: label.confidence,
        );
      } else if (text.contains('bottle') || text.contains('drink')) {
        mapped = FridgeDetection(
          name: 'Beverage',
          estimatedCount: 1,
          confidence: label.confidence,
        );
      } else if (text.contains('leaf') ||
          text.contains('lettuce') ||
          text.contains('vegetable') ||
          text.contains('produce')) {
        mapped = FridgeDetection(
          name: 'Leafy Greens',
          estimatedCount: 1,
          confidence: label.confidence,
        );
      } else if (text.contains('plant') || text.contains('brocc')) {
        mapped = FridgeDetection(
          name: 'Broccoli',
          estimatedCount: 1,
          confidence: label.confidence,
        );
      }

      if (mapped != null) {
        final existing = byName[mapped.name];
        if (existing == null || mapped.confidence > existing.confidence) {
          byName[mapped.name] = mapped;
        }
      }
    }

    if (byName.isEmpty && sawGenericFood) {
      byName['Assorted Produce'] = const FridgeDetection(
        name: 'Assorted Produce',
        estimatedCount: 2,
        confidence: 0.55,
      );
    }

    return byName.values.toList(growable: false);
  }
}
