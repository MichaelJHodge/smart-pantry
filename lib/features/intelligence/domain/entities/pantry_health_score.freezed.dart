// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pantry_health_score.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PantryHealthScore _$PantryHealthScoreFromJson(Map<String, dynamic> json) {
  return _PantryHealthScore.fromJson(json);
}

/// @nodoc
mixin _$PantryHealthScore {
  int get score => throw _privateConstructorUsedError;
  int get freshnessScore => throw _privateConstructorUsedError;
  int get diversityScore => throw _privateConstructorUsedError;
  int get wastePenalty => throw _privateConstructorUsedError;
  int get overstockPenalty => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PantryHealthScoreCopyWith<PantryHealthScore> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PantryHealthScoreCopyWith<$Res> {
  factory $PantryHealthScoreCopyWith(
          PantryHealthScore value, $Res Function(PantryHealthScore) then) =
      _$PantryHealthScoreCopyWithImpl<$Res, PantryHealthScore>;
  @useResult
  $Res call(
      {int score,
      int freshnessScore,
      int diversityScore,
      int wastePenalty,
      int overstockPenalty,
      String summary});
}

/// @nodoc
class _$PantryHealthScoreCopyWithImpl<$Res, $Val extends PantryHealthScore>
    implements $PantryHealthScoreCopyWith<$Res> {
  _$PantryHealthScoreCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? score = null,
    Object? freshnessScore = null,
    Object? diversityScore = null,
    Object? wastePenalty = null,
    Object? overstockPenalty = null,
    Object? summary = null,
  }) {
    return _then(_value.copyWith(
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      freshnessScore: null == freshnessScore
          ? _value.freshnessScore
          : freshnessScore // ignore: cast_nullable_to_non_nullable
              as int,
      diversityScore: null == diversityScore
          ? _value.diversityScore
          : diversityScore // ignore: cast_nullable_to_non_nullable
              as int,
      wastePenalty: null == wastePenalty
          ? _value.wastePenalty
          : wastePenalty // ignore: cast_nullable_to_non_nullable
              as int,
      overstockPenalty: null == overstockPenalty
          ? _value.overstockPenalty
          : overstockPenalty // ignore: cast_nullable_to_non_nullable
              as int,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PantryHealthScoreImplCopyWith<$Res>
    implements $PantryHealthScoreCopyWith<$Res> {
  factory _$$PantryHealthScoreImplCopyWith(_$PantryHealthScoreImpl value,
          $Res Function(_$PantryHealthScoreImpl) then) =
      __$$PantryHealthScoreImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int score,
      int freshnessScore,
      int diversityScore,
      int wastePenalty,
      int overstockPenalty,
      String summary});
}

/// @nodoc
class __$$PantryHealthScoreImplCopyWithImpl<$Res>
    extends _$PantryHealthScoreCopyWithImpl<$Res, _$PantryHealthScoreImpl>
    implements _$$PantryHealthScoreImplCopyWith<$Res> {
  __$$PantryHealthScoreImplCopyWithImpl(_$PantryHealthScoreImpl _value,
      $Res Function(_$PantryHealthScoreImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? score = null,
    Object? freshnessScore = null,
    Object? diversityScore = null,
    Object? wastePenalty = null,
    Object? overstockPenalty = null,
    Object? summary = null,
  }) {
    return _then(_$PantryHealthScoreImpl(
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      freshnessScore: null == freshnessScore
          ? _value.freshnessScore
          : freshnessScore // ignore: cast_nullable_to_non_nullable
              as int,
      diversityScore: null == diversityScore
          ? _value.diversityScore
          : diversityScore // ignore: cast_nullable_to_non_nullable
              as int,
      wastePenalty: null == wastePenalty
          ? _value.wastePenalty
          : wastePenalty // ignore: cast_nullable_to_non_nullable
              as int,
      overstockPenalty: null == overstockPenalty
          ? _value.overstockPenalty
          : overstockPenalty // ignore: cast_nullable_to_non_nullable
              as int,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PantryHealthScoreImpl implements _PantryHealthScore {
  const _$PantryHealthScoreImpl(
      {required this.score,
      required this.freshnessScore,
      required this.diversityScore,
      required this.wastePenalty,
      required this.overstockPenalty,
      required this.summary});

  factory _$PantryHealthScoreImpl.fromJson(Map<String, dynamic> json) =>
      _$$PantryHealthScoreImplFromJson(json);

  @override
  final int score;
  @override
  final int freshnessScore;
  @override
  final int diversityScore;
  @override
  final int wastePenalty;
  @override
  final int overstockPenalty;
  @override
  final String summary;

  @override
  String toString() {
    return 'PantryHealthScore(score: $score, freshnessScore: $freshnessScore, diversityScore: $diversityScore, wastePenalty: $wastePenalty, overstockPenalty: $overstockPenalty, summary: $summary)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PantryHealthScoreImpl &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.freshnessScore, freshnessScore) ||
                other.freshnessScore == freshnessScore) &&
            (identical(other.diversityScore, diversityScore) ||
                other.diversityScore == diversityScore) &&
            (identical(other.wastePenalty, wastePenalty) ||
                other.wastePenalty == wastePenalty) &&
            (identical(other.overstockPenalty, overstockPenalty) ||
                other.overstockPenalty == overstockPenalty) &&
            (identical(other.summary, summary) || other.summary == summary));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, score, freshnessScore,
      diversityScore, wastePenalty, overstockPenalty, summary);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PantryHealthScoreImplCopyWith<_$PantryHealthScoreImpl> get copyWith =>
      __$$PantryHealthScoreImplCopyWithImpl<_$PantryHealthScoreImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PantryHealthScoreImplToJson(
      this,
    );
  }
}

abstract class _PantryHealthScore implements PantryHealthScore {
  const factory _PantryHealthScore(
      {required final int score,
      required final int freshnessScore,
      required final int diversityScore,
      required final int wastePenalty,
      required final int overstockPenalty,
      required final String summary}) = _$PantryHealthScoreImpl;

  factory _PantryHealthScore.fromJson(Map<String, dynamic> json) =
      _$PantryHealthScoreImpl.fromJson;

  @override
  int get score;
  @override
  int get freshnessScore;
  @override
  int get diversityScore;
  @override
  int get wastePenalty;
  @override
  int get overstockPenalty;
  @override
  String get summary;
  @override
  @JsonKey(ignore: true)
  _$$PantryHealthScoreImplCopyWith<_$PantryHealthScoreImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
