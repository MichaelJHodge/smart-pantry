import '../../../../core/utils/expiration_utils.dart';
import '../../../pantry/domain/entities/pantry_item.dart';
import '../entities/pantry_health_score.dart';
import '../entities/waste_event.dart';

class PantryHealthCalculator {
  const PantryHealthCalculator();

  PantryHealthScore calculate({
    required List<PantryItem> pantryItems,
    required List<WasteEvent> wasteEvents,
  }) {
    if (pantryItems.isEmpty) {
      return const PantryHealthScore(
        score: 0,
        freshnessScore: 0,
        diversityScore: 0,
        wastePenalty: 0,
        overstockPenalty: 0,
        summary: 'Pantry empty. Add staples to start improving health.',
      );
    }

    final expiringCount = pantryItems
        .where((item) =>
            ExpirationUtils.statusFor(item.expirationDate) !=
            ExpirationStatus.safe)
        .length;
    final categories =
        pantryItems.map((item) => item.category.toLowerCase()).toSet().length;
    final outOfStockStaples =
        pantryItems.where((item) => item.isStaple && item.quantity <= 0).length;

    final freshnessScore =
        ((1 - (expiringCount / pantryItems.length)) * 40).round().clamp(0, 40);
    final diversityScore = (categories * 5).clamp(0, 25);
    final wastePenalty = (wasteEvents.length * 3).clamp(0, 20);
    final overstockPenalty = (outOfStockStaples * 2).clamp(0, 15);

    final total =
        (freshnessScore + diversityScore - wastePenalty - overstockPenalty)
            .clamp(0, 100)
            .toInt();

    return PantryHealthScore(
      score: total,
      freshnessScore: freshnessScore,
      diversityScore: diversityScore,
      wastePenalty: wastePenalty,
      overstockPenalty: overstockPenalty,
      summary:
          'Freshness $freshnessScore, diversity $diversityScore, waste penalty $wastePenalty, overstock penalty $overstockPenalty.',
    );
  }
}
