import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/ai/ai_exceptions.dart';
import 'package:smart_pantry/core/ai/ai_schema_registry.dart';
import 'package:smart_pantry/core/ai/schema_validator.dart';

void main() {
  late AISchemaValidator validator;

  setUp(() {
    validator = AISchemaValidator(
      schemaContentLoader: (assetPath) => File(assetPath).readAsString(),
    );
  });

  test('valid JSON passes schema validation', () async {
    final json = {
      'schemaVersion': 'receipt-parsing.v1',
      'storeName': 'Fresh Market',
      'purchaseDate': '2026-03-03T18:24:00Z',
      'currency': 'USD',
      'totalAmount': 42.17,
      'items': [
        {
          'rawLineText': 'Milk 1 gal 4.99',
          'normalizedName': 'Milk',
          'brand': null,
          'quantity': 1,
          'unit': 'gal',
          'pricePerUnit': 4.99,
          'totalPrice': 4.99,
          'category': 'Dairy',
          'estimatedShelfLifeDays': 7,
          'confidenceScore': 0.95
        }
      ]
    };

    await validator.validate(
      schemaVersion: AISchemaRegistry.receiptParsing,
      json: json,
    );
  });

  test('missing required field fails schema validation', () async {
    final json = {
      'schemaVersion': 'receipt-parsing.v1',
      'storeName': 'Fresh Market',
      'purchaseDate': '2026-03-03T18:24:00Z',
      'currency': 'USD',
      'items': []
    };

    expect(
      () => validator.validate(
        schemaVersion: AISchemaRegistry.receiptParsing,
        json: json,
      ),
      throwsA(isA<SchemaValidationException>()),
    );
  });

  test('additionalProperties are rejected', () async {
    final json = {
      'schemaVersion': 'receipt-parsing.v1',
      'storeName': 'Fresh Market',
      'purchaseDate': '2026-03-03T18:24:00Z',
      'currency': 'USD',
      'totalAmount': 42.17,
      'items': [],
      'unknownField': true,
    };

    expect(
      () => validator.validate(
        schemaVersion: AISchemaRegistry.receiptParsing,
        json: json,
      ),
      throwsA(isA<SchemaValidationException>()),
    );
  });

  test('schemaVersion mismatch fails fast', () async {
    final json = {
      'schemaVersion': 'receipt-parsing.v1',
      'storeName': null,
      'purchaseDate': null,
      'currency': null,
      'totalAmount': null,
      'items': []
    };

    expect(
      () => validator.validate(
        schemaVersion: AISchemaRegistry.weeklyWasteInsight,
        json: json,
      ),
      throwsA(isA<SchemaValidationException>()),
    );
  });
}
