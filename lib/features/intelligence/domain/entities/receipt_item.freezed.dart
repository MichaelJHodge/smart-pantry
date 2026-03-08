// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receipt_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReceiptItem _$ReceiptItemFromJson(Map<String, dynamic> json) {
  return _ReceiptItem.fromJson(json);
}

/// @nodoc
mixin _$ReceiptItem {
  String get rawName => throw _privateConstructorUsedError;
  String get normalizedName => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  int get defaultShelfLifeDays => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReceiptItemCopyWith<ReceiptItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceiptItemCopyWith<$Res> {
  factory $ReceiptItemCopyWith(
          ReceiptItem value, $Res Function(ReceiptItem) then) =
      _$ReceiptItemCopyWithImpl<$Res, ReceiptItem>;
  @useResult
  $Res call(
      {String rawName,
      String normalizedName,
      double quantity,
      String unit,
      double price,
      double confidence,
      String category,
      int defaultShelfLifeDays});
}

/// @nodoc
class _$ReceiptItemCopyWithImpl<$Res, $Val extends ReceiptItem>
    implements $ReceiptItemCopyWith<$Res> {
  _$ReceiptItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawName = null,
    Object? normalizedName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? price = null,
    Object? confidence = null,
    Object? category = null,
    Object? defaultShelfLifeDays = null,
  }) {
    return _then(_value.copyWith(
      rawName: null == rawName
          ? _value.rawName
          : rawName // ignore: cast_nullable_to_non_nullable
              as String,
      normalizedName: null == normalizedName
          ? _value.normalizedName
          : normalizedName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      defaultShelfLifeDays: null == defaultShelfLifeDays
          ? _value.defaultShelfLifeDays
          : defaultShelfLifeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ReceiptItemImplCopyWith<$Res>
    implements $ReceiptItemCopyWith<$Res> {
  factory _$$ReceiptItemImplCopyWith(
          _$ReceiptItemImpl value, $Res Function(_$ReceiptItemImpl) then) =
      __$$ReceiptItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String rawName,
      String normalizedName,
      double quantity,
      String unit,
      double price,
      double confidence,
      String category,
      int defaultShelfLifeDays});
}

/// @nodoc
class __$$ReceiptItemImplCopyWithImpl<$Res>
    extends _$ReceiptItemCopyWithImpl<$Res, _$ReceiptItemImpl>
    implements _$$ReceiptItemImplCopyWith<$Res> {
  __$$ReceiptItemImplCopyWithImpl(
      _$ReceiptItemImpl _value, $Res Function(_$ReceiptItemImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawName = null,
    Object? normalizedName = null,
    Object? quantity = null,
    Object? unit = null,
    Object? price = null,
    Object? confidence = null,
    Object? category = null,
    Object? defaultShelfLifeDays = null,
  }) {
    return _then(_$ReceiptItemImpl(
      rawName: null == rawName
          ? _value.rawName
          : rawName // ignore: cast_nullable_to_non_nullable
              as String,
      normalizedName: null == normalizedName
          ? _value.normalizedName
          : normalizedName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      unit: null == unit
          ? _value.unit
          : unit // ignore: cast_nullable_to_non_nullable
              as String,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      defaultShelfLifeDays: null == defaultShelfLifeDays
          ? _value.defaultShelfLifeDays
          : defaultShelfLifeDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReceiptItemImpl implements _ReceiptItem {
  const _$ReceiptItemImpl(
      {required this.rawName,
      required this.normalizedName,
      required this.quantity,
      required this.unit,
      required this.price,
      required this.confidence,
      required this.category,
      required this.defaultShelfLifeDays});

  factory _$ReceiptItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReceiptItemImplFromJson(json);

  @override
  final String rawName;
  @override
  final String normalizedName;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final double price;
  @override
  final double confidence;
  @override
  final String category;
  @override
  final int defaultShelfLifeDays;

  @override
  String toString() {
    return 'ReceiptItem(rawName: $rawName, normalizedName: $normalizedName, quantity: $quantity, unit: $unit, price: $price, confidence: $confidence, category: $category, defaultShelfLifeDays: $defaultShelfLifeDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiptItemImpl &&
            (identical(other.rawName, rawName) || other.rawName == rawName) &&
            (identical(other.normalizedName, normalizedName) ||
                other.normalizedName == normalizedName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.defaultShelfLifeDays, defaultShelfLifeDays) ||
                other.defaultShelfLifeDays == defaultShelfLifeDays));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, rawName, normalizedName,
      quantity, unit, price, confidence, category, defaultShelfLifeDays);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiptItemImplCopyWith<_$ReceiptItemImpl> get copyWith =>
      __$$ReceiptItemImplCopyWithImpl<_$ReceiptItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReceiptItemImplToJson(
      this,
    );
  }
}

abstract class _ReceiptItem implements ReceiptItem {
  const factory _ReceiptItem(
      {required final String rawName,
      required final String normalizedName,
      required final double quantity,
      required final String unit,
      required final double price,
      required final double confidence,
      required final String category,
      required final int defaultShelfLifeDays}) = _$ReceiptItemImpl;

  factory _ReceiptItem.fromJson(Map<String, dynamic> json) =
      _$ReceiptItemImpl.fromJson;

  @override
  String get rawName;
  @override
  String get normalizedName;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  double get price;
  @override
  double get confidence;
  @override
  String get category;
  @override
  int get defaultShelfLifeDays;
  @override
  @JsonKey(ignore: true)
  _$$ReceiptItemImplCopyWith<_$ReceiptItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
