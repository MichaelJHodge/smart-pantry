// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumption_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConsumptionLogImpl _$$ConsumptionLogImplFromJson(Map<String, dynamic> json) =>
    _$ConsumptionLogImpl(
      id: json['id'] as String,
      pantryItemId: json['pantryItemId'] as String,
      pantryItemName: json['pantryItemName'] as String,
      quantityConsumed: (json['quantityConsumed'] as num).toDouble(),
      unit: json['unit'] as String,
      source: json['source'] as String,
      consumedAt: DateTime.parse(json['consumedAt'] as String),
    );

Map<String, dynamic> _$$ConsumptionLogImplToJson(
        _$ConsumptionLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pantryItemId': instance.pantryItemId,
      'pantryItemName': instance.pantryItemName,
      'quantityConsumed': instance.quantityConsumed,
      'unit': instance.unit,
      'source': instance.source,
      'consumedAt': instance.consumedAt.toIso8601String(),
    };
