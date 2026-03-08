import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/ai_schema_registry.dart';
import 'package:smart_pantry/core/ai/prompting/ai_prompt_template.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_builder.dart';
import 'package:smart_pantry/core/ai/prompting/prompt_registry.dart';
import 'package:smart_pantry/core/ai/prompting/strict_output_contract.dart';

void main() {
  PromptBuilder makeBuilder() {
    final schemas = <String, String>{
      AISchemaRegistry.assetPathFor(AISchemaRegistry.receiptParsing):
          '{"type":"object","additionalProperties":false,"properties":{"schemaVersion":{"const":"receipt-parsing.v1"}}}',
      AISchemaRegistry.assetPathFor(AISchemaRegistry.recipeGeneration):
          '{"type":"object","additionalProperties":false,"properties":{"schemaVersion":{"const":"recipe-generation-substitutions.v1"}}}',
      AISchemaRegistry.assetPathFor(AISchemaRegistry.weeklyWasteInsight):
          '{"type":"object","additionalProperties":false,"properties":{"schemaVersion":{"const":"weekly-waste-insight.v1"}}}',
    };

    return PromptBuilder(
      promptRegistry: const PromptRegistry(),
      schemaLoader: (path) async => schemas[path]!,
    );
  }

  test('schema is embedded in prompt for receipt parsing', () async {
    final builder = makeBuilder();
    final prompt = await builder.buildPrompt(
      schemaVersion: AISchemaRegistry.receiptParsing,
      input: const {'imagePath': '/tmp/receipt.png'},
    );

    expect(prompt, contains('BEGIN_JSON_SCHEMA'));
    expect(prompt, contains('"additionalProperties":false'));
    expect(prompt, contains('END_JSON_SCHEMA'));
  });

  test('schemaVersion matches expected in prompt header', () async {
    final builder = makeBuilder();
    final prompt = await builder.buildPrompt(
      schemaVersion: AISchemaRegistry.recipeGeneration,
      input: const {'pantry': []},
    );

    expect(
        prompt, contains('SCHEMA_VERSION: recipe-generation-substitutions.v1'));
  });

  test('strict output contract is always appended', () async {
    final builder = makeBuilder();
    const versions = <String>[
      AISchemaRegistry.receiptParsing,
      AISchemaRegistry.recipeGeneration,
      AISchemaRegistry.weeklyWasteInsight,
    ];

    for (final version in versions) {
      final prompt = await builder.buildPrompt(
        schemaVersion: version,
        input: const {'sample': true},
      );
      expect(prompt, contains(strictOutputContract.trim().split('\n').first));
      expect(prompt, contains('Do not include backticks.'));
      expect(prompt, contains('Do not include comments.'));
    }
  });

  test('repair prompt contains invalid output, error, and schema', () async {
    final builder = makeBuilder();
    final repair = builder.buildRepairPrompt(
      originalOutput: '{"bad":true}',
      validationError: 'missing required property: schemaVersion',
      schema: '{"type":"object"}',
    );

    expect(repair, contains('INVALID_JSON_OUTPUT:'));
    expect(repair, contains('{"bad":true}'));
    expect(repair, contains('VALIDATION_ERROR:'));
    expect(repair, contains('missing required property: schemaVersion'));
    expect(repair, contains('BEGIN_JSON_SCHEMA'));
    expect(repair, contains('Return ONLY a single JSON object.'));
  });

  test('buildPrompt is deterministic for same input', () async {
    final builder = makeBuilder();
    final input = const {'imagePath': 'receipt.jpg', 'hint': 'weekly grocery'};

    final promptA = await builder.buildPrompt(
      schemaVersion: AISchemaRegistry.receiptParsing,
      input: input,
    );
    final promptB = await builder.buildPrompt(
      schemaVersion: AISchemaRegistry.receiptParsing,
      input: input,
    );

    expect(promptA, promptB);
  });

  test('buildPrompt rejects template/schemaVersion mismatch', () async {
    final builder = PromptBuilder(
      promptRegistry: PromptRegistry(
        templates: const {
          AISchemaRegistry.receiptParsing: _WrongTemplate(),
        },
      ),
      schemaLoader: (_) async =>
          '{"type":"object","properties":{"schemaVersion":{"const":"receipt-parsing.v1"}}}',
    );

    expect(
      () => builder.buildPrompt(
        schemaVersion: AISchemaRegistry.receiptParsing,
        input: const {'imagePath': 'receipt.jpg'},
      ),
      throwsArgumentError,
    );
  });
}

class _WrongTemplate extends AIPromptTemplate {
  const _WrongTemplate();

  @override
  String get schemaVersion => 'weekly-waste-insight.v1';

  @override
  String get taskInstructions => 'wrong';

  @override
  String buildUserInput(Map<String, dynamic> input) => '$input';
}
