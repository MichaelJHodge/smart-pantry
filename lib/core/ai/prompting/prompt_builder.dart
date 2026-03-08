import 'dart:convert';

import 'package:flutter/services.dart';

import '../ai_schema_registry.dart';
import 'prompt_registry.dart';
import 'strict_output_contract.dart';

typedef PromptSchemaLoader = Future<String> Function(String assetPath);

class PromptBuilder {
  PromptBuilder({
    required PromptRegistry promptRegistry,
    PromptSchemaLoader? schemaLoader,
  })  : _promptRegistry = promptRegistry,
        _schemaLoader = schemaLoader ?? rootBundle.loadString;

  final PromptRegistry _promptRegistry;
  final PromptSchemaLoader _schemaLoader;
  final Map<String, String> _minifiedSchemaCache = <String, String>{};

  Future<String> buildPrompt({
    required String schemaVersion,
    required Map<String, dynamic> input,
  }) async {
    final template = _promptRegistry.templateFor(schemaVersion);
    if (template.schemaVersion != schemaVersion) {
      throw ArgumentError(
          'Template schemaVersion mismatch for $schemaVersion: ${template.schemaVersion}');
    }

    final schema = await _loadMinifiedSchema(schemaVersion);
    final userData = template.buildUserInput(input);

    return '''
SCHEMA_VERSION: $schemaVersion
TASK:
${template.taskInstructions}

BEGIN_JSON_SCHEMA
$schema
END_JSON_SCHEMA

USER_INPUT:
$userData

$strictOutputContract
$outputOnlyInstruction
''';
  }

  String buildRepairPrompt({
    required String originalOutput,
    required String validationError,
    required String schema,
  }) {
    return '''
TASK:
Repair the invalid JSON response so it strictly conforms to the provided schema.

BEGIN_JSON_SCHEMA
$schema
END_JSON_SCHEMA

VALIDATION_ERROR:
$validationError

INVALID_JSON_OUTPUT:
$originalOutput

$strictOutputContract
$outputOnlyInstruction
''';
  }

  Future<String> loadSchemaForVersion(String schemaVersion) async {
    return _loadMinifiedSchema(schemaVersion);
  }

  Future<String> _loadMinifiedSchema(String schemaVersion) async {
    final cached = _minifiedSchemaCache[schemaVersion];
    if (cached != null) return cached;

    final assetPath = AISchemaRegistry.assetPathFor(schemaVersion);
    final raw = await _schemaLoader(assetPath);
    final decoded = jsonDecode(raw);
    final minified = jsonEncode(decoded);
    _minifiedSchemaCache[schemaVersion] = minified;
    return minified;
  }
}
