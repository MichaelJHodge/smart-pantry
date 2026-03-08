import 'dart:convert';

import '../../../../core/network/ai_provider.dart';
import '../../../grocery_list/domain/entities/grocery_item.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../../../preferences/domain/entities/user_preferences.dart';
import '../../data/dtos/ai_response_parser.dart';
import '../entities/recipe.dart';
import 'grocery_optimization_service.dart';

class AIService {
  const AIService(this.provider, this.groceryOptimizationService);

  final AIProvider provider;
  final GroceryOptimizationService groceryOptimizationService;

  Future<List<Recipe>> generateRecipes({
    required List<PantryItem> pantryItems,
    required UserPreferences preferences,
  }) async {
    return _withRetry(
      () async {
        final response = await provider.generateCompletion(
          _recipePrompt(pantryItems: pantryItems, preferences: preferences),
        );
        return AIResponseParser.parseRecipes(response);
      },
    );
  }

  Future<List<GroceryItem>> generateOptimizedGroceryList({
    required List<PantryItem> pantryItems,
    required List<Recipe> selectedRecipes,
  }) async {
    return _withRetry(
      () async {
        final response = await provider.generateCompletion(
          _groceryPrompt(pantryItems: pantryItems, selectedRecipes: selectedRecipes),
        );
        final generated = AIResponseParser.parseGroceryItems(response);
        return groceryOptimizationService.optimize(
          generated: generated,
          pantryItems: pantryItems,
        );
      },
    );
  }

  Future<List<T>> _withRetry<T>(Future<List<T>> Function() task) async {
    const maxRetries = 2;
    var attempts = 0;

    while (true) {
      try {
        return await task();
      } on FormatException {
        attempts += 1;
        if (attempts > maxRetries) rethrow;
      }
    }
  }

  String _recipePrompt({
    required List<PantryItem> pantryItems,
    required UserPreferences preferences,
  }) {
    final payload = {
      'task': 'Generate 5 recipes using pantry items first',
      'rules': [
        'Prioritize items that expire soonest.',
        'Minimize additional purchases.',
        'Respect dietary restrictions and allergies.',
        'Return strictly valid JSON.',
        'Never return markdown.',
      ],
      'schema': {
        'recipes': [
          {
            'id': 'string',
            'title': 'string',
            'ingredients': ['string'],
            'instructions': ['string'],
            'missingIngredients': ['string'],
            'usesExpiringItemsScore': 'double (0.0-1.0)',
          },
        ],
      },
      'pantryItems': pantryItems.map((e) => e.toJson()).toList(),
      'preferences': preferences.toJson(),
    };

    return jsonEncode(payload);
  }

  String _groceryPrompt({
    required List<PantryItem> pantryItems,
    required List<Recipe> selectedRecipes,
  }) {
    final payload = {
      'task': 'Generate optimized grocery list for selected recipes',
      'rules': [
        'Use pantry inventory before adding any item.',
        'Only include missing ingredients needed for recipes.',
        'Aggregate duplicate ingredients.',
        'Return strictly valid JSON and never markdown.',
      ],
      'schema': {
        'grocery_items': [
          {
            'id': 'string',
            'name': 'string',
            'quantity': 'double',
            'isPurchased': 'bool',
          },
        ],
      },
      'pantryItems': pantryItems.map((e) => e.toJson()).toList(),
      'selectedRecipes': selectedRecipes.map((e) => e.toJson()).toList(),
    };

    return jsonEncode(payload);
  }
}
