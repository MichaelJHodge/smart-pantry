import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/grocery_item.dart';

part 'grocery_list_state.freezed.dart';

@freezed
class GroceryListState with _$GroceryListState {
  const factory GroceryListState({
    @Default(<GroceryItem>[]) List<GroceryItem> items,
    @Default(false) bool isLoading,
    @Default(false) bool showOptimizedBanner,
    String? error,
  }) = _GroceryListState;
}
