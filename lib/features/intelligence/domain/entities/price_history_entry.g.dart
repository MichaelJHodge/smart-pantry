// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_history_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PriceHistoryEntryImpl _$$PriceHistoryEntryImplFromJson(
        Map<String, dynamic> json) =>
    _$PriceHistoryEntryImpl(
      itemName: json['itemName'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      purchasedAt: DateTime.parse(json['purchasedAt'] as String),
      storeName: json['storeName'] as String,
    );

Map<String, dynamic> _$$PriceHistoryEntryImplToJson(
        _$PriceHistoryEntryImpl instance) =>
    <String, dynamic>{
      'itemName': instance.itemName,
      'price': instance.price,
      'currency': instance.currency,
      'purchasedAt': instance.purchasedAt.toIso8601String(),
      'storeName': instance.storeName,
    };
