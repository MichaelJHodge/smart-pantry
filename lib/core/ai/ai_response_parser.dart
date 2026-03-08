import 'dart:convert';

import 'ai_exceptions.dart';
import 'ai_schema_registry.dart';
import 'dtos/receipt_parsing_dto.dart';
import 'dtos/recipe_generation_dto.dart';
import 'dtos/weekly_waste_insight_dto.dart';
import 'schema_validator.dart';

class AIResponseParser {
  const AIResponseParser(this._schemaValidator);

  final AISchemaValidator _schemaValidator;

  Future<ReceiptParsingDto> parseReceiptParsing(String raw) async {
    final json = _decodeObject(raw);
    await _schemaValidator.validate(
      schemaVersion: AISchemaRegistry.receiptParsing,
      json: json,
    );

    final itemsRaw = _asList(json['items'], 'items');
    final items = itemsRaw.map((itemRaw) {
      final item = _asMap(itemRaw, 'items[]');
      final confidence =
          _round3(_asNum(item['confidenceScore'], 'confidenceScore'));
      if (confidence < 0 || confidence > 1) {
        throw SemanticValidationException('confidenceScore out of bounds');
      }
      return ReceiptParsingItemDto(
        rawLineText: _asString(item['rawLineText'], 'rawLineText'),
        normalizedName: _asNullableString(item['normalizedName']),
        brand: _asNullableString(item['brand']),
        quantity: _asNum(item['quantity'], 'quantity'),
        unit: _asString(item['unit'], 'unit'),
        pricePerUnit: _asNullableNum(item['pricePerUnit']) != null
            ? _round2(_asNullableNum(item['pricePerUnit'])!)
            : null,
        totalPrice: _asNullableNum(item['totalPrice']) != null
            ? _round2(_asNullableNum(item['totalPrice'])!)
            : null,
        category: _asString(item['category'], 'category'),
        estimatedShelfLifeDays:
            _asInt(item['estimatedShelfLifeDays'], 'estimatedShelfLifeDays'),
        confidenceScore: confidence,
      );
    }).toList(growable: false);

    return ReceiptParsingDto(
      schemaVersion: _asString(json['schemaVersion'], 'schemaVersion'),
      storeName: _asNullableString(json['storeName']),
      purchaseDate: _asNullableDateTime(json['purchaseDate']),
      currency: _asNullableString(json['currency']),
      totalAmount: _asNullableNum(json['totalAmount']) != null
          ? _round2(_asNullableNum(json['totalAmount'])!)
          : null,
      items: items,
    );
  }

