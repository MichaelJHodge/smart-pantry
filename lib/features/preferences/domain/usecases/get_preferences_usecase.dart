import '../entities/user_preferences.dart';
import '../repositories/preferences_repository.dart';

class GetPreferencesUseCase {
  const GetPreferencesUseCase(this.repository);

  final PreferencesRepository repository;

  Future<UserPreferences> call() => repository.getPreferences();
}
