import '../entities/user_preferences.dart';
import '../repositories/preferences_repository.dart';

class SavePreferencesUseCase {
  const SavePreferencesUseCase(this.repository);

  final PreferencesRepository repository;

  Future<void> call(UserPreferences preferences) => repository.savePreferences(preferences);
}
