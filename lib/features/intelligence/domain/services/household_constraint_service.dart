import '../entities/household_member.dart';

class HouseholdConstraintService {
  const HouseholdConstraintService();

  List<String> intersectPreferences(List<HouseholdMember> members) {
    if (members.isEmpty) return const [];
    var current = members.first.preferences.map((e) => e.toLowerCase()).toSet();
    for (final member in members.skip(1)) {
      current = current
          .intersection(member.preferences.map((e) => e.toLowerCase()).toSet());
    }
    return current.toList(growable: false);
  }

  List<String> unionAllergies(List<HouseholdMember> members) {
    return members
        .expand((member) => member.allergies)
        .map((e) => e.toLowerCase())
        .toSet()
        .toList(growable: false);
  }

  List<String> unionDietaryRestrictions(List<HouseholdMember> members) {
    return members
        .expand((member) => member.dietaryRestrictions)
        .map((e) => e.toLowerCase())
        .toSet()
        .toList(growable: false);
  }
}
