import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/recipe.dart';

part 'recipes_state.freezed.dart';

@freezed
class RecipesState with _$RecipesState {
  const factory RecipesState({
    @Default(<Recipe>[]) List<Recipe> recipes,
    @Default(<String>{}) Set<String> selectedRecipeIds,
    @Default(false) bool isLoading,
    DateTime? lastGeneratedAt,
    String? error,
  }) = _RecipesState;
}
