import '../../../pantry/domain/entities/pantry_item.dart';
import '../entities/consumption_log.dart';
import '../entities/depletion_prediction.dart';

class DepletionPredictionService {
  const DepletionPredictionService();

  List<DepletionPrediction> predict({
    required List<PantryItem> pantryItems,
    required List<ConsumptionLog> logs,
  }) {
    return pantryItems.map((item) {
      final itemLogs = logs
          .where((log) => log.pantryItemId == item.id)
          .toList(growable: false);

      if (itemLogs.isEmpty) {
        return DepletionPrediction(
          pantryItemId: item.id,
          pantryItemName: item.name,
          likelyLow: item.quantity <= 1,
          averageDailyUsage: 0,
          estimatedDaysRemaining: item.quantity <= 0 ? 0 : 30,
          message: item.quantity <= 1
              ? '${item.name} likely low based on inventory level'
              : '${item.name} has no usage history yet',
        );
      }

      final totalConsumed =
          itemLogs.fold<double>(0, (sum, log) => sum + log.quantityConsumed);
      final first = itemLogs
          .map((log) => log.consumedAt)
          .reduce((a, b) => a.isBefore(b) ? a : b);
      final daysTracked = DateTime.now().difference(first).inDays.clamp(1, 365);
      final averageDailyUsage = totalConsumed / daysTracked;
      final daysRemaining = averageDailyUsage <= 0
          ? 30
          : (item.quantity / averageDailyUsage).round();
      final likelyLow = item.quantity <= 1 || daysRemaining <= 4;

      return DepletionPrediction(
        pantryItemId: item.id,
        pantryItemName: item.name,
        likelyLow: likelyLow,
        averageDailyUsage: averageDailyUsage,
        estimatedDaysRemaining: daysRemaining,
        message: likelyLow
            ? '${item.name} likely low based on usage pattern'
            : '${item.name} has stable stock',
      );
    }).toList(growable: false);
  }
}
