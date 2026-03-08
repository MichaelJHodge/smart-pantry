class RecipeGenerationDto {
  const RecipeGenerationDto({
    required this.schemaVersion,
    required this.recipes,
  });

  final String schemaVersion;
  final List<GeneratedRecipeDto> recipes;
}

class GeneratedRecipeDto {
  const GeneratedRecipeDto({
    required this.id,
    required this.title,
    required this.description,
    required this.servings,
    required this.totalTimeMinutes,
    required this.expiringItemsUsedCount,
    required this.expiringUtilizationScore,
    required this.ingredients,
    required this.substitutionsApplied,
    required this.missingIngredients,
    required this.instructions,
    required this.estimatedCostSavings,
  });

  final String id;
  final String title;
  final String description;
  final int servings;
  final int totalTimeMinutes;
  final int expiringItemsUsedCount;
  final double expiringUtilizationScore;
  final List<GeneratedIngredientDto> ingredients;
  final List<GeneratedSubstitutionDto> substitutionsApplied;
  final List<String> missingIngredients;
  final List<String> instructions;
  final double? estimatedCostSavings;
}

class GeneratedIngredientDto {
  const GeneratedIngredientDto({
    required this.name,
    required this.quantity,
    required this.unit,
    required this.fromPantry,
    required this.expirationUrgencyScore,
  });

  final String name;
  final double quantity;
  final String unit;
  final bool fromPantry;
  final double expirationUrgencyScore;
}

class GeneratedSubstitutionDto {
  const GeneratedSubstitutionDto({
    required this.originalIngredient,
    required this.substitutedWith,
    required this.substitutionReason,
    required this.pantryAvailable,
  });

  final String originalIngredient;
  final String substitutedWith;
  final String substitutionReason;
  final bool pantryAvailable;
}