  Future<RecipeGenerationDto> parseRecipeGeneration(String raw) async {
    final json = _decodeObject(raw);
    await _schemaValidator.validate(
      schemaVersion: AISchemaRegistry.recipeGeneration,
      json: json,
    );

    final recipesRaw = _asList(json['recipes'], 'recipes');
    final recipes = recipesRaw.map((recipeRaw) {
      final recipe = _asMap(recipeRaw, 'recipes[]');
      final expiringScore = _round3(_asNum(
          recipe['expiringUtilizationScore'], 'expiringUtilizationScore'));
      if (expiringScore < 0 || expiringScore > 1) {
        throw SemanticValidationException(
            'expiringUtilizationScore out of bounds');
      }

      final ingredients =
          _asList(recipe['ingredients'], 'ingredients').map((ingredientRaw) {
        final ingredient = _asMap(ingredientRaw, 'ingredients[]');
        final urgency = _round3(_asNum(
            ingredient['expirationUrgencyScore'], 'expirationUrgencyScore'));
        if (urgency < 0 || urgency > 1) {
          throw SemanticValidationException(
              'expirationUrgencyScore out of bounds');
        }
        return GeneratedIngredientDto(
          name: _asString(ingredient['name'], 'name'),
          quantity: _asNum(ingredient['quantity'], 'quantity'),
          unit: _asString(ingredient['unit'], 'unit'),
          fromPantry: _asBool(ingredient['fromPantry'], 'fromPantry'),
          expirationUrgencyScore: urgency,
        );
      }).toList(growable: false);

      final substitutions =
          _asList(recipe['substitutionsApplied'], 'substitutionsApplied')
              .map((subRaw) {
        final sub = _asMap(subRaw, 'substitutionsApplied[]');
        return GeneratedSubstitutionDto(
          originalIngredient:
              _asString(sub['originalIngredient'], 'originalIngredient'),
          substitutedWith: _asString(sub['substitutedWith'], 'substitutedWith'),
          substitutionReason:
              _asString(sub['substitutionReason'], 'substitutionReason'),
          pantryAvailable: _asBool(sub['pantryAvailable'], 'pantryAvailable'),
        );
      }).toList(growable: false);

      return GeneratedRecipeDto(
        id: _asString(recipe['id'], 'id'),
        title: _asString(recipe['title'], 'title'),
        description: _asString(recipe['description'], 'description'),
        servings: _asInt(recipe['servings'], 'servings'),
        totalTimeMinutes:
            _asInt(recipe['totalTimeMinutes'], 'totalTimeMinutes'),
        expiringItemsUsedCount:
            _asInt(recipe['expiringItemsUsedCount'], 'expiringItemsUsedCount'),
        expiringUtilizationScore: expiringScore,
        ingredients: ingredients,
        substitutionsApplied: substitutions,
        missingIngredients:
            _asList(recipe['missingIngredients'], 'missingIngredients')
                .map((e) => _asString(e, 'missingIngredient'))
                .toList(growable: false),
        instructions: _asList(recipe['instructions'], 'instructions')
            .map((e) => _asString(e, 'instruction'))
            .toList(growable: false),
        estimatedCostSavings:
            _asNullableNum(recipe['estimatedCostSavings']) != null
                ? _round2(_asNullableNum(recipe['estimatedCostSavings'])!)
                : null,
      );
    }).toList(growable: false);

    return RecipeGenerationDto(
      schemaVersion: _asString(json['schemaVersion'], 'schemaVersion'),
      recipes: recipes,
    );
  }

