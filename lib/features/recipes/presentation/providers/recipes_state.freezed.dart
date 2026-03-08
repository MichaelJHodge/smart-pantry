// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipes_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RecipesState {
  List<Recipe> get recipes => throw _privateConstructorUsedError;
  Set<String> get selectedRecipeIds => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  DateTime? get lastGeneratedAt => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RecipesStateCopyWith<RecipesState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecipesStateCopyWith<$Res> {
  factory $RecipesStateCopyWith(
          RecipesState value, $Res Function(RecipesState) then) =
      _$RecipesStateCopyWithImpl<$Res, RecipesState>;
  @useResult
  $Res call(
      {List<Recipe> recipes,
      Set<String> selectedRecipeIds,
      bool isLoading,
      DateTime? lastGeneratedAt,
      String? error});
}

/// @nodoc
class _$RecipesStateCopyWithImpl<$Res, $Val extends RecipesState>
    implements $RecipesStateCopyWith<$Res> {
  _$RecipesStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recipes = null,
    Object? selectedRecipeIds = null,
    Object? isLoading = null,
    Object? lastGeneratedAt = freezed,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      recipes: null == recipes
          ? _value.recipes
          : recipes // ignore: cast_nullable_to_non_nullable
              as List<Recipe>,
      selectedRecipeIds: null == selectedRecipeIds
          ? _value.selectedRecipeIds
          : selectedRecipeIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      lastGeneratedAt: freezed == lastGeneratedAt
          ? _value.lastGeneratedAt
          : lastGeneratedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecipesStateImplCopyWith<$Res>
    implements $RecipesStateCopyWith<$Res> {
  factory _$$RecipesStateImplCopyWith(
          _$RecipesStateImpl value, $Res Function(_$RecipesStateImpl) then) =
      __$$RecipesStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<Recipe> recipes,
      Set<String> selectedRecipeIds,
      bool isLoading,
      DateTime? lastGeneratedAt,
      String? error});
}

/// @nodoc
class __$$RecipesStateImplCopyWithImpl<$Res>
    extends _$RecipesStateCopyWithImpl<$Res, _$RecipesStateImpl>
    implements _$$RecipesStateImplCopyWith<$Res> {
  __$$RecipesStateImplCopyWithImpl(
      _$RecipesStateImpl _value, $Res Function(_$RecipesStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recipes = null,
    Object? selectedRecipeIds = null,
    Object? isLoading = null,
    Object? lastGeneratedAt = freezed,
    Object? error = freezed,
  }) {
    return _then(_$RecipesStateImpl(
      recipes: null == recipes
          ? _value._recipes
          : recipes // ignore: cast_nullable_to_non_nullable
              as List<Recipe>,
      selectedRecipeIds: null == selectedRecipeIds
          ? _value._selectedRecipeIds
          : selectedRecipeIds // ignore: cast_nullable_to_non_nullable
              as Set<String>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      lastGeneratedAt: freezed == lastGeneratedAt
          ? _value.lastGeneratedAt
          : lastGeneratedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$RecipesStateImpl implements _RecipesState {
  const _$RecipesStateImpl(
      {final List<Recipe> recipes = const <Recipe>[],
      final Set<String> selectedRecipeIds = const <String>{},
      this.isLoading = false,
      this.lastGeneratedAt,
      this.error})
      : _recipes = recipes,
        _selectedRecipeIds = selectedRecipeIds;

  final List<Recipe> _recipes;
  @override
  @JsonKey()
  List<Recipe> get recipes {
    if (_recipes is EqualUnmodifiableListView) return _recipes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recipes);
  }

  final Set<String> _selectedRecipeIds;
  @override
  @JsonKey()
  Set<String> get selectedRecipeIds {
    if (_selectedRecipeIds is EqualUnmodifiableSetView)
      return _selectedRecipeIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableSetView(_selectedRecipeIds);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final DateTime? lastGeneratedAt;
  @override
  final String? error;

  @override
  String toString() {
    return 'RecipesState(recipes: $recipes, selectedRecipeIds: $selectedRecipeIds, isLoading: $isLoading, lastGeneratedAt: $lastGeneratedAt, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecipesStateImpl &&
            const DeepCollectionEquality().equals(other._recipes, _recipes) &&
            const DeepCollectionEquality()
                .equals(other._selectedRecipeIds, _selectedRecipeIds) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.lastGeneratedAt, lastGeneratedAt) ||
                other.lastGeneratedAt == lastGeneratedAt) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_recipes),
      const DeepCollectionEquality().hash(_selectedRecipeIds),
      isLoading,
      lastGeneratedAt,
      error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecipesStateImplCopyWith<_$RecipesStateImpl> get copyWith =>
      __$$RecipesStateImplCopyWithImpl<_$RecipesStateImpl>(this, _$identity);
}

abstract class _RecipesState implements RecipesState {
  const factory _RecipesState(
      {final List<Recipe> recipes,
      final Set<String> selectedRecipeIds,
      final bool isLoading,
      final DateTime? lastGeneratedAt,
      final String? error}) = _$RecipesStateImpl;

  @override
  List<Recipe> get recipes;
  @override
  Set<String> get selectedRecipeIds;
  @override
  bool get isLoading;
  @override
  DateTime? get lastGeneratedAt;
  @override
  String? get error;
  @override
  @JsonKey(ignore: true)
  _$$RecipesStateImplCopyWith<_$RecipesStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
