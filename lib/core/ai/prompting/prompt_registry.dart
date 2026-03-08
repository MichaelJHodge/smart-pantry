import '../ai_schema_registry.dart';
import 'ai_prompt_template.dart';

class PromptRegistry {
  const PromptRegistry({Map<String, AIPromptTemplate>? templates})
      : _templates = templates ??
            const {
              AISchemaRegistry.receiptParsing: ReceiptParsingPromptTemplate(),
              AISchemaRegistry.recipeGeneration:
                  RecipeGenerationPromptTemplate(),
              AISchemaRegistry.weeklyWasteInsight:
                  WeeklyWasteInsightPromptTemplate(),
            };

  final Map<String, AIPromptTemplate> _templates;

  AIPromptTemplate templateFor(String schemaVersion) {
    final template = _templates[schemaVersion];
    if (template == null) {
      throw ArgumentError('No prompt template registered for $schemaVersion');
    }
    return template;
  }
}
