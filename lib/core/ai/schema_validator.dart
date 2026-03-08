import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:json_schema2/json_schema.dart';

import 'ai_exceptions.dart';
import 'ai_schema_registry.dart';

typedef SchemaContentLoader = Future<String> Function(String assetPath);

class AISchemaValidator {
  AISchemaValidator({SchemaContentLoader? schemaContentLoader})
      : _schemaContentLoader = schemaContentLoader ?? rootBundle.loadString;

  final SchemaContentLoader _schemaContentLoader;
  final Map<String, JsonSchema> _cache = <String, JsonSchema>{};

  Future<void> validate({
    required String schemaVersion,
    required Map<String, dynamic> json,
  }) async {
    if (json['schemaVersion'] != schemaVersion) {
      throw SchemaValidationException(
        'schemaVersion mismatch. expected=$schemaVersion actual=${json['schemaVersion']}',
      );
    }

    final schema = await _loadSchema(schemaVersion);
    final results = schema.validate(json);
    if (!results.isValid) {
      final errors =
          results.errors.map((e) => e.toString()).toList(growable: false);
      throw SchemaValidationException(
        'JSON does not match schema $schemaVersion',
        errors: errors,
      );
    }
  }

  Future<JsonSchema> _loadSchema(String schemaVersion) async {
    final cached = _cache[schemaVersion];
    if (cached != null) return cached;

    final assetPath = AISchemaRegistry.assetPathFor(schemaVersion);
    final raw = await _schemaContentLoader(assetPath);
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw SchemaValidationException(
          'Schema asset must decode to object: $assetPath');
    }

    final schema = JsonSchema.create(decoded);
    _cache[schemaVersion] = schema;
    return schema;
  }
}
