// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_history_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PriceHistoryEntry _$PriceHistoryEntryFromJson(Map<String, dynamic> json) {
  return _PriceHistoryEntry.fromJson(json);
}

/// @nodoc
mixin _$PriceHistoryEntry {
  String get itemName => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  DateTime get purchasedAt => throw _privateConstructorUsedError;
  String get storeName => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PriceHistoryEntryCopyWith<PriceHistoryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PriceHistoryEntryCopyWith<$Res> {
  factory $PriceHistoryEntryCopyWith(
          PriceHistoryEntry value, $Res Function(PriceHistoryEntry) then) =
      _$PriceHistoryEntryCopyWithImpl<$Res, PriceHistoryEntry>;
  @useResult
  $Res call(
      {String itemName,
      double price,
      String currency,
      DateTime purchasedAt,
      String storeName});
}

/// @nodoc
class _$PriceHistoryEntryCopyWithImpl<$Res, $Val extends PriceHistoryEntry>
    implements $PriceHistoryEntryCopyWith<$Res> {
  _$PriceHistoryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? price = null,
    Object? currency = null,
    Object? purchasedAt = null,
    Object? storeName = null,
  }) {
    return _then(_value.copyWith(
      itemName: null == itemName
          ? _value.itemName
          : itemName // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      purchasedAt: null == purchasedAt
          ? _value.purchasedAt
          : purchasedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PriceHistoryEntryImplCopyWith<$Res>
    implements $PriceHistoryEntryCopyWith<$Res> {
  factory _$$PriceHistoryEntryImplCopyWith(_$PriceHistoryEntryImpl value,
          $Res Function(_$PriceHistoryEntryImpl) then) =
      __$$PriceHistoryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String itemName,
      double price,
      String currency,
      DateTime purchasedAt,
      String storeName});
}

/// @nodoc
class __$$PriceHistoryEntryImplCopyWithImpl<$Res>
    extends _$PriceHistoryEntryCopyWithImpl<$Res, _$PriceHistoryEntryImpl>
    implements _$$PriceHistoryEntryImplCopyWith<$Res> {
  __$$PriceHistoryEntryImplCopyWithImpl(_$PriceHistoryEntryImpl _value,
      $Res Function(_$PriceHistoryEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemName = null,
    Object? price = null,
    Object? currency = null,
    Object? purchasedAt = null,
    Object? storeName = null,
  }) {
    return _then(_$PriceHistoryEntryImpl(
      itemName: null == itemName
          ? _value.itemName
          : itemName // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      purchasedAt: null == purchasedAt
          ? _value.purchasedAt
          : purchasedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      storeName: null == storeName
          ? _value.storeName
          : storeName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PriceHistoryEntryImpl implements _PriceHistoryEntry {
  const _$PriceHistoryEntryImpl(
      {required this.itemName,
      required this.price,
      required this.currency,
      required this.purchasedAt,
      required this.storeName});

  factory _$PriceHistoryEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$PriceHistoryEntryImplFromJson(json);

  @override
  final String itemName;
  @override
  final double price;
  @override
  final String currency;
  @override
  final DateTime purchasedAt;
  @override
  final String storeName;

  @override
  String toString() {
    return 'PriceHistoryEntry(itemName: $itemName, price: $price, currency: $currency, purchasedAt: $purchasedAt, storeName: $storeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PriceHistoryEntryImpl &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.purchasedAt, purchasedAt) ||
                other.purchasedAt == purchasedAt) &&
            (identical(other.storeName, storeName) ||
                other.storeName == storeName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, itemName, price, currency, purchasedAt, storeName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PriceHistoryEntryImplCopyWith<_$PriceHistoryEntryImpl> get copyWith =>
      __$$PriceHistoryEntryImplCopyWithImpl<_$PriceHistoryEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PriceHistoryEntryImplToJson(
      this,
    );
  }
}

abstract class _PriceHistoryEntry implements PriceHistoryEntry {
  const factory _PriceHistoryEntry(
      {required final String itemName,
      required final double price,
      required final String currency,
      required final DateTime purchasedAt,
      required final String storeName}) = _$PriceHistoryEntryImpl;

  factory _PriceHistoryEntry.fromJson(Map<String, dynamic> json) =
      _$PriceHistoryEntryImpl.fromJson;

  @override
  String get itemName;
  @override
  double get price;
  @override
  String get currency;
  @override
  DateTime get purchasedAt;
  @override
  String get storeName;
  @override
  @JsonKey(ignore: true)
  _$$PriceHistoryEntryImplCopyWith<_$PriceHistoryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
