import '../../../grocery_list/domain/entities/grocery_item.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../preferences/domain/entities/user_preferences.dart';
import '../entities/recipe.dart';

abstract class RecipesRepository {
  Future<List<Recipe>> generateRecipes({
    required List<PantryItem> pantryItems,
    required UserPreferences preferences,
  });

  Future<List<GroceryItem>> generateOptimizedGroceryList({
    required List<PantryItem> pantryItems,
    required List<Recipe> selectedRecipes,
  });

  Future<List<Recipe>> getSavedRecipes();

  Future<void> saveRecipe(Recipe recipe);

  Future<void> removeSavedRecipe(String recipeId);
}
