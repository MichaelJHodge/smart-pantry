import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/providers.dart';
import '../../../pantry/presentation/providers/pantry_notifier.dart';
import '../../../preferences/presentation/providers/preferences_notifier.dart';
import '../../domain/entities/recipe.dart';
import 'recipes_state.dart';

final recipesNotifierProvider =
    StateNotifierProvider<RecipesNotifier, RecipesState>((ref) {
  return RecipesNotifier(ref);
});

class RecipesNotifier extends StateNotifier<RecipesState> {
  RecipesNotifier(this.ref) : super(const RecipesState());

  final Ref ref;

  Future<void> generateRecipes() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final pantryItems = ref.read(pantryNotifierProvider).items;
      final preferences = ref.read(preferencesNotifierProvider).preferences;

      final recipes = await ref.read(generateRecipesUseCaseProvider).call(
            pantryItems: pantryItems,
            preferences: preferences,
          );

      state = state.copyWith(
        recipes: recipes,
        selectedRecipeIds: {},
        isLoading: false,
        lastGeneratedAt: DateTime.now(),
      );
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  void toggleSelection(Recipe recipe) {
    final selected = Set<String>.from(state.selectedRecipeIds);
    if (selected.contains(recipe.id)) {
      selected.remove(recipe.id);
    } else {
      selected.add(recipe.id);
    }

    state = state.copyWith(selectedRecipeIds: selected);
  }
}
