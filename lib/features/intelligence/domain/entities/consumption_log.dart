import 'package:freezed_annotation/freezed_annotation.dart';

part 'consumption_log.freezed.dart';
part 'consumption_log.g.dart';

@freezed
class ConsumptionLog with _$ConsumptionLog {
  const factory ConsumptionLog({
    required String id,
    required String pantryItemId,
    required String pantryItemName,
    required double quantityConsumed,
    required String unit,
    required String source,
    required DateTime consumedAt,
  }) = _ConsumptionLog;

  factory ConsumptionLog.fromJson(Map<String, dynamic> json) =>
      _$ConsumptionLogFromJson(json);
}
