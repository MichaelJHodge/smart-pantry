import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../preferences/domain/entities/user_preferences.dart';
import '../entities/recipe.dart';
import '../repositories/recipes_repository.dart';

class GenerateRecipesUseCase {
  const GenerateRecipesUseCase(this.repository);

  final RecipesRepository repository;

  Future<List<Recipe>> call({
    required List<PantryItem> pantryItems,
    required UserPreferences preferences,
  }) {
    return repository.generateRecipes(pantryItems: pantryItems, preferences: preferences);
  }
}
