import 'package:freezed_annotation/freezed_annotation.dart';

part 'weekly_insight_report.freezed.dart';
part 'weekly_insight_report.g.dart';

@freezed
class WeeklyInsightReport with _$WeeklyInsightReport {
  const factory WeeklyInsightReport({
    required DateTime weekStart,
    required DateTime weekEnd,
    required List<String> topWastedItems,
    required List<String> quantityAdjustmentSuggestions,
    required List<String> behavioralSuggestions,
    required double estimatedMoneyLost,
    required Map<String, int> wasteByCategory,
  }) = _WeeklyInsightReport;

  factory WeeklyInsightReport.fromJson(Map<String, dynamic> json) =>
      _$WeeklyInsightReportFromJson(json);
}
