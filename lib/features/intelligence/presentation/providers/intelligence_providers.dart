import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/ai/ai_response_parser.dart';
import '../../../../core/ai/orchestration/ai_orchestrator.dart';
import '../../../../core/ai/orchestration/ai_provider.dart' as orchestration;
import '../../../../core/ai/prompting/prompt_registry.dart';
import '../../../../core/ai/schema_validator.dart';
import '../../../../core/utils/providers.dart';
import '../../../pantry/presentation/providers/pantry_notifier.dart';
import '../../../recipes/presentation/providers/recipes_notifier.dart';
import '../../domain/entities/consumption_log.dart';
import '../../domain/entities/household_member.dart';
import '../../domain/entities/waste_event.dart';
import '../../domain/services/consumption_engine.dart';
import '../../domain/services/depletion_prediction_service.dart';
import '../../domain/services/expiring_use_case.dart';
import '../../domain/services/fridge_vision_service.dart';
import '../../domain/services/household_constraint_service.dart';
import '../../domain/services/pantry_health_calculator.dart';
import '../../domain/services/receipt_ingestion_service.dart';
import '../../domain/services/substitution_engine.dart';
import '../../domain/services/waste_analytics_service.dart';

final orchestrationAIProvider = Provider<orchestration.AIProvider>((ref) {
  return orchestration.LegacyAIProviderAdapter(ref.watch(aiProvider));
});

final aiOrchestratorProvider = Provider<AIOrchestrator>((ref) {
  final validator = AISchemaValidator();
  final parser = AIResponseParser(validator);
  return AIOrchestrator(
    provider: ref.watch(orchestrationAIProvider),
    registry: const PromptRegistry(),
    parser: parser,
  );
});

final receiptIngestionServiceProvider =
    Provider<ReceiptIngestionService>((ref) {
  final service = ReceiptIngestionService(
      aiOrchestrator: ref.watch(aiOrchestratorProvider));
  ref.onDispose(() {
    service.dispose();
  });
  return service;
});

final consumptionEngineProvider =
    Provider<ConsumptionEngine>((ref) => ConsumptionEngine());
final depletionPredictionServiceProvider = Provider<DepletionPredictionService>(
    (ref) => const DepletionPredictionService());
final wasteAnalyticsServiceProvider =
    Provider<WasteAnalyticsService>((ref) => const WasteAnalyticsService());
final substitutionEngineProvider =
    Provider<SubstitutionEngine>((ref) => const SubstitutionEngine());
final pantryHealthCalculatorProvider =
    Provider<PantryHealthCalculator>((ref) => const PantryHealthCalculator());
final householdConstraintServiceProvider = Provider<HouseholdConstraintService>(
    (ref) => const HouseholdConstraintService());
final expiringUseCaseProvider =
    Provider<ExpiringUseCase>((ref) => const ExpiringUseCase());
final fridgeVisionServiceProvider =
    Provider<FridgeVisionService>((ref) => const FridgeVisionService());

final consumptionLogsProvider =
    StateProvider<List<ConsumptionLog>>((ref) => const []);
final wasteEventsProvider = StateProvider<List<WasteEvent>>((ref) => const []);
final householdMembersProvider =
    StateProvider<List<HouseholdMember>>((ref) => const []);

final pantryHealthScoreProvider = Provider((ref) {
  final pantryItems = ref.watch(pantryNotifierProvider).items;
  final wasteEvents = ref.watch(wasteEventsProvider);
  return ref
      .watch(pantryHealthCalculatorProvider)
      .calculate(pantryItems: pantryItems, wasteEvents: wasteEvents);
});

final weeklyInsightReportProvider = Provider((ref) {
  final now = DateTime.now();
  final weekStart = now.subtract(Duration(days: now.weekday - 1));
  final weekEnd = weekStart.add(const Duration(days: 6));
  return ref.watch(wasteAnalyticsServiceProvider).buildWeeklyReport(
        weekStart: weekStart,
        weekEnd: weekEnd,
        wasteEvents: ref.watch(wasteEventsProvider),
      );
});

final depletionPredictionsProvider = Provider((ref) {
  return ref.watch(depletionPredictionServiceProvider).predict(
        pantryItems: ref.watch(pantryNotifierProvider).items,
        logs: ref.watch(consumptionLogsProvider),
      );
});

final outOfStockStaplesProvider = Provider<List<String>>((ref) {
  return ref
      .watch(pantryNotifierProvider)
      .items
      .where((item) => item.isStaple && item.quantity <= 0)
      .map((item) => item.name)
      .toList(growable: false);
});

final useItSoonRecipesProvider = Provider((ref) {
  final recipeState = ref.watch(recipesNotifierProvider);
  final pantryItems = ref.watch(pantryNotifierProvider).items;
  return ref.watch(expiringUseCaseProvider).rankByExpiringUtilization(
        recipes: recipeState.recipes,
        pantryItems: pantryItems,
      );
});
