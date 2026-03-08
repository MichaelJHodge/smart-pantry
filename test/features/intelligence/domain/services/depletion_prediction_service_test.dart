import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/features/intelligence/domain/entities/consumption_log.dart';
import 'package:smart_pantry/features/intelligence/domain/services/depletion_prediction_service.dart';
import 'package:smart_pantry/features/pantry/domain/entities/pantry_item.dart';

void main() {
  test('DepletionPredictionService marks likely low from usage trend', () {
    const service = DepletionPredictionService();
    final now = DateTime.now();

    final predictions = service.predict(
      pantryItems: [
        PantryItem(
          id: 'p1',
          name: 'Milk',
          quantity: 1,
          unit: 'l',
          expirationDate: now.add(const Duration(days: 7)),
          category: 'Dairy',
          createdAt: now.subtract(const Duration(days: 10)),
        ),
      ],
      logs: [
        ConsumptionLog(
          id: 'c1',
          pantryItemId: 'p1',
          pantryItemName: 'Milk',
          quantityConsumed: 2,
          unit: 'l',
          source: 'recipe:r1',
          consumedAt: now.subtract(const Duration(days: 4)),
        ),
      ],
    );

    expect(predictions.first.likelyLow, isTrue);
    expect(predictions.first.message, contains('likely low'));
  });
}
