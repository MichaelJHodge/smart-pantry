import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/user_preferences.dart';

part 'preferences_state.freezed.dart';

@freezed
class PreferencesState with _$PreferencesState {
  const factory PreferencesState({
    @Default(UserPreferences()) UserPreferences preferences,
    @Default(false) bool isLoading,
    String? error,
  }) = _PreferencesState;
}
