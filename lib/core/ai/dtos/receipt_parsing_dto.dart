class ReceiptParsingDto {
  const ReceiptParsingDto({
    required this.schemaVersion,
    required this.storeName,
    required this.purchaseDate,
    required this.currency,
    required this.totalAmount,
    required this.items,
  });

  final String schemaVersion;
  final String? storeName;
  final DateTime? purchaseDate;
  final String? currency;
  final double? totalAmount;
  final List<ReceiptParsingItemDto> items;
}

class ReceiptParsingItemDto {
  const ReceiptParsingItemDto({
    required this.rawLineText,
    required this.normalizedName,
    required this.brand,
    required this.quantity,
    required this.unit,
    required this.pricePerUnit,
    required this.totalPrice,
    required this.category,
    required this.estimatedShelfLifeDays,
    required this.confidenceScore,
  });

  final String rawLineText;
  final String? normalizedName;
  final String? brand;
  final double quantity;
  final String unit;
  final double? pricePerUnit;
  final double? totalPrice;
  final String category;
  final int estimatedShelfLifeDays;
  final double confidenceScore;
}
