// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receipt_ingestion_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReceiptIngestionResult _$ReceiptIngestionResultFromJson(
    Map<String, dynamic> json) {
  return _ReceiptIngestionResult.fromJson(json);
}

/// @nodoc
mixin _$ReceiptIngestionResult {
  Receipt get receipt => throw _privateConstructorUsedError;
  List<PantryItem> get pantryItemsToUpsert =>
      throw _privateConstructorUsedError;
  List<PriceHistoryEntry> get priceHistoryEntries =>
      throw _privateConstructorUsedError;
  List<ReceiptItem> get lowConfidenceItems =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReceiptIngestionResultCopyWith<ReceiptIngestionResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceiptIngestionResultCopyWith<$Res> {
  factory $ReceiptIngestionResultCopyWith(ReceiptIngestionResult value,
          $Res Function(ReceiptIngestionResult) then) =
      _$ReceiptIngestionResultCopyWithImpl<$Res, ReceiptIngestionResult>;
  @useResult
  $Res call(
      {Receipt receipt,
      List<PantryItem> pantryItemsToUpsert,
      List<PriceHistoryEntry> priceHistoryEntries,
      List<ReceiptItem> lowConfidenceItems});

  $ReceiptCopyWith<$Res> get receipt;
}

/// @nodoc
class _$ReceiptIngestionResultCopyWithImpl<$Res,
        $Val extends ReceiptIngestionResult>
    implements $ReceiptIngestionResultCopyWith<$Res> {
  _$ReceiptIngestionResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? receipt = null,
    Object? pantryItemsToUpsert = null,
    Object? priceHistoryEntries = null,
    Object? lowConfidenceItems = null,
  }) {
    return _then(_value.copyWith(
      receipt: null == receipt
          ? _value.receipt
          : receipt // ignore: cast_nullable_to_non_nullable
              as Receipt,
      pantryItemsToUpsert: null == pantryItemsToUpsert
          ? _value.pantryItemsToUpsert
          : pantryItemsToUpsert // ignore: cast_nullable_to_non_nullable
              as List<PantryItem>,
      priceHistoryEntries: null == priceHistoryEntries
          ? _value.priceHistoryEntries
          : priceHistoryEntries // ignore: cast_nullable_to_non_nullable
              as List<PriceHistoryEntry>,
      lowConfidenceItems: null == lowConfidenceItems
          ? _value.lowConfidenceItems
          : lowConfidenceItems // ignore: cast_nullable_to_non_nullable
              as List<ReceiptItem>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ReceiptCopyWith<$Res> get receipt {
    return $ReceiptCopyWith<$Res>(_value.receipt, (value) {
      return _then(_value.copyWith(receipt: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReceiptIngestionResultImplCopyWith<$Res>
    implements $ReceiptIngestionResultCopyWith<$Res> {
  factory _$$ReceiptIngestionResultImplCopyWith(
          _$ReceiptIngestionResultImpl value,
          $Res Function(_$ReceiptIngestionResultImpl) then) =
      __$$ReceiptIngestionResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Receipt receipt,
      List<PantryItem> pantryItemsToUpsert,
      List<PriceHistoryEntry> priceHistoryEntries,
      List<ReceiptItem> lowConfidenceItems});

  @override
  $ReceiptCopyWith<$Res> get receipt;
}

/// @nodoc
class __$$ReceiptIngestionResultImplCopyWithImpl<$Res>
    extends _$ReceiptIngestionResultCopyWithImpl<$Res,
        _$ReceiptIngestionResultImpl>
    implements _$$ReceiptIngestionResultImplCopyWith<$Res> {
  __$$ReceiptIngestionResultImplCopyWithImpl(
      _$ReceiptIngestionResultImpl _value,
      $Res Function(_$ReceiptIngestionResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? receipt = null,
    Object? pantryItemsToUpsert = null,
    Object? priceHistoryEntries = null,
    Object? lowConfidenceItems = null,
  }) {
    return _then(_$ReceiptIngestionResultImpl(
      receipt: null == receipt
          ? _value.receipt
          : receipt // ignore: cast_nullable_to_non_nullable
              as Receipt,
      pantryItemsToUpsert: null == pantryItemsToUpsert
          ? _value._pantryItemsToUpsert
          : pantryItemsToUpsert // ignore: cast_nullable_to_non_nullable
              as List<PantryItem>,
      priceHistoryEntries: null == priceHistoryEntries
          ? _value._priceHistoryEntries
          : priceHistoryEntries // ignore: cast_nullable_to_non_nullable
              as List<PriceHistoryEntry>,
      lowConfidenceItems: null == lowConfidenceItems
          ? _value._lowConfidenceItems
          : lowConfidenceItems // ignore: cast_nullable_to_non_nullable
              as List<ReceiptItem>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceiptIngestionResultImpl implements _ReceiptIngestionResult {
  const _$ReceiptIngestionResultImpl(
      {required this.receipt,
      required final List<PantryItem> pantryItemsToUpsert,
      required final List<PriceHistoryEntry> priceHistoryEntries,
      final List<ReceiptItem> lowConfidenceItems = const <ReceiptItem>[]})
      : _pantryItemsToUpsert = pantryItemsToUpsert,
        _priceHistoryEntries = priceHistoryEntries,
        _lowConfidenceItems = lowConfidenceItems;

  factory _$ReceiptIngestionResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceiptIngestionResultImplFromJson(json);

  @override
  final Receipt receipt;
  final List<PantryItem> _pantryItemsToUpsert;
  @override
  List<PantryItem> get pantryItemsToUpsert {
    if (_pantryItemsToUpsert is EqualUnmodifiableListView)
      return _pantryItemsToUpsert;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pantryItemsToUpsert);
  }

  final List<PriceHistoryEntry> _priceHistoryEntries;
  @override
  List<PriceHistoryEntry> get priceHistoryEntries {
    if (_priceHistoryEntries is EqualUnmodifiableListView)
      return _priceHistoryEntries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_priceHistoryEntries);
  }

  final List<ReceiptItem> _lowConfidenceItems;
  @override
  @JsonKey()
  List<ReceiptItem> get lowConfidenceItems {
    if (_lowConfidenceItems is EqualUnmodifiableListView)
      return _lowConfidenceItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lowConfidenceItems);
  }

  @override
  String toString() {
    return 'ReceiptIngestionResult(receipt: $receipt, pantryItemsToUpsert: $pantryItemsToUpsert, priceHistoryEntries: $priceHistoryEntries, lowConfidenceItems: $lowConfidenceItems)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiptIngestionResultImpl &&
            (identical(other.receipt, receipt) || other.receipt == receipt) &&
            const DeepCollectionEquality()
                .equals(other._pantryItemsToUpsert, _pantryItemsToUpsert) &&
            const DeepCollectionEquality()
                .equals(other._priceHistoryEntries, _priceHistoryEntries) &&
            const DeepCollectionEquality()
                .equals(other._lowConfidenceItems, _lowConfidenceItems));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      receipt,
      const DeepCollectionEquality().hash(_pantryItemsToUpsert),
      const DeepCollectionEquality().hash(_priceHistoryEntries),
      const DeepCollectionEquality().hash(_lowConfidenceItems));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiptIngestionResultImplCopyWith<_$ReceiptIngestionResultImpl>
      get copyWith => __$$ReceiptIngestionResultImplCopyWithImpl<
          _$ReceiptIngestionResultImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceiptIngestionResultImplToJson(
      this,
    );
  }
}

abstract class _ReceiptIngestionResult implements ReceiptIngestionResult {
  const factory _ReceiptIngestionResult(
          {required final Receipt receipt,
          required final List<PantryItem> pantryItemsToUpsert,
          required final List<PriceHistoryEntry> priceHistoryEntries,
          final List<ReceiptItem> lowConfidenceItems}) =
      _$ReceiptIngestionResultImpl;

  factory _ReceiptIngestionResult.fromJson(Map<String, dynamic> json) =
      _$ReceiptIngestionResultImpl.fromJson;

  @override
  Receipt get receipt;
  @override
  List<PantryItem> get pantryItemsToUpsert;
  @override
  List<PriceHistoryEntry> get priceHistoryEntries;
  @override
  List<ReceiptItem> get lowConfidenceItems;
  @override
  @JsonKey(ignore: true)
  _$$ReceiptIngestionResultImplCopyWith<_$ReceiptIngestionResultImpl>
      get copyWith => throw _privateConstructorUsedError;
}
