import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pantry_item.dart';

part 'pantry_state.freezed.dart';

@freezed
class PantryState with _$PantryState {
  const factory PantryState({
    @Default(<PantryItem>[]) List<PantryItem> items,
    @Default(false) bool isLoading,
    String? error,
  }) = _PantryState;
}
