import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/features/intelligence/domain/services/substitution_engine.dart';

void main() {
  test('SubstitutionEngine returns pantry-aware substitutions', () {
    const engine = SubstitutionEngine();

    final substitutions = engine.suggestSubstitutions(
      missingIngredients: const ['sour cream', 'butter'],
      pantryItemNames: const ['Greek yogurt', 'Eggs'],
    );

    expect(substitutions.length, 1);
    expect(substitutions.first.substitute, 'greek yogurt');
  });
}
