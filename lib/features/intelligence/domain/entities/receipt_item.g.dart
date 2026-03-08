// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipt_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReceiptItemImpl _$$ReceiptItemImplFromJson(Map<String, dynamic> json) =>
    _$ReceiptItemImpl(
      rawName: json['rawName'] as String,
      normalizedName: json['normalizedName'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String,
      price: (json['price'] as num).toDouble(),
      confidence: (json['confidence'] as num).toDouble(),
      category: json['category'] as String,
      defaultShelfLifeDays: (json['defaultShelfLifeDays'] as num).toInt(),
    );

Map<String, dynamic> _$$ReceiptItemImplToJson(_$ReceiptItemImpl instance) =>
    <String, dynamic>{
      'rawName': instance.rawName,
      'normalizedName': instance.normalizedName,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'price': instance.price,
      'confidence': instance.confidence,
      'category': instance.category,
      'defaultShelfLifeDays': instance.defaultShelfLifeDays,
    };
