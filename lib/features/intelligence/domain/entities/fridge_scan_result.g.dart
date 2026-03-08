// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fridge_scan_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FridgeScanResultImpl _$$FridgeScanResultImplFromJson(
        Map<String, dynamic> json) =>
    _$FridgeScanResultImpl(
      imagePath: json['imagePath'] as String,
      detections: (json['detections'] as List<dynamic>)
          .map((e) => FridgeDetection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$FridgeScanResultImplToJson(
        _$FridgeScanResultImpl instance) =>
    <String, dynamic>{
      'imagePath': instance.imagePath,
      'detections': instance.detections,
    };

_$FridgeDetectionImpl _$$FridgeDetectionImplFromJson(
        Map<String, dynamic> json) =>
    _$FridgeDetectionImpl(
      name: json['name'] as String,
      estimatedCount: (json['estimatedCount'] as num).toDouble(),
      confidence: (json['confidence'] as num).toDouble(),
    );

Map<String, dynamic> _$$FridgeDetectionImplToJson(
        _$FridgeDetectionImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'estimatedCount': instance.estimatedCount,
      'confidence': instance.confidence,
    };
