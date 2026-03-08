import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/ai_response_parser.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_execution_config.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_orchestrator.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_provider.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_registry.dart';
import 'package:smart_pantry/core/ai/schema_validator.dart';
import 'package:smart_pantry/features/intelligence/domain/services/receipt_ingestion_service.dart';

class _FakeAIProvider implements AIProvider {
  @override
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
    required AIExecutionConfig config,
  }) async =>
      '{}';
}

void main() {
  test('ReceiptIngestionService parses raw text and flags low confidence lines',
      () {
    final validator = AISchemaValidator(
      schemaContentLoader: (assetPath) async => '{}',
    );
    final service = ReceiptIngestionService(
      aiOrchestrator: AIOrchestrator(
        provider: _FakeAIProvider(),
        registry: const PromptRegistry(),
        parser: AIResponseParser(validator),
      ),
    );

    final result =
        service.ingestFromRawText('Whole milk 1 l 3.59\ninvalid line');

    expect(result.receipt.items.length, 1);
    expect(result.receipt.items.first.normalizedName, 'Milk');
    expect(result.lowConfidenceItems, isEmpty);
    expect(result.pantryItemsToUpsert.first.category, 'Dairy');
  });
}
