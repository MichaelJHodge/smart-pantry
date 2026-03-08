// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'depletion_prediction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DepletionPredictionImpl _$$DepletionPredictionImplFromJson(
        Map<String, dynamic> json) =>
    _$DepletionPredictionImpl(
      pantryItemId: json['pantryItemId'] as String,
      pantryItemName: json['pantryItemName'] as String,
      likelyLow: json['likelyLow'] as bool,
      averageDailyUsage: (json['averageDailyUsage'] as num).toDouble(),
      estimatedDaysRemaining: (json['estimatedDaysRemaining'] as num).toInt(),
      message: json['message'] as String,
    );

Map<String, dynamic> _$$DepletionPredictionImplToJson(
        _$DepletionPredictionImpl instance) =>
    <String, dynamic>{
      'pantryItemId': instance.pantryItemId,
      'pantryItemName': instance.pantryItemName,
      'likelyLow': instance.likelyLow,
      'averageDailyUsage': instance.averageDailyUsage,
      'estimatedDaysRemaining': instance.estimatedDaysRemaining,
      'message': instance.message,
    };
