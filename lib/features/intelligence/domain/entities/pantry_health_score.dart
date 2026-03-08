import 'package:freezed_annotation/freezed_annotation.dart';

part 'pantry_health_score.freezed.dart';
part 'pantry_health_score.g.dart';

@freezed
class PantryHealthScore with _$PantryHealthScore {
  const factory PantryHealthScore({
    required int score,
    required int freshnessScore,
    required int diversityScore,
    required int wastePenalty,
    required int overstockPenalty,
    required String summary,
  }) = _PantryHealthScore;

  factory PantryHealthScore.fromJson(Map<String, dynamic> json) =>
      _$PantryHealthScoreFromJson(json);
}
