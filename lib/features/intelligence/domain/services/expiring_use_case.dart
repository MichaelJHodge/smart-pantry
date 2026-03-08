import '../../../../core/utils/expiration_utils.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../recipes/domain/entities/recipe.dart';

class ExpiringUseCase {
  const ExpiringUseCase();

  List<Recipe> rankByExpiringUtilization({
    required List<Recipe> recipes,
    required List<PantryItem> pantryItems,
  }) {
    final expiringItems = pantryItems
        .where((item) =>
            ExpirationUtils.statusFor(item.expirationDate) !=
            ExpirationStatus.safe)
        .map((item) => item.name.toLowerCase())
        .toSet();

    final scored = recipes.map((recipe) {
      final usedExpiring = recipe.ingredients.where(
        (ingredient) => expiringItems.contains(ingredient.toLowerCase()),
      );
      final utilization = recipe.ingredients.isEmpty
          ? 0.0
          : usedExpiring.length / recipe.ingredients.length;
      return (recipe, utilization);
    }).toList(growable: false);

    scored.sort((a, b) => b.$2.compareTo(a.$2));
    return scored.map((pair) => pair.$1).toList(growable: false);
  }
}
