import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/features/intelligence/domain/entities/waste_event.dart';
import 'package:smart_pantry/features/intelligence/domain/services/waste_analytics_service.dart';

void main() {
  test('WasteAnalyticsService aggregates weekly waste and money lost', () {
    const service = WasteAnalyticsService();
    final now = DateTime(2026, 3, 3);

    final report = service.buildWeeklyReport(
      weekStart: DateTime(2026, 3, 2),
      weekEnd: DateTime(2026, 3, 8),
      wasteEvents: [
        WasteEvent(
          id: 'w1',
          pantryItemId: 'p1',
          itemName: 'Milk',
          category: 'Dairy',
          quantity: 1,
          unit: 'l',
          estimatedCost: 3.5,
          expiredAt: now,
          removedAt: now,
        ),
      ],
    );

    expect(report.estimatedMoneyLost, 3.5);
    expect(report.topWastedItems.first, contains('Milk'));
  });
}
