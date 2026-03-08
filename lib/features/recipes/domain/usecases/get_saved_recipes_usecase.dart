import '../entities/recipe.dart';
import '../repositories/recipes_repository.dart';

class GetSavedRecipesUseCase {
  const GetSavedRecipesUseCase(this.repository);

  final RecipesRepository repository;

  Future<List<Recipe>> call() {
    return repository.getSavedRecipes();
  }
}
