import 'package:freezed_annotation/freezed_annotation.dart';

import 'receipt_item.dart';

part 'receipt.freezed.dart';
part 'receipt.g.dart';

@freezed
class Receipt with _$Receipt {
  const factory Receipt({
    required String id,
    required String storeName,
    required DateTime purchasedAt,
    required List<ReceiptItem> items,
    required double total,
  }) = _Receipt;

  factory Receipt.fromJson(Map<String, dynamic> json) =>
      _$ReceiptFromJson(json);
}
