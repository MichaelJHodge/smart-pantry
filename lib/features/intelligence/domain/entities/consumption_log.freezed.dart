// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'consumption_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ConsumptionLog _$ConsumptionLogFromJson(Map<String, dynamic> json) {
  return _ConsumptionLog.fromJson(json);
}

/// @nodoc
mixin _$ConsumptionLog {
  String get id => throw _privateConstructorUsedError;
  String get pantryItemId => throw _privateConstructorUsedError;
  String get pantryItemName => throw _privateConstructorUsedError;
  double get quantityConsumed => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  DateTime get consumedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConsumptionLogCopyWith<ConsumptionLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConsumptionLogCopyWith<$Res> {
  factory $ConsumptionLogCopyWith(
          ConsumptionLog value, $Res Function(ConsumptionLog) then) =
      _$ConsumptionLogCopyWithImpl<$Res, ConsumptionLog>;
  @useResult
  $Res call(
      {String id,
      String pantryItemId,
      String pantryItemName,
      double quantityConsumed,
      String unit,
      String source,
      DateTime consumedAt});
}

/// @nodoc
class _$ConsumptionLogCopyWithImpl<$Res, $Val extends ConsumptionLog>
    implements $ConsumptionLogCopyWith<$Res> {
  _$ConsumptionLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? pantryItemId = null,
    Object? pantryItemName = null,
    Object? quantityConsumed = null,
    Object? unit = null,
    Object? source = null,
    Object? consumedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      pantryItemId: null == pantryItemId
          ? _value.pantryItemId
          : pantryItemId // ignore: cast_nullable_to_non_nullable
              as String,
      pantryItemName: null == pantryItemName
          ? _value.pantryItemName
          : pantryItemName // ignore: cast_nullable_to_non_nullable
              as String,
      quantityConsumed: null == quantityConsumed
          ? _value.quantityConsumed
          : quantityConsumed // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      consumedAt: null == consumedAt
          ? _value.consumedAt
          : consumedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConsumptionLogImplCopyWith<$Res>
    implements $ConsumptionLogCopyWith<$Res> {
  factory _$$ConsumptionLogImplCopyWith(_$ConsumptionLogImpl value,
          $Res Function(_$ConsumptionLogImpl) then) =
      __$$ConsumptionLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String pantryItemId,
      String pantryItemName,
      double quantityConsumed,
      String unit,
      String source,
      DateTime consumedAt});
}

/// @nodoc
class __$$ConsumptionLogImplCopyWithImpl<$Res>
    extends _$ConsumptionLogCopyWithImpl<$Res, _$ConsumptionLogImpl>
    implements _$$ConsumptionLogImplCopyWith<$Res> {
  __$$ConsumptionLogImplCopyWithImpl(
      _$ConsumptionLogImpl _value, $Res Function(_$ConsumptionLogImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? pantryItemId = null,
    Object? pantryItemName = null,
    Object? quantityConsumed = null,
    Object? unit = null,
    Object? source = null,
    Object? consumedAt = null,
  }) {
    return _then(_$ConsumptionLogImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      pantryItemId: null == pantryItemId
          ? _value.pantryItemId
          : pantryItemId // ignore: cast_nullable_to_non_nullable
              as String,
      pantryItemName: null == pantryItemName
          ? _value.pantryItemName
          : pantryItemName // ignore: cast_nullable_to_non_nullable
              as String,
      quantityConsumed: null == quantityConsumed
          ? _value.quantityConsumed
          : quantityConsumed // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      consumedAt: null == consumedAt
          ? _value.consumedAt
          : consumedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConsumptionLogImpl implements _ConsumptionLog {
  const _$ConsumptionLogImpl(
      {required this.id,
      required this.pantryItemId,
      required this.pantryItemName,
      required this.quantityConsumed,
      required this.unit,
      required this.source,
      required this.consumedAt});

  factory _$ConsumptionLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConsumptionLogImplFromJson(json);

  @override
  final String id;
  @override
  final String pantryItemId;
  @override
  final String pantryItemName;
  @override
  final double quantityConsumed;
  @override
  final String unit;
  @override
  final String source;
  @override
  final DateTime consumedAt;

  @override
  String toString() {
    return 'ConsumptionLog(id: $id, pantryItemId: $pantryItemId, pantryItemName: $pantryItemName, quantityConsumed: $quantityConsumed, unit: $unit, source: $source, consumedAt: $consumedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConsumptionLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.pantryItemId, pantryItemId) ||
                other.pantryItemId == pantryItemId) &&
            (identical(other.pantryItemName, pantryItemName) ||
                other.pantryItemName == pantryItemName) &&
            (identical(other.quantityConsumed, quantityConsumed) ||
                other.quantityConsumed == quantityConsumed) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.consumedAt, consumedAt) ||
                other.consumedAt == consumedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, pantryItemId, pantryItemName,
      quantityConsumed, unit, source, consumedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConsumptionLogImplCopyWith<_$ConsumptionLogImpl> get copyWith =>
      __$$ConsumptionLogImplCopyWithImpl<_$ConsumptionLogImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConsumptionLogImplToJson(
      this,
    );
  }
}

abstract class _ConsumptionLog implements ConsumptionLog {
  const factory _ConsumptionLog(
      {required final String id,
      required final String pantryItemId,
      required final String pantryItemName,
      required final double quantityConsumed,
      required final String unit,
      required final String source,
      required final DateTime consumedAt}) = _$ConsumptionLogImpl;

  factory _ConsumptionLog.fromJson(Map<String, dynamic> json) =
      _$ConsumptionLogImpl.fromJson;

  @override
  String get id;
  @override
  String get pantryItemId;
  @override
  String get pantryItemName;
  @override
  double get quantityConsumed;
  @override
  String get unit;
  @override
  String get source;
  @override
  DateTime get consumedAt;
  @override
  @JsonKey(ignore: true)
  _$$ConsumptionLogImplCopyWith<_$ConsumptionLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
