// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipt_ingestion_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReceiptIngestionResultImpl _$$ReceiptIngestionResultImplFromJson(
        Map<String, dynamic> json) =>
    _$ReceiptIngestionResultImpl(
      receipt: Receipt.fromJson(json['receipt'] as Map<String, dynamic>),
      pantryItemsToUpsert: (json['pantryItemsToUpsert'] as List<dynamic>)
          .map((e) => PantryItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      priceHistoryEntries: (json['priceHistoryEntries'] as List<dynamic>)
          .map((e) => PriceHistoryEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      lowConfidenceItems: (json['lowConfidenceItems'] as List<dynamic>?)
              ?.map((e) => ReceiptItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ReceiptItem>[],
    );

Map<String, dynamic> _$$ReceiptIngestionResultImplToJson(
        _$ReceiptIngestionResultImpl instance) =>
    <String, dynamic>{
      'receipt': instance.receipt,
      'pantryItemsToUpsert': instance.pantryItemsToUpsert,
      'priceHistoryEntries': instance.priceHistoryEntries,
      'lowConfidenceItems': instance.lowConfidenceItems,
    };
