import 'package:freezed_annotation/freezed_annotation.dart';

part 'substitution_rule.freezed.dart';
part 'substitution_rule.g.dart';

@freezed
class SubstitutionRule with _$SubstitutionRule {
  const factory SubstitutionRule({
    required String original,
    required String substitute,
    @Default(1.0) double ratio,
    @Default('1:1 swap') String note,
  }) = _SubstitutionRule;

  factory SubstitutionRule.fromJson(Map<String, dynamic> json) =>
      _$SubstitutionRuleFromJson(json);
}
