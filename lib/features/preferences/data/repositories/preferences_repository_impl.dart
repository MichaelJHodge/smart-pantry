import '../../domain/entities/user_preferences.dart';
import '../../domain/repositories/preferences_repository.dart';
import '../datasources/preferences_local_datasource.dart';
import '../models/user_preferences_local.dart';

class PreferencesRepositoryImpl implements PreferencesRepository {
  const PreferencesRepositoryImpl(this.local);

  final PreferencesLocalDataSource local;

  @override
  Future<void> clear() => local.clear();

  @override
  Future<UserPreferences> getPreferences() async {
    final model = await local.get();
    if (model == null) return const UserPreferences();

    return UserPreferences(
      dietaryRestrictions: model.dietaryRestrictions,
      allergies: model.allergies,
      cuisinePreferences: model.cuisinePreferences,
      onboardingCompleted: model.onboardingCompleted,
    );
  }

  @override
  Future<void> savePreferences(UserPreferences preferences) {
    final model = UserPreferencesLocal()
      ..dietaryRestrictions = preferences.dietaryRestrictions
      ..allergies = preferences.allergies
      ..cuisinePreferences = preferences.cuisinePreferences
      ..onboardingCompleted = preferences.onboardingCompleted;

    return local.save(model);
  }
}
