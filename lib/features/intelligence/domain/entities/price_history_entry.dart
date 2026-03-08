import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_history_entry.freezed.dart';
part 'price_history_entry.g.dart';

@freezed
class PriceHistoryEntry with _$PriceHistoryEntry {
  const factory PriceHistoryEntry({
    required String itemName,
    required double price,
    required String currency,
    required DateTime purchasedAt,
    required String storeName,
  }) = _PriceHistoryEntry;

  factory PriceHistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$PriceHistoryEntryFromJson(json);
}
