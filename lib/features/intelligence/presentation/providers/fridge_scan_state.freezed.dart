// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fridge_scan_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FridgeScanState {
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;
  FridgeScanResult? get result => throw _privateConstructorUsedError;
  Set<String> get selectedNames => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FridgeScanStateCopyWith<FridgeScanState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FridgeScanStateCopyWith<$Res> {
  factory $FridgeScanStateCopyWith(
          FridgeScanState value, $Res Function(FridgeScanState) then) =
      _$FridgeScanStateCopyWithImpl<$Res, FridgeScanState>;
  @useResult
  $Res call(
      {bool isLoading,
      String? error,
      FridgeScanResult? result,
      Set<String> selectedNames});

  $FridgeScanResultCopyWith<$Res>? get result;
}

/// @nodoc
class _$FridgeScanStateCopyWithImpl<$Res, $Val extends FridgeScanState>
    implements $FridgeScanStateCopyWith<$Res> {
  _$FridgeScanStateCopyWithImpl(this._value, this._then);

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
    Object? selectedNames = null,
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
              as FridgeScanResult?,
      selectedNames: null == selectedNames
          ? _value.selectedNames
          : selectedNames // ignore: cast_nullable_to_non_nullable
              as Set<String>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $FridgeScanResultCopyWith<$Res>? get result {
    if (_value.result == null) {
      return null;
    }

    return $FridgeScanResultCopyWith<$Res>(_value.result!, (value) {
      return _then(_value.copyWith(result: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FridgeScanStateImplCopyWith<$Res>
    implements $FridgeScanStateCopyWith<$Res> {
  factory _$$FridgeScanStateImplCopyWith(_$FridgeScanStateImpl value,
          $Res Function(_$FridgeScanStateImpl) then) =
      __$$FridgeScanStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      String? error,
      FridgeScanResult? result,
      Set<String> selectedNames});

  @override
  $FridgeScanResultCopyWith<$Res>? get result;
}

/// @nodoc
class __$$FridgeScanStateImplCopyWithImpl<$Res>
    extends _$FridgeScanStateCopyWithImpl<$Res, _$FridgeScanStateImpl>
    implements _$$FridgeScanStateImplCopyWith<$Res> {
  __$$FridgeScanStateImplCopyWithImpl(
      _$FridgeScanStateImpl _value, $Res Function(_$FridgeScanStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? error = freezed,
    Object? result = freezed,
    Object? selectedNames = null,
  }) {
    return _then(_$FridgeScanStateImpl(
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
              as FridgeScanResult?,
      selectedNames: null == selectedNames
          ? _value._selectedNames
          : selectedNames // ignore: cast_nullable_to_non_nullable
              as Set<String>,
    ));
  }
}

/// @nodoc

class _$FridgeScanStateImpl implements _FridgeScanState {
  const _$FridgeScanStateImpl(
      {this.isLoading = false,
      this.error,
      this.result,
      final Set<String> selectedNames = const <String>{}})
      : _selectedNames = selectedNames;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;
  @override
  final FridgeScanResult? result;
  final Set<String> _selectedNames;
  @override
  @JsonKey()
  Set<String> get selectedNames {
    if (_selectedNames is EqualUnmodifiableSetView) return _selectedNames;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_selectedNames);
  }

  @override
  String toString() {
    return 'FridgeScanState(isLoading: $isLoading, error: $error, result: $result, selectedNames: $selectedNames)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FridgeScanStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.result, result) || other.result == result) &&
            const DeepCollectionEquality()
                .equals(other._selectedNames, _selectedNames));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, error, result,
      const DeepCollectionEquality().hash(_selectedNames));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FridgeScanStateImplCopyWith<_$FridgeScanStateImpl> get copyWith =>
      __$$FridgeScanStateImplCopyWithImpl<_$FridgeScanStateImpl>(
          this, _$identity);
}

abstract class _FridgeScanState implements FridgeScanState {
  const factory _FridgeScanState(
      {final bool isLoading,
      final String? error,
      final FridgeScanResult? result,
      final Set<String> selectedNames}) = _$FridgeScanStateImpl;

  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  FridgeScanResult? get result;
  @override
  Set<String> get selectedNames;
  @override
  @JsonKey(ignore: true)
  _$$FridgeScanStateImplCopyWith<_$FridgeScanStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
