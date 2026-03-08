import 'package:isar/isar.dart';

part 'user_preferences_local.g.dart';

@collection
class UserPreferencesLocal {
  Id id = 0;
  List<String> dietaryRestrictions = <String>[];
  List<String> allergies = <String>[];
  List<String> cuisinePreferences = <String>[];
  bool onboardingCompleted = false;
}
