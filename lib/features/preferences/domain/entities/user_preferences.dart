import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

@freezed
class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    @Default(<String>[]) List<String> dietaryRestrictions,
    @Default(<String>[]) List<String> allergies,
    @Default(<String>[]) List<String> cuisinePreferences,
    @Default(false) bool onboardingCompleted,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
