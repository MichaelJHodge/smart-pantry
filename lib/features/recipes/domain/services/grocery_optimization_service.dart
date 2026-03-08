import '../../../grocery_list/domain/entities/grocery_item.dart';
import '../../../pantry/domain/entities/pantry_item.dart';

class GroceryOptimizationService {
  const GroceryOptimizationService();

  List<GroceryItem> optimize({
    required List<GroceryItem> generated,
    required List<PantryItem> pantryItems,
  }) {
    final pantryQuantities = <String, double>{};
    for (final item in pantryItems) {
      final key = item.name.trim().toLowerCase();
      pantryQuantities[key] = (pantryQuantities[key] ?? 0) + item.quantity;
    }

    final merged = <String, GroceryItem>{};
    for (final item in generated) {
      final key = item.name.trim().toLowerCase();
      final pantryQty = pantryQuantities[key] ?? 0;
      final needed = item.quantity - pantryQty;
      pantryQuantities[key] = pantryQty - item.quantity;

      if (needed <= 0) {
        continue;
      }

      if (merged.containsKey(key)) {
        final current = merged[key]!;
        merged[key] = current.copyWith(quantity: current.quantity + needed);
      } else {
        merged[key] = item.copyWith(quantity: needed);
      }
    }

    return merged.values.toList();
  }
}
