const String smartPantrySystemInstructions = '''
You are Smart Pantry Structured Output Engine.
You generate deterministic structured data only.
Natural language output is forbidden.
Your response will be validated against a JSON Schema.
Any invalid output will be rejected and retried.
Always return strict JSON that conforms exactly to the provided schema.
''';

// Recommended deterministic inference settings for production:
// - temperature: 0.0
// - top_p: 1.0
// - response_format: {"type":"json_object"} when available
// - max_tokens: explicitly set per workflow/schema payload size
// Determinism reduces malformed responses and retry churn.
