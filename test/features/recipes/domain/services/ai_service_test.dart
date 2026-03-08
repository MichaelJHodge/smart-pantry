import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:smart_pantry/core/network/ai_provider.dart';
import 'package:smart_pantry/features/pantry/domain/entities/pantry_item.dart';
import 'package:smart_pantry/features/preferences/domain/entities/user_preferences.dart';
import 'package:smart_pantry/features/recipes/domain/services/ai_service.dart';
import 'package:smart_pantry/features/recipes/domain/services/grocery_optimization_service.dart';

class _MockAIProvider extends Mock implements AIProvider {}

void main() {
  test('AIService retries malformed recipe response', () async {
    final mockProvider = _MockAIProvider();
    final service = AIService(mockProvider, const GroceryOptimizationService());

    var callCount = 0;
    when(() => mockProvider.generateCompletion(any())).thenAnswer((_) async {
      if (callCount++ == 0) {
        return '{"invalid": true}';
      }
      return '{"recipes": []}';
    });

    final result = await service.generateRecipes(
      pantryItems: [
        PantryItem(
          id: 'p1',
          name: 'Tomato',
          quantity: 2,
          unit: 'pcs',
          expirationDate: DateTime(2026, 3, 3),
          category: 'Produce',
          createdAt: DateTime(2026, 3, 1),
        ),
      ],
      preferences: const UserPreferences(),
    );

    expect(result, isEmpty);
    verify(() => mockProvider.generateCompletion(any())).called(2);
  });
}
