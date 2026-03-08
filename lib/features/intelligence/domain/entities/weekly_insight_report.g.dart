// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weekly_insight_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeeklyInsightReportImpl _$$WeeklyInsightReportImplFromJson(
        Map<String, dynamic> json) =>
    _$WeeklyInsightReportImpl(
      weekStart: DateTime.parse(json['weekStart'] as String),
      weekEnd: DateTime.parse(json['weekEnd'] as String),
      topWastedItems: (json['topWastedItems'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      quantityAdjustmentSuggestions:
          (json['quantityAdjustmentSuggestions'] as List<dynamic>)
              .map((e) => e as String)
              .toList(),
      behavioralSuggestions: (json['behavioralSuggestions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      estimatedMoneyLost: (json['estimatedMoneyLost'] as num).toDouble(),
      wasteByCategory: Map<String, int>.from(json['wasteByCategory'] as Map),
    );

Map<String, dynamic> _$$WeeklyInsightReportImplToJson(
        _$WeeklyInsightReportImpl instance) =>
    <String, dynamic>{
      'weekStart': instance.weekStart.toIso8601String(),
      'weekEnd': instance.weekEnd.toIso8601String(),
      'topWastedItems': instance.topWastedItems,
      'quantityAdjustmentSuggestions': instance.quantityAdjustmentSuggestions,
      'behavioralSuggestions': instance.behavioralSuggestions,
      'estimatedMoneyLost': instance.estimatedMoneyLost,
      'wasteByCategory': instance.wasteByCategory,
    };
