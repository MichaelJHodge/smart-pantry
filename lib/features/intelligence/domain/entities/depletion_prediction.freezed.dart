// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'depletion_prediction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DepletionPrediction _$DepletionPredictionFromJson(Map<String, dynamic> json) {
  return _DepletionPrediction.fromJson(json);
}

/// @nodoc
mixin _$DepletionPrediction {
  String get pantryItemId => throw _privateConstructorUsedError;
  String get pantryItemName => throw _privateConstructorUsedError;
  bool get likelyLow => throw _privateConstructorUsedError;
  double get averageDailyUsage => throw _privateConstructorUsedError;
  int get estimatedDaysRemaining => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DepletionPredictionCopyWith<DepletionPrediction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DepletionPredictionCopyWith<$Res> {
  factory $DepletionPredictionCopyWith(
          DepletionPrediction value, $Res Function(DepletionPrediction) then) =
      _$DepletionPredictionCopyWithImpl<$Res, DepletionPrediction>;
  @useResult
  $Res call(
      {String pantryItemId,
      String pantryItemName,
      bool likelyLow,
      double averageDailyUsage,
      int estimatedDaysRemaining,
      String message});
}

/// @nodoc
class _$DepletionPredictionCopyWithImpl<$Res, $Val extends DepletionPrediction>
    implements $DepletionPredictionCopyWith<$Res> {
  _$DepletionPredictionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pantryItemId = null,
    Object? pantryItemName = null,
    Object? likelyLow = null,
    Object? averageDailyUsage = null,
    Object? estimatedDaysRemaining = null,
    Object? message = null,
  }) {
    return _then(_value.copyWith(
      pantryItemId: null == pantryItemId
          ? _value.pantryItemId
          : pantryItemId // ignore: cast_nullable_to_non_nullable
              as String,
      pantryItemName: null == pantryItemName
          ? _value.pantryItemName
          : pantryItemName // ignore: cast_nullable_to_non_nullable
              as String,
      likelyLow: null == likelyLow
          ? _value.likelyLow
          : likelyLow // ignore: cast_nullable_to_non_nullable
              as bool,
      averageDailyUsage: null == averageDailyUsage
          ? _value.averageDailyUsage
          : averageDailyUsage // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedDaysRemaining: null == estimatedDaysRemaining
          ? _value.estimatedDaysRemaining
          : estimatedDaysRemaining // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DepletionPredictionImplCopyWith<$Res>
    implements $DepletionPredictionCopyWith<$Res> {
  factory _$$DepletionPredictionImplCopyWith(_$DepletionPredictionImpl value,
          $Res Function(_$DepletionPredictionImpl) then) =
      __$$DepletionPredictionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String pantryItemId,
      String pantryItemName,
      bool likelyLow,
      double averageDailyUsage,
      int estimatedDaysRemaining,
      String message});
}

/// @nodoc
class __$$DepletionPredictionImplCopyWithImpl<$Res>
    extends _$DepletionPredictionCopyWithImpl<$Res, _$DepletionPredictionImpl>
    implements _$$DepletionPredictionImplCopyWith<$Res> {
  __$$DepletionPredictionImplCopyWithImpl(_$DepletionPredictionImpl _value,
      $Res Function(_$DepletionPredictionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pantryItemId = null,
    Object? pantryItemName = null,
    Object? likelyLow = null,
    Object? averageDailyUsage = null,
    Object? estimatedDaysRemaining = null,
    Object? message = null,
  }) {
    return _then(_$DepletionPredictionImpl(
      pantryItemId: null == pantryItemId
          ? _value.pantryItemId
          : pantryItemId // ignore: cast_nullable_to_non_nullable
              as String,
      pantryItemName: null == pantryItemName
          ? _value.pantryItemName
          : pantryItemName // ignore: cast_nullable_to_non_nullable
              as String,
      likelyLow: null == likelyLow
          ? _value.likelyLow
          : likelyLow // ignore: cast_nullable_to_non_nullable
              as bool,
      averageDailyUsage: null == averageDailyUsage
          ? _value.averageDailyUsage
          : averageDailyUsage // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedDaysRemaining: null == estimatedDaysRemaining
          ? _value.estimatedDaysRemaining
          : estimatedDaysRemaining // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DepletionPredictionImpl implements _DepletionPrediction {
  const _$DepletionPredictionImpl(
      {required this.pantryItemId,
      required this.pantryItemName,
      required this.likelyLow,
      required this.averageDailyUsage,
      required this.estimatedDaysRemaining,
      required this.message});

  factory _$DepletionPredictionImpl.fromJson(Map<String, dynamic> json) =>
      _$$DepletionPredictionImplFromJson(json);

  @override
  final String pantryItemId;
  @override
  final String pantryItemName;
  @override
  final bool likelyLow;
  @override
  final double averageDailyUsage;
  @override
  final int estimatedDaysRemaining;
  @override
  final String message;

  @override
  String toString() {
    return 'DepletionPrediction(pantryItemId: $pantryItemId, pantryItemName: $pantryItemName, likelyLow: $likelyLow, averageDailyUsage: $averageDailyUsage, estimatedDaysRemaining: $estimatedDaysRemaining, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DepletionPredictionImpl &&
            (identical(other.pantryItemId, pantryItemId) ||
                other.pantryItemId == pantryItemId) &&
            (identical(other.pantryItemName, pantryItemName) ||
                other.pantryItemName == pantryItemName) &&
            (identical(other.likelyLow, likelyLow) ||
                other.likelyLow == likelyLow) &&
            (identical(other.averageDailyUsage, averageDailyUsage) ||
                other.averageDailyUsage == averageDailyUsage) &&
            (identical(other.estimatedDaysRemaining, estimatedDaysRemaining) ||
                other.estimatedDaysRemaining == estimatedDaysRemaining) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, pantryItemId, pantryItemName,
      likelyLow, averageDailyUsage, estimatedDaysRemaining, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DepletionPredictionImplCopyWith<_$DepletionPredictionImpl> get copyWith =>
      __$$DepletionPredictionImplCopyWithImpl<_$DepletionPredictionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DepletionPredictionImplToJson(
      this,
    );
  }
}

abstract class _DepletionPrediction implements DepletionPrediction {
  const factory _DepletionPrediction(
      {required final String pantryItemId,
      required final String pantryItemName,
      required final bool likelyLow,
      required final double averageDailyUsage,
      required final int estimatedDaysRemaining,
      required final String message}) = _$DepletionPredictionImpl;

  factory _DepletionPrediction.fromJson(Map<String, dynamic> json) =
      _$DepletionPredictionImpl.fromJson;

  @override
  String get pantryItemId;
  @override
  String get pantryItemName;
  @override
  bool get likelyLow;
  @override
  double get averageDailyUsage;
  @override
  int get estimatedDaysRemaining;
  @override
  String get message;
  @override
  @JsonKey(ignore: true)
  _$$DepletionPredictionImplCopyWith<_$DepletionPredictionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
