import '../repositories/recipes_repository.dart';

class RemoveSavedRecipeUseCase {
  const RemoveSavedRecipeUseCase(this.repository);

  final RecipesRepository repository;

  Future<void> call(String recipeId) {
    return repository.removeSavedRecipe(recipeId);
  }
}
