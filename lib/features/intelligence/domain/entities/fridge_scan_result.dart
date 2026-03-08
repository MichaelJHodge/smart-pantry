import 'package:freezed_annotation/freezed_annotation.dart';

part 'fridge_scan_result.freezed.dart';
part 'fridge_scan_result.g.dart';

@freezed
class FridgeScanResult with _$FridgeScanResult {
  const factory FridgeScanResult({
    required String imagePath,
    required List<FridgeDetection> detections,
  }) = _FridgeScanResult;

  factory FridgeScanResult.fromJson(Map<String, dynamic> json) =>
      _$FridgeScanResultFromJson(json);
}

@freezed
class FridgeDetection with _$FridgeDetection {
  const factory FridgeDetection({
    required String name,
    required double estimatedCount,
    required double confidence,
  }) = _FridgeDetection;

  factory FridgeDetection.fromJson(Map<String, dynamic> json) =>
      _$FridgeDetectionFromJson(json);
}
