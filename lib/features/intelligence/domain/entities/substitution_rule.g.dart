// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'substitution_rule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubstitutionRuleImpl _$$SubstitutionRuleImplFromJson(
        Map<String, dynamic> json) =>
    _$SubstitutionRuleImpl(
      original: json['original'] as String,
      substitute: json['substitute'] as String,
      ratio: (json['ratio'] as num?)?.toDouble() ?? 1.0,
      note: json['note'] as String? ?? '1:1 swap',
    );

Map<String, dynamic> _$$SubstitutionRuleImplToJson(
        _$SubstitutionRuleImpl instance) =>
    <String, dynamic>{
      'original': instance.original,
      'substitute': instance.substitute,
      'ratio': instance.ratio,
      'note': instance.note,
    };