  Future<WeeklyWasteInsightDto> parseWeeklyWasteInsight(String raw) async {
    final json = _decodeObject(raw);
    await _schemaValidator.validate(
      schemaVersion: AISchemaRegistry.weeklyWasteInsight,
      json: json,
    );

    final weekStart =
        _asDate(_asString(json['weekStartDate'], 'weekStartDate'));
    final weekEnd = _asDate(_asString(json['weekEndDate'], 'weekEndDate'));
    if (weekEnd.isBefore(weekStart)) {
      throw SemanticValidationException(
          'weekEndDate must be on or after weekStartDate');
    }

    final wasteRate =
        _round3(_asNum(json['wasteRatePercentage'], 'wasteRatePercentage'));
    if (wasteRate < 0 || wasteRate > 100) {
      throw SemanticValidationException('wasteRatePercentage out of bounds');
    }

    final mostWastedItems =
        _asList(json['mostWastedItems'], 'mostWastedItems').map((rawItem) {
      final item = _asMap(rawItem, 'mostWastedItems[]');
      return MostWastedItemDto(
        name: _asString(item['name'], 'name'),
        timesWasted: _asInt(item['timesWasted'], 'timesWasted'),
        estimatedCostLost:
            _round2(_asNum(item['estimatedCostLost'], 'estimatedCostLost')),
        averageDaysUntilExpired: _round3(
            _asNum(item['averageDaysUntilExpired'], 'averageDaysUntilExpired')),
      );
    }).toList(growable: false);

    final categoryBreakdown =
        _asList(json['categoryWasteBreakdown'], 'categoryWasteBreakdown')
            .map((rawItem) {
      final item = _asMap(rawItem, 'categoryWasteBreakdown[]');
      return CategoryWasteBreakdownDto(
        category: _asString(item['category'], 'category'),
        estimatedCostLost:
            _round2(_asNum(item['estimatedCostLost'], 'estimatedCostLost')),
        wastedCount: _asInt(item['wastedCount'], 'wastedCount'),
      );
    }).toList(growable: false);

    final suggestedAdjustments =
        _asList(json['suggestedAdjustments'], 'suggestedAdjustments')
            .map((rawItem) {
      final item = _asMap(rawItem, 'suggestedAdjustments[]');
      return SuggestedAdjustmentDto(
        itemName: _asString(item['itemName'], 'itemName'),
        recommendedQuantityChangePercentage: _round3(_asNum(
            item['recommendedQuantityChangePercentage'],
            'recommendedQuantityChangePercentage')),
        reasoning: _asString(item['reasoning'], 'reasoning'),
      );
    }).toList(growable: false);

    final pantryHealthScore =
        _asInt(json['pantryHealthScore'], 'pantryHealthScore');
    if (pantryHealthScore < 0 || pantryHealthScore > 100) {
      throw SemanticValidationException('pantryHealthScore out of bounds');
    }

    return WeeklyWasteInsightDto(
      schemaVersion: _asString(json['schemaVersion'], 'schemaVersion'),
      weekStartDate: weekStart,
      weekEndDate: weekEnd,
      totalWasteCost: _round2(_asNum(json['totalWasteCost'], 'totalWasteCost')),
      wasteRatePercentage: wasteRate,
      mostWastedItems: mostWastedItems,
      categoryWasteBreakdown: categoryBreakdown,
      behavioralInsights:
          _asList(json['behavioralInsights'], 'behavioralInsights')
              .map((e) => _asString(e, 'behavioralInsight'))
              .toList(growable: false),
      suggestedAdjustments: suggestedAdjustments,
      pantryHealthScore: pantryHealthScore,
      summaryMessage: _asString(json['summaryMessage'], 'summaryMessage'),
    );
  }

  Map<String, dynamic> _decodeObject(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        throw AIParsingException('AI output must decode into JSON object');
      }
      return decoded;
    } on FormatException catch (error) {
      throw AIParsingException('AI output is not valid JSON', cause: error);
    }
  }

  Map<String, dynamic> _asMap(Object? value, String field) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return value.cast<String, dynamic>();
    throw AIParsingException('Expected object for field: $field');
  }

  List<dynamic> _asList(Object? value, String field) {
    if (value is List<dynamic>) return value;
    throw AIParsingException('Expected array for field: $field');
  }

  String _asString(Object? value, String field) {
    if (value is String) return value;
    throw AIParsingException('Expected string for field: $field');
  }

  String? _asNullableString(Object? value) {
    if (value == null) return null;
    if (value is String) return value;
    throw AIParsingException('Expected nullable string');
  }

  bool _asBool(Object? value, String field) {
    if (value is bool) return value;
    throw AIParsingException('Expected bool for field: $field');
  }

  int _asInt(Object? value, String field) {
    if (value is int) return value;
    if (value is num && value == value.roundToDouble()) return value.toInt();
    throw AIParsingException('Expected integer for field: $field');
  }

  double _asNum(Object? value, String field) {
    if (value is num) return value.toDouble();
    throw AIParsingException('Expected numeric value for field: $field');
  }

  double? _asNullableNum(Object? value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    throw AIParsingException('Expected nullable numeric value');
  }

  DateTime? _asNullableDateTime(Object? value) {
    final text = _asNullableString(value);
    if (text == null) return null;
    final parsed = DateTime.tryParse(text);
    if (parsed == null) throw AIParsingException('Invalid date-time: $text');
    return parsed;
  }

  DateTime _asDate(String value) {
    final parsed = DateTime.tryParse(value);
    if (parsed == null) throw AIParsingException('Invalid date: $value');
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  double _round2(double value) => double.parse(value.toStringAsFixed(2));
  double _round3(double value) => double.parse(value.toStringAsFixed(3));
}
