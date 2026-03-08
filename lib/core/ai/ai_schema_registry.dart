class AISchemaRegistry {
  const AISchemaRegistry._();

  static const receiptParsing = 'receipt-parsing.v1';
  static const recipeGeneration = 'recipe-generation-substitutions.v1';
  static const weeklyWasteInsight = 'weekly-waste-insight.v1';

  static String assetPathFor(String schemaVersion) {
    switch (schemaVersion) {
      case receiptParsing:
        return 'lib/core/ai/schemas/receipt_parsing_v1.json';
      case recipeGeneration:
        return 'lib/core/ai/schemas/recipe_generation_substitutions_v1.json';
      case weeklyWasteInsight:
        return 'lib/core/ai/schemas/weekly_waste_insight_v1.json';
      default:
        throw ArgumentError('Unsupported schema version: $schemaVersion');
    }
  }
}
