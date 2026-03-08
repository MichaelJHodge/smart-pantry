import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/providers.dart';
import '../../domain/entities/recipe.dart';

class SavedRecipesState {
  const SavedRecipesState({
    this.recipes = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Recipe> recipes;
  final bool isLoading;
  final String? error;

  SavedRecipesState copyWith({
    List<Recipe>? recipes,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return SavedRecipesState(
      recipes: recipes ?? this.recipes,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

final savedRecipesNotifierProvider =
    StateNotifierProvider<SavedRecipesNotifier, SavedRecipesState>((ref) {
  return SavedRecipesNotifier(ref)..load();
});

class SavedRecipesNotifier extends StateNotifier<SavedRecipesState> {
  SavedRecipesNotifier(this.ref) : super(const SavedRecipesState());

  final Ref ref;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final recipes = await ref.read(getSavedRecipesUseCaseProvider).call();
      state = state.copyWith(isLoading: false, recipes: recipes);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  bool isSaved(String recipeId) {
    return state.recipes.any((recipe) => recipe.id == recipeId);
  }

  Future<void> toggleSaved(Recipe recipe) async {
    try {
      if (isSaved(recipe.id)) {
        await ref.read(removeSavedRecipeUseCaseProvider).call(recipe.id);
      } else {
        await ref.read(saveRecipeUseCaseProvider).call(recipe);
      }
      await load();
    } catch (error) {
      state = state.copyWith(error: error.toString());
    }
  }
}
