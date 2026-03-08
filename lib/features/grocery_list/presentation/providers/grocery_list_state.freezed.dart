// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grocery_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$GroceryListState {
  List<GroceryItem> get items => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get showOptimizedBanner => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $GroceryListStateCopyWith<GroceryListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroceryListStateCopyWith<$Res> {
  factory $GroceryListStateCopyWith(
          GroceryListState value, $Res Function(GroceryListState) then) =
      _$GroceryListStateCopyWithImpl<$Res, GroceryListState>;
  @useResult
  $Res call(
      {List<GroceryItem> items,
      bool isLoading,
      bool showOptimizedBanner,
      String? error});
}

/// @nodoc
class _$GroceryListStateCopyWithImpl<$Res, $Val extends GroceryListState>
    implements $GroceryListStateCopyWith<$Res> {
  _$GroceryListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isLoading = null,
    Object? showOptimizedBanner = null,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<GroceryItem>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      showOptimizedBanner: null == showOptimizedBanner
          ? _value.showOptimizedBanner
          : showOptimizedBanner // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GroceryListStateImplCopyWith<$Res>
    implements $GroceryListStateCopyWith<$Res> {
  factory _$$GroceryListStateImplCopyWith(_$GroceryListStateImpl value,
          $Res Function(_$GroceryListStateImpl) then) =
      __$$GroceryListStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<GroceryItem> items,
      bool isLoading,
      bool showOptimizedBanner,
      String? error});
}

/// @nodoc
class __$$GroceryListStateImplCopyWithImpl<$Res>
    extends _$GroceryListStateCopyWithImpl<$Res, _$GroceryListStateImpl>
    implements _$$GroceryListStateImplCopyWith<$Res> {
  __$$GroceryListStateImplCopyWithImpl(_$GroceryListStateImpl _value,
      $Res Function(_$GroceryListStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? isLoading = null,
    Object? showOptimizedBanner = null,
    Object? error = freezed,
  }) {
    return _then(_$GroceryListStateImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<GroceryItem>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      showOptimizedBanner: null == showOptimizedBanner
          ? _value.showOptimizedBanner
          : showOptimizedBanner // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$GroceryListStateImpl implements _GroceryListState {
  const _$GroceryListStateImpl(
      {final List<GroceryItem> items = const <GroceryItem>[],
      this.isLoading = false,
      this.showOptimizedBanner = false,
      this.error})
      : _items = items;

  final List<GroceryItem> _items;
  @override
  @JsonKey()
  List<GroceryItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool showOptimizedBanner;
  @override
  final String? error;

  @override
  String toString() {
    return 'GroceryListState(items: $items, isLoading: $isLoading, showOptimizedBanner: $showOptimizedBanner, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroceryListStateImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.showOptimizedBanner, showOptimizedBanner) ||
                other.showOptimizedBanner == showOptimizedBanner) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_items),
      isLoading,
      showOptimizedBanner,
      error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GroceryListStateImplCopyWith<_$GroceryListStateImpl> get copyWith =>
      __$$GroceryListStateImplCopyWithImpl<_$GroceryListStateImpl>(
          this, _$identity);
}

abstract class _GroceryListState implements GroceryListState {
  const factory _GroceryListState(
      {final List<GroceryItem> items,
      final bool isLoading,
      final bool showOptimizedBanner,
      final String? error}) = _$GroceryListStateImpl;

  @override
  List<GroceryItem> get items;
  @override
  bool get isLoading;
  @override
  bool get showOptimizedBanner;
  @override
  String? get error;
  @override
  @JsonKey(ignore: true)
  _$$GroceryListStateImplCopyWith<_$GroceryListStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
