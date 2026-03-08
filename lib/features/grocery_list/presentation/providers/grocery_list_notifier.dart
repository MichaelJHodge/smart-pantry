import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/providers.dart';
import '../../../pantry/presentation/providers/pantry_notifier.dart';
import '../../../recipes/domain/entities/recipe.dart';
import '../../../recipes/presentation/providers/recipes_notifier.dart';
import '../../domain/entities/grocery_item.dart';
import 'grocery_list_state.dart';

final groceryListNotifierProvider =
    StateNotifierProvider<GroceryListNotifier, GroceryListState>((ref) {
  return GroceryListNotifier(ref)..load();
});

class GroceryListNotifier extends StateNotifier<GroceryListState> {
  GroceryListNotifier(this.ref) : super(const GroceryListState());

  final Ref ref;
  final _uuid = const Uuid();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final items = await ref.read(getGroceryItemsUseCaseProvider).call();
      state = state.copyWith(items: items, isLoading: false);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  Future<void> addManualItem(String name, double quantity) async {
    final item = GroceryItem(
        id: _uuid.v4(), name: name, quantity: quantity, isPurchased: false);
    await ref.read(saveGroceryItemUseCaseProvider).call(item);
    final items = await ref.read(getGroceryItemsUseCaseProvider).call();
    state = state.copyWith(
        items: items, isLoading: false, showOptimizedBanner: false);
  }

  Future<void> togglePurchased(GroceryItem item) async {
    await ref
        .read(saveGroceryItemUseCaseProvider)
        .call(item.copyWith(isPurchased: !item.isPurchased));
    final items = await ref.read(getGroceryItemsUseCaseProvider).call();
    state = state.copyWith(items: items, isLoading: false);
  }

  Future<void> generateFromSelectedRecipes() async {
    final recipesState = ref.read(recipesNotifierProvider);
    final selectedRecipes = recipesState.recipes
        .where((recipe) => recipesState.selectedRecipeIds.contains(recipe.id))
        .toList();
    await generateFromRecipes(selectedRecipes);
  }

  Future<void> generateFromRecipes(List<Recipe> selectedRecipes) async {
    if (selectedRecipes.isEmpty) {
      state = state.copyWith(error: 'Select at least one recipe first.');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final pantryItems = ref.read(pantryNotifierProvider).items;

      final groceries =
          await ref.read(generateOptimizedGroceryListUseCaseProvider).call(
                pantryItems: pantryItems,
                selectedRecipes: selectedRecipes,
              );

      await ref.read(replaceGroceryItemsUseCaseProvider).call(groceries);
      final items = await ref.read(getGroceryItemsUseCaseProvider).call();
      state = state.copyWith(
        items: items,
        isLoading: false,
        showOptimizedBanner: true,
      );
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }
}
