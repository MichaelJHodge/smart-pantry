import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/providers.dart';
import '../../domain/entities/user_preferences.dart';
import 'preferences_state.dart';

final preferencesNotifierProvider =
    StateNotifierProvider<PreferencesNotifier, PreferencesState>((ref) {
  return PreferencesNotifier(ref)..load();
});

class PreferencesNotifier extends StateNotifier<PreferencesState> {
  PreferencesNotifier(this.ref) : super(const PreferencesState());

  final Ref ref;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final prefs = await ref.read(getPreferencesUseCaseProvider).call();
      state = state.copyWith(preferences: prefs, isLoading: false);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  Future<void> save(UserPreferences preferences) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await ref.read(savePreferencesUseCaseProvider).call(preferences);
      state = state.copyWith(preferences: preferences, isLoading: false);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }

  Future<void> clearAllData() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await ref.read(preferencesRepositoryProvider).clear();
      await ref.read(pantryRepositoryProvider).clear();
      await ref.read(groceryRepositoryProvider).clear();
      state = state.copyWith(preferences: const UserPreferences(), isLoading: false);
    } catch (error) {
      state = state.copyWith(isLoading: false, error: error.toString());
    }
  }
}
