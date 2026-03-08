abstract class AIPromptTemplate {
  const AIPromptTemplate();

  String get schemaVersion;

  String get taskInstructions;

  String buildUserInput(Map<String, dynamic> input);
}

class ReceiptParsingPromptTemplate extends AIPromptTemplate {
  const ReceiptParsingPromptTemplate();

  @override
  String get schemaVersion => 'receipt-parsing.v1';

  @override
  String get taskInstructions =>
      'Extract grocery receipt data into normalized structured fields. '
      'Preserve uncertain values as null instead of guessing. '
      'Include confidenceScore per line item.';

  @override
  String buildUserInput(Map<String, dynamic> input) =>
      'Receipt input payload: $input';
}

class RecipeGenerationPromptTemplate extends AIPromptTemplate {
  const RecipeGenerationPromptTemplate();

  @override
  String get schemaVersion => 'recipe-generation-substitutions.v1';

  @override
  String get taskInstructions =>
      'Generate pantry-aware recipes that prioritize expiring items, '
      'apply substitutions when missing ingredients exist, and respect '
      'household constraints.';

  @override
  String buildUserInput(Map<String, dynamic> input) =>
      'Recipe generation payload: $input';
}

class WeeklyWasteInsightPromptTemplate extends AIPromptTemplate {
  const WeeklyWasteInsightPromptTemplate();

  @override
  String get schemaVersion => 'weekly-waste-insight.v1';

  @override
  String get taskInstructions =>
      'Summarize weekly pantry waste into structured analytics and clear '
      'adjustment actions grounded in provided data.';

  @override
  String buildUserInput(Map<String, dynamic> input) =>
      'Weekly insight payload: $input';
}
