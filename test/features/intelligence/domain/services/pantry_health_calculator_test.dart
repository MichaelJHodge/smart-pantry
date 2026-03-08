import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/features/intelligence/domain/services/pantry_health_calculator.dart';
import 'package:smart_pantry/features/pantry/domain/entities/pantry_item.dart';

void main() {
  test('PantryHealthCalculator penalizes out-of-stock staples', () {
    const calculator = PantryHealthCalculator();

    final score = calculator.calculate(
      pantryItems: [
        PantryItem(
          id: 'p1',
          name: 'Milk',
          quantity: 0,
          unit: 'l',
          expirationDate: DateTime(2026, 3, 10),
          category: 'Dairy',
          createdAt: DateTime(2026, 3, 1),
          isStaple: true,
        ),
      ],
      wasteEvents: const [],
    );

    expect(score.overstockPenalty, greaterThan(0));
  });
}
