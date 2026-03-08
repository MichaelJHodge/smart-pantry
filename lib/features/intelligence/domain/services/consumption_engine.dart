import 'package:uuid/uuid.dart';

import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../recipes/domain/entities/recipe.dart';
import '../entities/consumption_log.dart';

class ConsumptionEngine {
  ConsumptionEngine() : _uuid = const Uuid();

  final Uuid _uuid;

  ({List<PantryItem> updatedPantry, List<ConsumptionLog> logs})
      applyCookedRecipe({
    required Recipe recipe,
    required List<PantryItem> pantryItems,
    required double consumptionRatio,
  }) {
    final normalizedIngredients =
        recipe.ingredients.map((e) => e.toLowerCase()).toList(growable: false);
    final logs = <ConsumptionLog>[];

    final updated = pantryItems.map((item) {
      if (!normalizedIngredients.contains(item.name.toLowerCase())) return item;

      final consumed =
          (item.quantity * consumptionRatio).clamp(0, item.quantity).toDouble();
      final remaining =
          (item.quantity - consumed).clamp(0, double.infinity).toDouble();

      logs.add(
        ConsumptionLog(
          id: _uuid.v4(),
          pantryItemId: item.id,
          pantryItemName: item.name,
          quantityConsumed: consumed,
          unit: item.unit,
          source: 'recipe:${recipe.id}',
          consumedAt: DateTime.now(),
        ),
      );

      return item.copyWith(quantity: remaining);
    }).toList(growable: false);

    return (updatedPantry: updated, logs: logs);
  }
}
