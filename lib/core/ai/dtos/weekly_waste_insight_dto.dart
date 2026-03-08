class WeeklyWasteInsightDto {
  const WeeklyWasteInsightDto({
    required this.schemaVersion,
    required this.weekStartDate,
    required this.weekEndDate,
    required this.totalWasteCost,
    required this.wasteRatePercentage,
    required this.mostWastedItems,
    required this.categoryWasteBreakdown,
    required this.behavioralInsights,
    required this.suggestedAdjustments,
    required this.pantryHealthScore,
    required this.summaryMessage,
  });

  final String schemaVersion;
  final DateTime weekStartDate;
  final DateTime weekEndDate;
  final double totalWasteCost;
  final double wasteRatePercentage;
  final List<MostWastedItemDto> mostWastedItems;
  final List<CategoryWasteBreakdownDto> categoryWasteBreakdown;
  final List<String> behavioralInsights;
  final List<SuggestedAdjustmentDto> suggestedAdjustments;
  final int pantryHealthScore;
  final String summaryMessage;
}

class MostWastedItemDto {
  const MostWastedItemDto({
    required this.name,
    required this.timesWasted,
    required this.estimatedCostLost,
    required this.averageDaysUntilExpired,
  });

  final String name;
  final int timesWasted;
  final double estimatedCostLost;
  final double averageDaysUntilExpired;
}

class CategoryWasteBreakdownDto {
  const CategoryWasteBreakdownDto({
    required this.category,
    required this.estimatedCostLost,
    required this.wastedCount,
  });

  final String category;
  final double estimatedCostLost;
  final int wastedCount;
}

class SuggestedAdjustmentDto {
  const SuggestedAdjustmentDto({
    required this.itemName,
    required this.recommendedQuantityChangePercentage,
    required this.reasoning,
  });

  final String itemName;
  final double recommendedQuantityChangePercentage;
  final String reasoning;
}
