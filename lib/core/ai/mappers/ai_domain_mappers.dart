import 'package:uuid/uuid.dart';

import '../../../features/intelligence/domain/entities/receipt.dart';
import '../../../features/intelligence/domain/entities/receipt_item.dart';
import '../../../features/intelligence/domain/entities/weekly_insight_report.dart';
import '../../../features/recipes/domain/entities/recipe.dart';
import '../dtos/receipt_parsing_dto.dart';
import '../dtos/recipe_generation_dto.dart';
import '../dtos/weekly_waste_insight_dto.dart';

class AIDomainMappers {
  AIDomainMappers._();

  static final _uuid = const Uuid();

  static Receipt toReceiptEntity(ReceiptParsingDto dto) {
    return Receipt(
      id: _uuid.v4(),
      storeName: dto.storeName ?? 'Unknown Store',
      purchasedAt: dto.purchaseDate ?? DateTime.now(),
      items: dto.items
          .map(
            (item) => ReceiptItem(
              rawName: item.rawLineText,
              normalizedName: item.normalizedName ?? item.rawLineText,
              quantity: item.quantity,
              unit: item.unit,
              price: item.totalPrice ?? item.pricePerUnit ?? 0,
              confidence: item.confidenceScore,
              category: item.category,
              defaultShelfLifeDays: item.estimatedShelfLifeDays,
            ),
          )
          .toList(growable: false),
      total: dto.totalAmount ?? 0,
    );
  }

  static List<Recipe> toRecipeEntities(RecipeGenerationDto dto) {
    return dto.recipes
        .map(
          (recipe) => Recipe(
            id: recipe.id,
            title: recipe.title,
            ingredients: recipe.ingredients
                .map((ingredient) => ingredient.name)
                .toList(growable: false),
            instructions: recipe.instructions,
            missingIngredients: recipe.missingIngredients,
            usesExpiringItemsScore: recipe.expiringUtilizationScore,
          ),
        )
        .toList(growable: false);
  }

  static WeeklyInsightReport toWeeklyInsightEntity(WeeklyWasteInsightDto dto) {
    return WeeklyInsightReport(
      weekStart: dto.weekStartDate,
      weekEnd: dto.weekEndDate,
      topWastedItems:
          dto.mostWastedItems.map((e) => e.name).toList(growable: false),
      quantityAdjustmentSuggestions: dto.suggestedAdjustments
          .map(
              (e) => '${e.itemName}: ${e.recommendedQuantityChangePercentage}%')
          .toList(growable: false),
      behavioralSuggestions: dto.behavioralInsights,
      estimatedMoneyLost: dto.totalWasteCost,
      wasteByCategory: {
        for (final entry in dto.categoryWasteBreakdown)
          entry.category: entry.wastedCount,
      },
    );
  }
}
