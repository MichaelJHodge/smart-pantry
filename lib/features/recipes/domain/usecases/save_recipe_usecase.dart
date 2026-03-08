import '../entities/recipe.dart';
import '../repositories/recipes_repository.dart';

class SaveRecipeUseCase {
  const SaveRecipeUseCase(this.repository);

  final RecipesRepository repository;

  Future<void> call(Recipe recipe) {
    return repository.saveRecipe(recipe);
  }
}
