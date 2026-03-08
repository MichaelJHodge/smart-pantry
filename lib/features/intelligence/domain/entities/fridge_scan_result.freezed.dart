// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fridge_scan_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FridgeScanResult _$FridgeScanResultFromJson(Map<String, dynamic> json) {
  return _FridgeScanResult.fromJson(json);
}

/// @nodoc
mixin _$FridgeScanResult {
  String get imagePath => throw _privateConstructorUsedError;
  List<FridgeDetection> get detections => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FridgeScanResultCopyWith<FridgeScanResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FridgeScanResultCopyWith<$Res> {
  factory $FridgeScanResultCopyWith(
          FridgeScanResult value, $Res Function(FridgeScanResult) then) =
      _$FridgeScanResultCopyWithImpl<$Res, FridgeScanResult>;
  @useResult
  $Res call({String imagePath, List<FridgeDetection> detections});
}

/// @nodoc
class _$FridgeScanResultCopyWithImpl<$Res, $Val extends FridgeScanResult>
    implements $FridgeScanResultCopyWith<$Res> {
  _$FridgeScanResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imagePath = null,
    Object? detections = null,
  }) {
    return _then(_value.copyWith(
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      detections: null == detections
          ? _value.detections
          : detections // ignore: cast_nullable_to_non_nullable
              as List<FridgeDetection>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FridgeScanResultImplCopyWith<$Res>
    implements $FridgeScanResultCopyWith<$Res> {
  factory _$$FridgeScanResultImplCopyWith(_$FridgeScanResultImpl value,
          $Res Function(_$FridgeScanResultImpl) then) =
      __$$FridgeScanResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String imagePath, List<FridgeDetection> detections});
}

/// @nodoc
class __$$FridgeScanResultImplCopyWithImpl<$Res>
    extends _$FridgeScanResultCopyWithImpl<$Res, _$FridgeScanResultImpl>
    implements _$$FridgeScanResultImplCopyWith<$Res> {
  __$$FridgeScanResultImplCopyWithImpl(_$FridgeScanResultImpl _value,
      $Res Function(_$FridgeScanResultImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imagePath = null,
    Object? detections = null,
  }) {
    return _then(_$FridgeScanResultImpl(
      imagePath: null == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String,
      detections: null == detections
          ? _value._detections
          : detections // ignore: cast_nullable_to_non_nullable
              as List<FridgeDetection>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FridgeScanResultImpl implements _FridgeScanResult {
  const _$FridgeScanResultImpl(
      {required this.imagePath,
      required final List<FridgeDetection> detections})
      : _detections = detections;

  factory _$FridgeScanResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$FridgeScanResultImplFromJson(json);

  @override
  final String imagePath;
  final List<FridgeDetection> _detections;
  @override
  List<FridgeDetection> get detections {
    if (_detections is EqualUnmodifiableListView) return _detections;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_detections);
  }

  @override
  String toString() {
    return 'FridgeScanResult(imagePath: $imagePath, detections: $detections)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FridgeScanResultImpl &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            const DeepCollectionEquality()
                .equals(other._detections, _detections));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, imagePath, const DeepCollectionEquality().hash(_detections));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FridgeScanResultImplCopyWith<_$FridgeScanResultImpl> get copyWith =>
      __$$FridgeScanResultImplCopyWithImpl<_$FridgeScanResultImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FridgeScanResultImplToJson(
      this,
    );
  }
}

abstract class _FridgeScanResult implements FridgeScanResult {
  const factory _FridgeScanResult(
          {required final String imagePath,
          required final List<FridgeDetection> detections}) =
      _$FridgeScanResultImpl;

  factory _FridgeScanResult.fromJson(Map<String, dynamic> json) =
      _$FridgeScanResultImpl.fromJson;

  @override
  String get imagePath;
  @override
  List<FridgeDetection> get detections;
  @override
  @JsonKey(ignore: true)
  _$$FridgeScanResultImplCopyWith<_$FridgeScanResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FridgeDetection _$FridgeDetectionFromJson(Map<String, dynamic> json) {
  return _FridgeDetection.fromJson(json);
}

/// @nodoc
mixin _$FridgeDetection {
  String get name => throw _privateConstructorUsedError;
  double get estimatedCount => throw _privateConstructorUsedError;
  double get confidence => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FridgeDetectionCopyWith<FridgeDetection> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FridgeDetectionCopyWith<$Res> {
  factory $FridgeDetectionCopyWith(
          FridgeDetection value, $Res Function(FridgeDetection) then) =
      _$FridgeDetectionCopyWithImpl<$Res, FridgeDetection>;
  @useResult
  $Res call({String name, double estimatedCount, double confidence});
}

/// @nodoc
class _$FridgeDetectionCopyWithImpl<$Res, $Val extends FridgeDetection>
    implements $FridgeDetectionCopyWith<$Res> {
  _$FridgeDetectionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? estimatedCount = null,
    Object? confidence = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedCount: null == estimatedCount
          ? _value.estimatedCount
          : estimatedCount // ignore: cast_nullable_to_non_nullable
              as double,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FridgeDetectionImplCopyWith<$Res>
    implements $FridgeDetectionCopyWith<$Res> {
  factory _$$FridgeDetectionImplCopyWith(_$FridgeDetectionImpl value,
          $Res Function(_$FridgeDetectionImpl) then) =
      __$$FridgeDetectionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, double estimatedCount, double confidence});
}

/// @nodoc
class __$$FridgeDetectionImplCopyWithImpl<$Res>
    extends _$FridgeDetectionCopyWithImpl<$Res, _$FridgeDetectionImpl>
    implements _$$FridgeDetectionImplCopyWith<$Res> {
  __$$FridgeDetectionImplCopyWithImpl(
      _$FridgeDetectionImpl _value, $Res Function(_$FridgeDetectionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? estimatedCount = null,
    Object? confidence = null,
  }) {
    return _then(_$FridgeDetectionImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedCount: null == estimatedCount
          ? _value.estimatedCount
          : estimatedCount // ignore: cast_nullable_to_non_nullable
              as double,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FridgeDetectionImpl implements _FridgeDetection {
  const _$FridgeDetectionImpl(
      {required this.name,
      required this.estimatedCount,
      required this.confidence});

  factory _$FridgeDetectionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FridgeDetectionImplFromJson(json);

  @override
  final String name;
  @override
  final double estimatedCount;
  @override
  final double confidence;

  @override
  String toString() {
    return 'FridgeDetection(name: $name, estimatedCount: $estimatedCount, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FridgeDetectionImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.estimatedCount, estimatedCount) ||
                other.estimatedCount == estimatedCount) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, estimatedCount, confidence);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FridgeDetectionImplCopyWith<_$FridgeDetectionImpl> get copyWith =>
      __$$FridgeDetectionImplCopyWithImpl<_$FridgeDetectionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FridgeDetectionImplToJson(
      this,
    );
  }
}

abstract class _FridgeDetection implements FridgeDetection {
  const factory _FridgeDetection(
      {required final String name,
      required final double estimatedCount,
      required final double confidence}) = _$FridgeDetectionImpl;

  factory _FridgeDetection.fromJson(Map<String, dynamic> json) =
      _$FridgeDetectionImpl.fromJson;

  @override
  String get name;
  @override
  double get estimatedCount;
  @override
  double get confidence;
  @override
  @JsonKey(ignore: true)
  _$$FridgeDetectionImplCopyWith<_$FridgeDetectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
