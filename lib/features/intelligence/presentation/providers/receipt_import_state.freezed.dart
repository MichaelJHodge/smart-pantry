// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'receipt_import_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ReceiptImportState {
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  ReceiptIngestionResult? get result => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ReceiptImportStateCopyWith<ReceiptImportState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReceiptImportStateCopyWith<$Res> {
  factory $ReceiptImportStateCopyWith(
          ReceiptImportState value, $Res Function(ReceiptImportState) then) =
      _$ReceiptImportStateCopyWithImpl<$Res, ReceiptImportState>;
  @useResult
  $Res call({bool isLoading, String? error, ReceiptIngestionResult? result});

  $ReceiptIngestionResultCopyWith<$Res>? get result;
}

/// @nodoc
class _$ReceiptImportStateCopyWithImpl<$Res, $Val extends ReceiptImportState>
    implements $ReceiptImportStateCopyWith<$Res> {
  _$ReceiptImportStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? result = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as ReceiptIngestionResult?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ReceiptIngestionResultCopyWith<$Res>? get result {
    if (_value.result == null) {
      return null;
    }

    return $ReceiptIngestionResultCopyWith<$Res>(_value.result!, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReceiptImportStateImplCopyWith<$Res>
    implements $ReceiptImportStateCopyWith<$Res> {
  factory _$$ReceiptImportStateImplCopyWith(_$ReceiptImportStateImpl value,
          $Res Function(_$ReceiptImportStateImpl) then) =
      __$$ReceiptImportStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, String? error, ReceiptIngestionResult? result});

  @override
  $ReceiptIngestionResultCopyWith<$Res>? get result;
}

/// @nodoc
class __$$ReceiptImportStateImplCopyWithImpl<$Res>
    extends _$ReceiptImportStateCopyWithImpl<$Res, _$ReceiptImportStateImpl>
    implements _$$ReceiptImportStateImplCopyWith<$Res> {
  __$$ReceiptImportStateImplCopyWithImpl(_$ReceiptImportStateImpl _value,
      $Res Function(_$ReceiptImportStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? result = freezed,
  }) {
    return _then(_$ReceiptImportStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      result: freezed == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as ReceiptIngestionResult?,
    ));
  }
}

/// @nodoc

class _$ReceiptImportStateImpl implements _ReceiptImportState {
  const _$ReceiptImportStateImpl(
      {this.isLoading = false, this.error, this.result});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  @override
  final ReceiptIngestionResult? result;

  @override
  String toString() {
    return 'ReceiptImportState(isLoading: $isLoading, error: $error, result: $result)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReceiptImportStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.result, result) || other.result == result));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, error, result);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReceiptImportStateImplCopyWith<_$ReceiptImportStateImpl> get copyWith =>
      __$$ReceiptImportStateImplCopyWithImpl<_$ReceiptImportStateImpl>(
          this, _$identity);
}

abstract class _ReceiptImportState implements ReceiptImportState {
  const factory _ReceiptImportState(
      {final bool isLoading,
      final String? error,
      final ReceiptIngestionResult? result}) = _$ReceiptImportStateImpl;

  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  ReceiptIngestionResult? get result;
  @override
  @JsonKey(ignore: true)
  _$$ReceiptImportStateImplCopyWith<_$ReceiptImportStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
