import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/ai_response_parser.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_builder.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_registry.dart';
import 'package:smart_pantry/core/ai/schema_validator.dart';
import 'package:smart_pantry/core/network/ai_provider.dart';
import 'package:smart_pantry/features/intelligence/domain/services/ai_orchestrator.dart';

class _QueueAIProvider implements AIProvider {
  _QueueAIProvider(this.responses);

  final List<String> responses;
  var _index = 0;

  @override
  Future<String> generateCompletion(String prompt) async {
    final response = responses[_index.clamp(0, responses.length - 1)];
    _index += 1;
    return response;
  }
}

void main() {
  late AIResponseParser parser;
  late PromptBuilder promptBuilder;

  setUp(() {
    final validator = AISchemaValidator(
      schemaContentLoader: (assetPath) => File(assetPath).readAsString(),
    );
    parser = AIResponseParser(validator);
    promptBuilder = PromptBuilder(
      promptRegistry: const PromptRegistry(),
      schemaLoader: (assetPath) => File(assetPath).readAsString(),
    );
  });

  test('retry logic triggers once and succeeds on corrected response',
      () async {
    final provider = _QueueAIProvider([
      '{"not_json_schema":true}',
      '{"schemaVersion":"receipt-parsing.v1","storeName":"X","purchaseDate":"2026-03-03T00:00:00Z","currency":"USD","totalAmount":1.0,"items":[]}'
    ]);
    final orchestrator =
        AIOrchestrator(provider, parser, promptBuilder: promptBuilder);

    final result = await orchestrator.runWorkflow(
      AIWorkflow.receiptParsing,
      const {'imagePath': 'receipt.jpg'},
      parse: parser.parseReceiptParsing,
    );

    expect(result.isSuccess, isTrue);
    expect(result.data, isNotNull);
  });

  test('returns recoverable failure after retry also fails', () async {
    final provider = _QueueAIProvider(['{"bad":true}', '{"still_bad":true}']);
    final orchestrator =
        AIOrchestrator(provider, parser, promptBuilder: promptBuilder);

    final result = await orchestrator.runWorkflow(
      AIWorkflow.receiptParsing,
      const {'imagePath': 'receipt.jpg'},
      parse: parser.parseReceiptParsing,
    );

    expect(result.isSuccess, isFalse);
    expect(result.isRecoverable, isTrue);
    expect(result.failure, isNotNull);
    expect(result.failure!.attempts, 2);
  });
}
