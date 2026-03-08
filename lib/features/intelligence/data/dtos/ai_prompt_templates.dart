class AIPromptTemplates {
  const AIPromptTemplates._();

  static const receiptParsing = '''
Task: Parse grocery receipt content into strict JSON.
Return only JSON.
Schema:
{
  "storeName": "string",
  "purchasedAt": "ISO8601",
  "items": [
    {
      "rawName": "string",
      "quantity": "number",
      "unit": "string",
      "price": "number",
      "confidence": "0..1"
    }
  ]
}
''';

  static const recipeWithSubstitutions = '''
Task: Generate pantry-aware recipes with substitution support.
Return only JSON.
Schema:
{
  "recipes": [
    {
      "id": "string",
      "title": "string",
      "ingredients": ["string"],
      "instructions": ["string"],
      "missingIngredients": ["string"],
      "substitutions": [
        {"original": "string", "substitute": "string", "note": "string"}
      ],
      "usesExpiringItemsScore": "0..1"
    }
  ]
}
''';

  static const weeklyWasteInsights = '''
Task: Summarize weekly waste events into actionable insights.
Return only JSON.
Schema:
{
  "topWastedItems": ["string"],
  "quantityAdjustmentSuggestions": ["string"],
  "behavioralSuggestions": ["string"],
  "estimatedMoneyLost": "number"
}
''';
}
