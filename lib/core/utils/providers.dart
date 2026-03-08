import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/grocery_list/data/datasources/grocery_list_local_datasource.dart';
import '../../features/grocery_list/data/repositories/grocery_list_repository_impl.dart';
import '../../features/grocery_list/domain/repositories/grocery_list_repository.dart';
import '../../features/grocery_list/domain/usecases/get_grocery_items_usecase.dart';
import '../../features/grocery_list/domain/usecases/replace_grocery_items_usecase.dart';
import '../../features/grocery_list/domain/usecases/save_grocery_item_usecase.dart';
import '../../features/pantry/data/datasources/pantry_local_datasource.dart';
import '../../features/pantry/data/repositories/pantry_repository_impl.dart';
import '../../features/pantry/domain/repositories/pantry_repository.dart';
import '../../features/pantry/domain/usecases/delete_pantry_item_usecase.dart';
import '../../features/pantry/domain/usecases/get_pantry_items_usecase.dart';
import '../../features/pantry/domain/usecases/save_pantry_item_usecase.dart';
import '../../features/preferences/data/datasources/preferences_local_datasource.dart';
import '../../features/preferences/data/repositories/preferences_repository_impl.dart';
import '../../features/preferences/domain/repositories/preferences_repository.dart';
import '../../features/preferences/domain/usecases/get_preferences_usecase.dart';
import '../../features/preferences/domain/usecases/save_preferences_usecase.dart';
import '../../features/recipes/data/datasources/openai_ai_provider.dart';
import '../../features/recipes/data/datasources/saved_recipes_local_datasource.dart';
import '../../features/recipes/data/repositories/recipes_repository_impl.dart';
import '../../features/recipes/domain/repositories/recipes_repository.dart';
import '../../features/recipes/domain/services/ai_service.dart';
import '../../features/recipes/domain/services/grocery_optimization_service.dart';
import '../../features/recipes/domain/usecases/generate_optimized_grocery_list_usecase.dart';
import '../../features/recipes/domain/usecases/generate_recipes_usecase.dart';
import '../../features/recipes/domain/usecases/get_saved_recipes_usecase.dart';
import '../../features/recipes/domain/usecases/remove_saved_recipe_usecase.dart';
import '../../features/recipes/domain/usecases/save_recipe_usecase.dart';
import '../network/ai_provider.dart';
import '../network/dio_client.dart';
import 'local_db.dart';

final pantryLocalDataSourceProvider = Provider<PantryLocalDataSource>((ref) {
  final isar = ref.watch(isarProvider);
  return PantryLocalDataSource(isar);
});

final groceryLocalDataSourceProvider =
    Provider<GroceryListLocalDataSource>((ref) {
  final isar = ref.watch(isarProvider);
  return GroceryListLocalDataSource(isar);
});

final preferencesLocalDataSourceProvider =
    Provider<PreferencesLocalDataSource>((ref) {
  final isar = ref.watch(isarProvider);
  return PreferencesLocalDataSource(isar);
});

final pantryRepositoryProvider = Provider<PantryRepository>((ref) {
  return PantryRepositoryImpl(ref.watch(pantryLocalDataSourceProvider));
});

final groceryRepositoryProvider = Provider<GroceryListRepository>((ref) {
  return GroceryListRepositoryImpl(ref.watch(groceryLocalDataSourceProvider));
});

final preferencesRepositoryProvider = Provider<PreferencesRepository>((ref) {
  return PreferencesRepositoryImpl(
      ref.watch(preferencesLocalDataSourceProvider));
});

final aiProvider = Provider<AIProvider>((ref) {
  return OpenAIAIProvider(ref.watch(dioProvider));
});

final groceryOptimizationServiceProvider =
    Provider<GroceryOptimizationService>((ref) {
  return const GroceryOptimizationService();
});

final aiServiceProvider = Provider<AIService>((ref) {
  return AIService(
    ref.watch(aiProvider),
    ref.watch(groceryOptimizationServiceProvider),
  );
});

final savedRecipesLocalDataSourceProvider =
    Provider<SavedRecipesLocalDataSource>((ref) {
  return SavedRecipesLocalDataSource();
});

final recipesRepositoryProvider = Provider<RecipesRepository>((ref) {
  return RecipesRepositoryImpl(
    ref.watch(aiServiceProvider),
    ref.watch(savedRecipesLocalDataSourceProvider),
  );
});

final getPantryItemsUseCaseProvider = Provider<GetPantryItemsUseCase>((ref) {
  return GetPantryItemsUseCase(ref.watch(pantryRepositoryProvider));
});

final savePantryItemUseCaseProvider = Provider<SavePantryItemUseCase>((ref) {
  return SavePantryItemUseCase(ref.watch(pantryRepositoryProvider));
});

final deletePantryItemUseCaseProvider =
    Provider<DeletePantryItemUseCase>((ref) {
  return DeletePantryItemUseCase(ref.watch(pantryRepositoryProvider));
});

final getPreferencesUseCaseProvider = Provider<GetPreferencesUseCase>((ref) {
  return GetPreferencesUseCase(ref.watch(preferencesRepositoryProvider));
});

final savePreferencesUseCaseProvider = Provider<SavePreferencesUseCase>((ref) {
  return SavePreferencesUseCase(ref.watch(preferencesRepositoryProvider));
});

final generateRecipesUseCaseProvider = Provider<GenerateRecipesUseCase>((ref) {
  return GenerateRecipesUseCase(ref.watch(recipesRepositoryProvider));
});

final generateOptimizedGroceryListUseCaseProvider =
    Provider<GenerateOptimizedGroceryListUseCase>((ref) {
  return GenerateOptimizedGroceryListUseCase(
      ref.watch(recipesRepositoryProvider));
});

final getSavedRecipesUseCaseProvider = Provider<GetSavedRecipesUseCase>((ref) {
  return GetSavedRecipesUseCase(ref.watch(recipesRepositoryProvider));
});

final saveRecipeUseCaseProvider = Provider<SaveRecipeUseCase>((ref) {
  return SaveRecipeUseCase(ref.watch(recipesRepositoryProvider));
});

final removeSavedRecipeUseCaseProvider =
    Provider<RemoveSavedRecipeUseCase>((ref) {
  return RemoveSavedRecipeUseCase(ref.watch(recipesRepositoryProvider));
});

final getGroceryItemsUseCaseProvider = Provider<GetGroceryItemsUseCase>((ref) {
  return GetGroceryItemsUseCase(ref.watch(groceryRepositoryProvider));
});

final saveGroceryItemUseCaseProvider = Provider<SaveGroceryItemUseCase>((ref) {
  return SaveGroceryItemUseCase(ref.watch(groceryRepositoryProvider));
});

final replaceGroceryItemsUseCaseProvider =
    Provider<ReplaceGroceryItemsUseCase>((ref) {
  return ReplaceGroceryItemsUseCase(ref.watch(groceryRepositoryProvider));
});
