import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../pantry/domain/entities/pantry_item.dart';
import 'price_history_entry.dart';
import 'receipt.dart';
import 'receipt_item.dart';

part 'receipt_ingestion_result.freezed.dart';
part 'receipt_ingestion_result.g.dart';

@freezed
class ReceiptIngestionResult with _$ReceiptIngestionResult {
  const factory ReceiptIngestionResult({
    required Receipt receipt,
    required List<PantryItem> pantryItemsToUpsert,
    required List<PriceHistoryEntry> priceHistoryEntries,
    @Default(<ReceiptItem>[]) List<ReceiptItem> lowConfidenceItems,
  }) = _ReceiptIngestionResult;

  factory ReceiptIngestionResult.fromJson(Map<String, dynamic> json) =>
      _$ReceiptIngestionResultFromJson(json);
}
