import '../entities/waste_event.dart';
import '../entities/weekly_insight_report.dart';

class WasteAnalyticsService {
  const WasteAnalyticsService();

  WeeklyInsightReport buildWeeklyReport({
    required DateTime weekStart,
    required DateTime weekEnd,
    required List<WasteEvent> wasteEvents,
  }) {
    final inWeek = wasteEvents.where(
      (event) =>
          !event.removedAt.isBefore(weekStart) &&
          !event.removedAt.isAfter(weekEnd),
    );

    final events = inWeek.toList(growable: false);
    final grouped = <String, int>{};
    final categoryCount = <String, int>{};
    var moneyLost = 0.0;

    for (final event in events) {
      grouped[event.itemName] = (grouped[event.itemName] ?? 0) + 1;
      categoryCount[event.category] = (categoryCount[event.category] ?? 0) + 1;
      moneyLost += event.estimatedCost;
    }

    final topItems = grouped.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final topWastedItems =
        topItems.take(3).map((e) => '${e.key} (${e.value}x)').toList();

    return WeeklyInsightReport(
      weekStart: weekStart,
      weekEnd: weekEnd,
      topWastedItems: topWastedItems,
      quantityAdjustmentSuggestions: topWastedItems
          .map((item) => 'Buy smaller amounts of ${item.split(' (').first}')
          .toList(growable: false),
      behavioralSuggestions: [
        if (events.isNotEmpty)
          'Prioritize expiring-item recipes earlier in the week.',
        if (events.length >= 3) 'Set reminders for high-waste categories.',
      ],
      estimatedMoneyLost: moneyLost,
      wasteByCategory: categoryCount,
    );
  }
}
