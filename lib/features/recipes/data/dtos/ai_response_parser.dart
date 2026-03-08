import 'dart:convert';

import '../../../grocery_list/domain/entities/grocery_item.dart';
import '../../domain/entities/recipe.dart';

class AIResponseParser {
  const AIResponseParser._();

  static List<Recipe> parseRecipes(String jsonString) {
    final dynamic decoded = jsonDecode(jsonString);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Response root must be an object');
    }

    final recipes = decoded['recipes'];
    if (recipes is! List) {
      throw const FormatException('Missing required field: recipes');
    }

    return recipes.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Recipe entry must be an object');
      }
      _assertRecipe(item);
      return Recipe.fromJson(item);
    }).toList();
  }

  static List<GroceryItem> parseGroceryItems(String jsonString) {
    final dynamic decoded = jsonDecode(jsonString);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Response root must be an object');
    }

    final groceries = decoded['grocery_items'];
    if (groceries is! List) {
      throw const FormatException('Missing required field: grocery_items');
    }

    return groceries.map((item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Grocery entry must be an object');
      }
      _assertGrocery(item);
      return GroceryItem.fromJson(item);
    }).toList();
  }

  static void _assertRecipe(Map<String, dynamic> json) {
    const requiredKeys = <String>[
      'id',
      'title',
      'ingredients',
      'instructions',
      'missingIngredients',
      'usesExpiringItemsScore',
    ];

    for (final key in requiredKeys) {
      if (!json.containsKey(key)) {
        throw FormatException('Recipe missing required field: $key');
      }
    }
  }

  static void _assertGrocery(Map<String, dynamic> json) {
    const requiredKeys = <String>['id', 'name', 'quantity', 'isPurchased'];

    for (final key in requiredKeys) {
      if (!json.containsKey(key)) {
        throw FormatException('Grocery item missing required field: $key');
      }
    }
  }
}
