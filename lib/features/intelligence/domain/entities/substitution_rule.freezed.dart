// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'substitution_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SubstitutionRule _$SubstitutionRuleFromJson(Map<String, dynamic> json) {
  return _SubstitutionRule.fromJson(json);
}

/// @nodoc
mixin _$SubstitutionRule {
  String get original => throw _privateConstructorUsedError;
  String get substitute => throw _privateConstructorUsedError;
  double get ratio => throw _privateConstructorUsedError;
  String get note => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SubstitutionRuleCopyWith<SubstitutionRule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubstitutionRuleCopyWith<$Res> {
  factory $SubstitutionRuleCopyWith(
          SubstitutionRule value, $Res Function(SubstitutionRule) then) =
      _$SubstitutionRuleCopyWithImpl<$Res, SubstitutionRule>;
  @useResult
  $Res call({String original, String substitute, double ratio, String note});
}

/// @nodoc
class _$SubstitutionRuleCopyWithImpl<$Res, $Val extends SubstitutionRule>
    implements $SubstitutionRuleCopyWith<$Res> {
  _$SubstitutionRuleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? original = null,
    Object? substitute = null,
    Object? ratio = null,
    Object? note = null,
  }) {
    return _then(_value.copyWith(
      original: null == original
          ? _value.original
          : original // ignore: cast_nullable_to_non_nullable
              as String,
      substitute: null == substitute
          ? _value.substitute
          : substitute // ignore: cast_nullable_to_non_nullable
              as String,
      ratio: null == ratio
          ? _value.ratio
          : ratio // ignore: cast_nullable_to_non_nullable
              as double,
      note: null == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubstitutionRuleImplCopyWith<$Res>
    implements $SubstitutionRuleCopyWith<$Res> {
  factory _$$SubstitutionRuleImplCopyWith(_$SubstitutionRuleImpl value,
          $Res Function(_$SubstitutionRuleImpl) then) =
      __$$SubstitutionRuleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String original, String substitute, double ratio, String note});
}

/// @nodoc
class __$$SubstitutionRuleImplCopyWithImpl<$Res>
    extends _$SubstitutionRuleCopyWithImpl<$Res, _$SubstitutionRuleImpl>
    implements _$$SubstitutionRuleImplCopyWith<$Res> {
  __$$SubstitutionRuleImplCopyWithImpl(_$SubstitutionRuleImpl _value,
      $Res Function(_$SubstitutionRuleImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? original = null,
    Object? substitute = null,
    Object? ratio = null,
    Object? note = null,
  }) {
    return _then(_$SubstitutionRuleImpl(
      original: null == original
          ? _value.original
          : original // ignore: cast_nullable_to_non_nullable
              as String,
      substitute: null == substitute
          ? _value.substitute
          : substitute // ignore: cast_nullable_to_non_nullable
              as String,
      ratio: null == ratio
          ? _value.ratio
          : ratio // ignore: cast_nullable_to_non_nullable
              as double,
      note: null == note
          ? _value.note
          : note // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubstitutionRuleImpl implements _SubstitutionRule {
  const _$SubstitutionRuleImpl(
      {required this.original,
      required this.substitute,
      this.ratio = 1.0,
      this.note = '1:1 swap'});

  factory _$SubstitutionRuleImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubstitutionRuleImplFromJson(json);

  @override
  final String original;
  @override
  final String substitute;
  @override
  @JsonKey()
  final double ratio;
  @override
  @JsonKey()
  final String note;

  @override
  String toString() {
    return 'SubstitutionRule(original: $original, substitute: $substitute, ratio: $ratio, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubstitutionRuleImpl &&
            (identical(other.original, original) ||
                other.original == original) &&
            (identical(other.substitute, substitute) ||
                other.substitute == substitute) &&
            (identical(other.ratio, ratio) || other.ratio == ratio) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, original, substitute, ratio, note);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SubstitutionRuleImplCopyWith<_$SubstitutionRuleImpl> get copyWith =>
      __$$SubstitutionRuleImplCopyWithImpl<_$SubstitutionRuleImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubstitutionRuleImplToJson(
      this,
    );
  }
}

abstract class _SubstitutionRule implements SubstitutionRule {
  const factory _SubstitutionRule(
      {required final String original,
      required final String substitute,
      final double ratio,
      final String note}) = _$SubstitutionRuleImpl;

  factory _SubstitutionRule.fromJson(Map<String, dynamic> json) =
      _$SubstitutionRuleImpl.fromJson;

  @override
  String get original;
  @override
  String get substitute;
  @override
  double get ratio;
  @override
  String get note;
  @override
  @JsonKey(ignore: true)
  _$$SubstitutionRuleImplCopyWith<_$SubstitutionRuleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
