import 'package:freezed_annotation/freezed_annotation.dart';

part 'household_member.freezed.dart';
part 'household_member.g.dart';

@freezed
class HouseholdMember with _$HouseholdMember {
  const factory HouseholdMember({
    required String id,
    required String name,
    @Default(<String>[]) List<String> dietaryRestrictions,
    @Default(<String>[]) List<String> allergies,
    @Default(<String>[]) List<String> preferences,
  }) = _HouseholdMember;

  factory HouseholdMember.fromJson(Map<String, dynamic> json) =>
      _$HouseholdMemberFromJson(json);
}
