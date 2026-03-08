// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'waste_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WasteEventImpl _$$WasteEventImplFromJson(Map<String, dynamic> json) =>
    _$WasteEventImpl(
      id: json['id'] as String,
      pantryItemId: json['pantryItemId'] as String,
      itemName: json['itemName'] as String,
      category: json['category'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      estimatedCost: (json['estimatedCost'] as num).toDouble(),
      expiredAt: DateTime.parse(json['expiredAt'] as String),
      removedAt: DateTime.parse(json['removedAt'] as String),
    );

Map<String, dynamic> _$$WasteEventImplToJson(_$WasteEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pantryItemId': instance.pantryItemId,
      'itemName': instance.itemName,
      'category': instance.category,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'estimatedCost': instance.estimatedCost,
      'expiredAt': instance.expiredAt.toIso8601String(),
      'removedAt': instance.removedAt.toIso8601String(),
    };
