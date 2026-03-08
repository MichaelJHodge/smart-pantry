import 'package:freezed_annotation/freezed_annotation.dart';

part 'depletion_prediction.freezed.dart';
part 'depletion_prediction.g.dart';

@freezed
class DepletionPrediction with _$DepletionPrediction {
  const factory DepletionPrediction({
    required String pantryItemId,
    required String pantryItemName,
    required bool likelyLow,
    required double averageDailyUsage,
    required int estimatedDaysRemaining,
    required String message,
  }) = _DepletionPrediction;

  factory DepletionPrediction.fromJson(Map<String, dynamic> json) =>
      _$DepletionPredictionFromJson(json);
}
