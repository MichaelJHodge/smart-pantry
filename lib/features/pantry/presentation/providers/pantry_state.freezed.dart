// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pantry_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PantryState {
  List<PantryItem> get items => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $PantryStateCopyWith<PantryState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PantryStateCopyWith<$Res> {
  factory $PantryStateCopyWith(
          PantryState value, $Res Function(PantryState) then) =
      _$PantryStateCopyWithImpl<$Res, PantryState>;
  @useResult
  $Res call({List<PantryItem> items, bool isLoading, String? error});
}

/// @nodoc
class _$PantryStateCopyWithImpl<$Res, $Val extends PantryState>
    implements $PantryStateCopyWith<$Res> {
  _$PantryStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PantryItem>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PantryStateImplCopyWith<$Res>
    implements $PantryStateCopyWith<$Res> {
  factory _$$PantryStateImplCopyWith(
          _$PantryStateImpl value, $Res Function(_$PantryStateImpl) then) =
      __$$PantryStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<PantryItem> items, bool isLoading, String? error});
}

/// @nodoc
class __$$PantryStateImplCopyWithImpl<$Res>
    extends _$PantryStateCopyWithImpl<$Res, _$PantryStateImpl>
    implements _$$PantryStateImplCopyWith<$Res> {
  __$$PantryStateImplCopyWithImpl(
      _$PantryStateImpl _value, $Res Function(_$PantryStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isLoading = null,
    Object? error = freezed,
  }) {
    return _then(_$PantryStateImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PantryItem>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$PantryStateImpl implements _PantryState {
  const _$PantryStateImpl(
      {final List<PantryItem> items = const <PantryItem>[],
      this.isLoading = false,
      this.error})
      : _items = items;

  final List<PantryItem> _items;
  @override
  @JsonKey()
  List<PantryItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? error;

  @override
  String toString() {
    return 'PantryState(items: $items, isLoading: $isLoading, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PantryStateImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_items), isLoading, error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PantryStateImplCopyWith<_$PantryStateImpl> get copyWith =>
      __$$PantryStateImplCopyWithImpl<_$PantryStateImpl>(this, _$identity);
}

abstract class _PantryState implements PantryState {
  const factory _PantryState(
      {final List<PantryItem> items,
      final bool isLoading,
      final String? error}) = _$PantryStateImpl;

  @override
  List<PantryItem> get items;
  @override
  bool get isLoading;
  @override
  String? get error;
  @override
  @JsonKey(ignore: true)
  _$$PantryStateImplCopyWith<_$PantryStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
