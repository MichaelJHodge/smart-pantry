// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pantry_health_score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PantryHealthScoreImpl _$$PantryHealthScoreImplFromJson(
        Map<String, dynamic> json) =>
    _$PantryHealthScoreImpl(
      score: (json['score'] as num).toInt(),
      freshnessScore: (json['freshnessScore'] as num).toInt(),
      diversityScore: (json['diversityScore'] as num).toInt(),
      wastePenalty: (json['wastePenalty'] as num).toInt(),
      overstockPenalty: (json['overstockPenalty'] as num).toInt(),
      summary: json['summary'] as String,
    );

Map<String, dynamic> _$$PantryHealthScoreImplToJson(
        _$PantryHealthScoreImpl instance) =>
    <String, dynamic>{
      'score': instance.score,
      'freshnessScore': instance.freshnessScore,
      'diversityScore': instance.diversityScore,
      'wastePenalty': instance.wastePenalty,
      'overstockPenalty': instance.overstockPenalty,
      'summary': instance.summary,
    };
