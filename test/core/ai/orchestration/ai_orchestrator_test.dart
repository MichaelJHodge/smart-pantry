import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/ai_response_parser.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_error.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_execution_config.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_orchestrator.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_provider.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_request.dart';
import 'package:smart_pantry/core/ai/orchestration/ai_result.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_builder.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_registry.dart';
import 'package:smart_pantry/core/ai/schema_validator.dart';

class _ProviderCall {
  const _ProviderCall({
    required this.systemPrompt,
    required this.userPrompt,
    required this.config,
  });

  final String systemPrompt;
  final String userPrompt;
  final AIExecutionConfig config;
}

class _MockAIProvider implements AIProvider {
  _MockAIProvider(this._outputs);

  final List<Object> _outputs;
  final List<_ProviderCall> calls = <_ProviderCall>[];
  var _index = 0;

  @override
  Future<String> generate({
    required String systemPrompt,
    required String userPrompt,
    required AIExecutionConfig config,
  }) async {
    calls.add(_ProviderCall(
      systemPrompt: systemPrompt,
      userPrompt: userPrompt,
      config: config,
    ));

    final next = _outputs[_index.clamp(0, _outputs.length - 1)];
    _index += 1;
    if (next is Exception) throw next;
    return next as String;
  }
}

void main() {
  late AIOrchestrator orchestrator;
  late _MockAIProvider provider;

  AIOrchestrator buildOrchestrator(_MockAIProvider provider) {
    final validator = AISchemaValidator(
      schemaContentLoader: (assetPath) => File(assetPath).readAsString(),
    );
    final promptBuilder = PromptBuilder(
      promptRegistry: const PromptRegistry(),
      schemaLoader: (assetPath) => File(assetPath).readAsString(),
    );
    return AIOrchestrator(
      provider: provider,
      registry: const PromptRegistry(),
      parser: AIResponseParser(validator),
      promptBuilder: promptBuilder,
    );
  }

  test('happy path returns AISuccess with typed receipt model', () async {
    provider = _MockAIProvider([
      '{"schemaVersion":"receipt-parsing.v1","storeName":"Market","purchaseDate":"2026-03-03T00:00:00Z","currency":"USD","totalAmount":18.25,"items":[]}',
    ]);
    orchestrator = buildOrchestrator(provider);

    final result = await orchestrator
        .execute(const ReceiptParsingRequest(imagePath: 'r.jpg'));

    expect(result, isA<AISuccess>());
    final receipt = (result as AISuccess).data;
    expect(receipt.storeName, 'Market');
    expect(provider.calls, hasLength(1));
  });

  test('schema failure triggers retry and repair prompt', () async {
    provider = _MockAIProvider([
      '{"bad":true}',
      '{"schemaVersion":"receipt-parsing.v1","storeName":"Fixed","purchaseDate":"2026-03-03T00:00:00Z","currency":"USD","totalAmount":4.99,"items":[]}',
    ]);
    orchestrator = buildOrchestrator(provider);

    final result = await orchestrator
        .execute(const ReceiptParsingRequest(imagePath: 'r.jpg'));

    expect(result, isA<AISuccess>());
    expect(provider.calls, hasLength(2));
    expect(provider.calls[1].userPrompt, contains('VALIDATION_ERROR:'));
    expect(provider.calls[1].userPrompt, contains('BEGIN_JSON_SCHEMA'));
  });

  test('repair failure returns ExhaustedRetryAIError', () async {
    provider = _MockAIProvider([
      '{"wrong":true}',
      '{"still_wrong":true}',
    ]);
    orchestrator = buildOrchestrator(provider);

    final result = await orchestrator
        .execute(const ReceiptParsingRequest(imagePath: 'r.jpg'));

    expect(result, isA<AIFailure>());
    final failure = (result as AIFailure).error;
    expect(failure, isA<ExhaustedRetryAIError>());
    expect(failure.attempts, 2);
  });

  test('network failure returns NetworkAIError', () async {
    provider = _MockAIProvider([Exception('network down')]);
    orchestrator = buildOrchestrator(provider);

    final result = await orchestrator
        .execute(const ReceiptParsingRequest(imagePath: 'r.jpg'));

    expect(result, isA<AIFailure>());
    expect((result as AIFailure).error, isA<NetworkAIError>());
  });

  test('mapping correctness for recipe request returns typed recipes',
      () async {
    provider = _MockAIProvider([
      '{"schemaVersion":"recipe-generation-substitutions.v1","recipes":[{"id":"r1","title":"Soup","description":"Simple","servings":2,"totalTimeMinutes":20,"expiringItemsUsedCount":1,"expiringUtilizationScore":0.75,"ingredients":[{"name":"Milk","quantity":1,"unit":"cup","fromPantry":true,"expirationUrgencyScore":0.9}],"substitutionsApplied":[],"missingIngredients":[],"instructions":["Mix","Cook"],"estimatedCostSavings":2.5}]}',
    ]);
    orchestrator = buildOrchestrator(provider);

    final result = await orchestrator.execute(
      const RecipeGenerationRequest(
        pantryItems: [],
        householdConstraints: {},
      ),
    );

    expect(result, isA<AISuccess>());
    final recipes = (result as AISuccess).data as List<dynamic>;
    expect(recipes, hasLength(1));
    expect(recipes.first.title, 'Soup');
  });

  test('deterministic config is enforced per schema', () async {
    provider = _MockAIProvider([
      '{"schemaVersion":"weekly-waste-insight.v1","weekStartDate":"2026-03-02","weekEndDate":"2026-03-08","totalWasteCost":12.5,"wasteRatePercentage":8.0,"mostWastedItems":[],"categoryWasteBreakdown":[],"behavioralInsights":[],"suggestedAdjustments":[],"pantryHealthScore":90,"summaryMessage":"OK"}',
    ]);
    orchestrator = buildOrchestrator(provider);

    await orchestrator.execute(
      WeeklyWasteInsightRequest(
        weekStartDate: DateTime(2026, 3, 2),
        weekEndDate: DateTime(2026, 3, 8),
        wasteEvents: const [],
        pantrySnapshot: const [],
      ),
    );

    final cfg = provider.calls.single.config;
    expect(cfg.temperature, 0.0);
    expect(cfg.enforceJsonMode, isTrue);
    expect(cfg.maxTokens, 1800);
  });
}
