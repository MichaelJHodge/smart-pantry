import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/features/recipes/data/dtos/ai_response_parser.dart';

void main() {
  group('AIResponseParser.parseRecipes', () {
    test('parses valid recipes JSON', () {
      const response = '''
      {
        "recipes": [
          {
            "id": "r1",
            "title": "Veggie Stir Fry",
            "ingredients": ["broccoli", "tofu"],
            "instructions": ["chop", "cook"],
            "missingIngredients": ["soy sauce"],
            "usesExpiringItemsScore": 0.9
          }
        ]
      }
      ''';

      final recipes = AIResponseParser.parseRecipes(response);
      expect(recipes, hasLength(1));
      expect(recipes.first.title, 'Veggie Stir Fry');
    });

    test('throws FormatException when required field is missing', () {
      const response = '''
      {
        "recipes": [
          {
            "id": "r1",
            "title": "Broken"
          }
        ]
      }
      ''';

      expect(() => AIResponseParser.parseRecipes(response), throwsA(isA<FormatException>()));
    });
  });
}
