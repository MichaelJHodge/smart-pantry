/// Example prompt template for recipe generation.
///
/// The runtime implementation in [AIService] serializes this structure to JSON
/// and injects live pantry + preference data before sending to the AI provider.
const recipePromptTemplateExample = {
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
  'pantryItems': [
    {
      'id': 'string',
      'name': 'string',
      'quantity': 1.0,
      'unit': 'string',
      'expirationDate': 'ISO-8601',
      'category': 'string',
      'createdAt': 'ISO-8601',
    },
  ],
  'preferences': {
    'dietaryRestrictions': ['string'],
    'allergies': ['string'],
    'cuisinePreferences': ['string'],
  },
};
