import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/dtos/receipt_parsing_dto.dart';
import 'package:smart_pantry/core/ai/mappers/ai_domain_mappers.dart';

void main() {
  test('receipt DTO maps to receipt domain entity', () {
    final dto = ReceiptParsingDto(
      schemaVersion: 'receipt-parsing.v1',
      storeName: 'Fresh Market',
      purchaseDate: DateTime(2026, 3, 3),
      currency: 'USD',
      totalAmount: 12.5,
      items: const [
        ReceiptParsingItemDto(
          rawLineText: 'Milk 1 gal 4.99',
          normalizedName: 'Milk',
          brand: null,
          quantity: 1,
          unit: 'gal',
          pricePerUnit: 4.99,
          totalPrice: 4.99,
          category: 'Dairy',
          estimatedShelfLifeDays: 7,
          confidenceScore: 0.95,
        )
      ],
    );

    final receipt = AIDomainMappers.toReceiptEntity(dto);

    expect(receipt.storeName, 'Fresh Market');
    expect(receipt.items.length, 1);
    expect(receipt.items.first.normalizedName, 'Milk');
    expect(receipt.total, 12.5);
  });
}
