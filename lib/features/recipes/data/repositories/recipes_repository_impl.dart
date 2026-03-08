import '../../../grocery_list/domain/entities/grocery_item.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../preferences/domain/entities/user_preferences.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/repositories/recipes_repository.dart';
import '../../domain/services/ai_service.dart';
import '../datasources/saved_recipes_local_datasource.dart';

class RecipesRepositoryImpl implements RecipesRepository {
  const RecipesRepositoryImpl(this.aiService, this.savedRecipesDataSource);

  final AIService aiService;
  final SavedRecipesLocalDataSource savedRecipesDataSource;

  @override
  Future<List<Recipe>> generateRecipes({
    required List<PantryItem> pantryItems,
    required UserPreferences preferences,
  }) {
    return aiService.generateRecipes(
        pantryItems: pantryItems, preferences: preferences);
  }

  @override
  Future<List<GroceryItem>> generateOptimizedGroceryList({
    required List<PantryItem> pantryItems,
    required List<Recipe> selectedRecipes,
  }) {
    return aiService.generateOptimizedGroceryList(
      pantryItems: pantryItems,
      selectedRecipes: selectedRecipes,
    );
  }

  @override
  Future<List<Recipe>> getSavedRecipes() {
    return savedRecipesDataSource.getSavedRecipes();
  }

  @override
  Future<void> saveRecipe(Recipe recipe) {
    return savedRecipesDataSource.saveRecipe(recipe);
  }

  @override
  Future<void> removeSavedRecipe(String recipeId) {
    return savedRecipesDataSource.removeRecipe(recipeId);
  }
}
