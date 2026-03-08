import '../../../grocery_list/domain/entities/grocery_item.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../entities/recipe.dart';
import '../repositories/recipes_repository.dart';

class GenerateOptimizedGroceryListUseCase {
  const GenerateOptimizedGroceryListUseCase(this.repository);

  final RecipesRepository repository;

  Future<List<GroceryItem>> call({
    required List<PantryItem> pantryItems,
    required List<Recipe> selectedRecipes,
  }) {
    return repository.generateOptimizedGroceryList(
      pantryItems: pantryItems,
      selectedRecipes: selectedRecipes,
    );
  }
}
