import '../entities/substitution_rule.dart';

class SubstitutionEngine {
  const SubstitutionEngine({List<SubstitutionRule>? staticRules})
      : _staticRules = staticRules ?? _defaultRules;

  final List<SubstitutionRule> _staticRules;

  static const _defaultRules = <SubstitutionRule>[
    SubstitutionRule(
        original: 'sour cream', substitute: 'greek yogurt', ratio: 1.0),
    SubstitutionRule(original: 'butter', substitute: 'olive oil', ratio: 0.75),
    SubstitutionRule(original: 'egg', substitute: 'flax egg', ratio: 1.0),
    SubstitutionRule(original: 'milk', substitute: 'oat milk', ratio: 1.0),
    SubstitutionRule(
        original: 'cream', substitute: 'coconut cream', ratio: 1.0),
  ];

  List<SubstitutionRule> suggestSubstitutions({
    required List<String> missingIngredients,
    required List<String> pantryItemNames,
  }) {
    final pantry = pantryItemNames.map((e) => e.toLowerCase()).toSet();
    final rulesByOriginal = {
      for (final rule in _staticRules) rule.original.toLowerCase(): rule,
    };

    return missingIngredients
        .map((ingredient) {
          final key = ingredient.toLowerCase();
          final rule = rulesByOriginal[key];
          if (rule == null) return null;
          return pantry.contains(rule.substitute.toLowerCase()) ? rule : null;
        })
        .whereType<SubstitutionRule>()
        .toList(growable: false);
  }
}
