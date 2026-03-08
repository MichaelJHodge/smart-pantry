import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/features/grocery_list/domain/entities/grocery_item.dart';
import 'package:smart_pantry/features/pantry/domain/entities/pantry_item.dart';
import 'package:smart_pantry/features/recipes/domain/services/grocery_optimization_service.dart';

void main() {
  group('GroceryOptimizationService', () {
    const service = GroceryOptimizationService();

    test('removes items fully covered by pantry', () {
      final result = service.optimize(
        generated: const [
          GroceryItem(id: '1', name: 'Eggs', quantity: 6, isPurchased: false),
        ],
        pantryItems: [
          PantryItem(
            id: 'p1',
            name: 'Eggs',
            quantity: 12,
            unit: 'pcs',
            expirationDate: DateTime(2026, 3, 10),
            category: 'Dairy',
            createdAt: DateTime(2026, 3, 1),
          ),
        ],
      );

      expect(result, isEmpty);
    });

    test('merges duplicates and subtracts pantry quantity', () {
      final result = service.optimize(
        generated: const [
          GroceryItem(id: '1', name: 'Milk', quantity: 2, isPurchased: false),
          GroceryItem(id: '2', name: 'milk', quantity: 1, isPurchased: false),
        ],
        pantryItems: [
          PantryItem(
            id: 'p1',
            name: 'Milk',
            quantity: 1,
            unit: 'L',
            expirationDate: DateTime(2026, 3, 10),
            category: 'Dairy',
            createdAt: DateTime(2026, 3, 1),
          ),
        ],
      );

      expect(result, hasLength(1));
      expect(result.first.name.toLowerCase(), 'milk');
      expect(result.first.quantity, 2);
    });
  });
}
