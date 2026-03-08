import '../ai_schema_registry.dart';

class AIExecutionConfig {
  const AIExecutionConfig({
    required this.temperature,
    required this.maxTokens,
    required this.enforceJsonMode,
  });

  final double temperature;
  final int maxTokens;
  final bool enforceJsonMode;

  static const deterministic = AIExecutionConfig(
    temperature: 0.0,
    maxTokens: 2000,
    enforceJsonMode: true,
  );

  static AIExecutionConfig deterministicForSchema(String schemaVersion) {
    switch (schemaVersion) {
      case AISchemaRegistry.receiptParsing:
        return const AIExecutionConfig(
          temperature: 0.0,
          maxTokens: 1800,
          enforceJsonMode: true,
        );
      case AISchemaRegistry.recipeGeneration:
        return const AIExecutionConfig(
          temperature: 0.0,
          maxTokens: 2600,
          enforceJsonMode: true,
        );
      case AISchemaRegistry.weeklyWasteInsight:
        return const AIExecutionConfig(
          temperature: 0.0,
          maxTokens: 1800,
          enforceJsonMode: true,
        );
      default:
        return deterministic;
    }
  }
}
