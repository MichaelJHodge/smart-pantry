import '../../../features/intelligence/domain/entities/receipt.dart';
import '../../../features/intelligence/domain/entities/weekly_insight_report.dart';
import '../../../features/recipes/domain/entities/recipe.dart';
import '../ai_schema_registry.dart';
import '../dtos/receipt_parsing_dto.dart';
import '../dtos/recipe_generation_dto.dart';
import '../dtos/weekly_waste_insight_dto.dart';
import '../mappers/ai_domain_mappers.dart';

sealed class AIRequest<T> {
  const AIRequest();

  String get schemaVersion;

  Map<String, dynamic> toInput();

  T mapFromDto(dynamic dto);
}

class ReceiptParsingRequest extends AIRequest<Receipt> {
  const ReceiptParsingRequest({
    required this.imagePath,
    this.ocrRawText,
  });

  final String imagePath;
  final String? ocrRawText;

  @override
  String get schemaVersion => AISchemaRegistry.receiptParsing;

  @override
  Map<String, dynamic> toInput() => {
        'imagePath': imagePath,
        'ocrRawText': ocrRawText,
      };

  @override
  Receipt mapFromDto(dynamic dto) {
    if (dto is! ReceiptParsingDto) {
      throw ArgumentError(
          'Expected ReceiptParsingDto, received ${dto.runtimeType}');
    }
    return AIDomainMappers.toReceiptEntity(dto);
  }
}

class RecipeGenerationRequest extends AIRequest<List<Recipe>> {
  const RecipeGenerationRequest({
    required this.pantryItems,
    required this.householdConstraints,
    this.maxRecipes = 5,
  });

  final List<Map<String, dynamic>> pantryItems;
  final Map<String, dynamic> householdConstraints;
  final int maxRecipes;

  @override
  String get schemaVersion => AISchemaRegistry.recipeGeneration;

  @override
  Map<String, dynamic> toInput() => {
        'pantryItems': pantryItems,
        'householdConstraints': householdConstraints,
        'maxRecipes': maxRecipes,
      };

  @override
  List<Recipe> mapFromDto(dynamic dto) {
    if (dto is! RecipeGenerationDto) {
      throw ArgumentError(
          'Expected RecipeGenerationDto, received ${dto.runtimeType}');
    }
    return AIDomainMappers.toRecipeEntities(dto);
  }
}

class WeeklyWasteInsightRequest extends AIRequest<WeeklyInsightReport> {
  const WeeklyWasteInsightRequest({
    required this.weekStartDate,
    required this.weekEndDate,
    required this.wasteEvents,
    required this.pantrySnapshot,
  });

  final DateTime weekStartDate;
  final DateTime weekEndDate;
  final List<Map<String, dynamic>> wasteEvents;
  final List<Map<String, dynamic>> pantrySnapshot;

  @override
  String get schemaVersion => AISchemaRegistry.weeklyWasteInsight;

  @override
  Map<String, dynamic> toInput() => {
        'weekStartDate': weekStartDate.toIso8601String(),
        'weekEndDate': weekEndDate.toIso8601String(),
        'wasteEvents': wasteEvents,
        'pantrySnapshot': pantrySnapshot,
      };

  @override
  WeeklyInsightReport mapFromDto(dynamic dto) {
    if (dto is! WeeklyWasteInsightDto) {
      throw ArgumentError(
          'Expected WeeklyWasteInsightDto, received ${dto.runtimeType}');
    }
    return AIDomainMappers.toWeeklyInsightEntity(dto);
  }
}
