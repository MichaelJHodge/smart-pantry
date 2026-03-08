// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences_local.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetUserPreferencesLocalCollection on Isar {
  IsarCollection<UserPreferencesLocal> get userPreferencesLocals =>
      this.collection();
}

const UserPreferencesLocalSchema = CollectionSchema(
  name: r'UserPreferencesLocal',
  id: 336453321354397120,
  properties: {
    r'allergies': PropertySchema(
      id: 0,
      name: r'allergies',
      type: IsarType.stringList,
    ),
    r'cuisinePreferences': PropertySchema(
      id: 1,
      name: r'cuisinePreferences',
      type: IsarType.stringList,
    ),
    r'dietaryRestrictions': PropertySchema(
      id: 2,
      name: r'dietaryRestrictions',
      type: IsarType.stringList,
    ),
    r'onboardingCompleted': PropertySchema(
      id: 3,
      name: r'onboardingCompleted',
      type: IsarType.bool,
    )
  },
  estimateSize: _userPreferencesLocalEstimateSize,
  serialize: _userPreferencesLocalSerialize,
  deserialize: _userPreferencesLocalDeserialize,
  deserializeProp: _userPreferencesLocalDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _userPreferencesLocalGetId,
  getLinks: _userPreferencesLocalGetLinks,
  attach: _userPreferencesLocalAttach,
  version: '3.1.0+1',
);

int _userPreferencesLocalEstimateSize(
  UserPreferencesLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.allergies.length * 3;
  {
    for (var i = 0; i < object.allergies.length; i++) {
      final value = object.allergies[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.cuisinePreferences.length * 3;
  {
    for (var i = 0; i < object.cuisinePreferences.length; i++) {
      final value = object.cuisinePreferences[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.dietaryRestrictions.length * 3;
  {
    for (var i = 0; i < object.dietaryRestrictions.length; i++) {
      final value = object.dietaryRestrictions[i];
      bytesCount += value.length * 3;
    }
  }
  return bytesCount;
}

void _userPreferencesLocalSerialize(
  UserPreferencesLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeStringList(offsets[0], object.allergies);
  writer.writeStringList(offsets[1], object.cuisinePreferences);
  writer.writeStringList(offsets[2], object.dietaryRestrictions);
  writer.writeBool(offsets[3], object.onboardingCompleted);
}

UserPreferencesLocal _userPreferencesLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = UserPreferencesLocal();
  object.allergies = reader.readStringList(offsets[0]) ?? [];
  object.cuisinePreferences = reader.readStringList(offsets[1]) ?? [];
  object.dietaryRestrictions = reader.readStringList(offsets[2]) ?? [];
  object.id = id;
  object.onboardingCompleted = reader.readBool(offsets[3]);
  return object;
}

P _userPreferencesLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringList(offset) ?? []) as P;
    case 1:
      return (reader.readStringList(offset) ?? []) as P;
    case 2:
      return (reader.readStringList(offset) ?? []) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _userPreferencesLocalGetId(UserPreferencesLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _userPreferencesLocalGetLinks(
    UserPreferencesLocal object) {
  return [];
}

void _userPreferencesLocalAttach(
    IsarCollection<dynamic> col, Id id, UserPreferencesLocal object) {
  object.id = id;
}

extension UserPreferencesLocalQueryWhereSort
    on QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QWhere> {
  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension UserPreferencesLocalQueryWhere
    on QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QWhereClause> {
  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension UserPreferencesLocalQueryFilter on QueryBuilder<UserPreferencesLocal,
    UserPreferencesLocal, QFilterCondition> {
  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'allergies',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'allergies',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'allergies',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'allergies',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'allergies',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'allergies',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
          QAfterFilterCondition>
      allergiesElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'allergies',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
          QAfterFilterCondition>
      allergiesElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'allergies',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'allergies',
        value: '',
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'allergies',
        value: '',
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'allergies',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'allergies',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'allergies',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'allergies',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'allergies',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> allergiesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'allergies',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cuisinePreferences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'cuisinePreferences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'cuisinePreferences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'cuisinePreferences',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'cuisinePreferences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'cuisinePreferences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
          QAfterFilterCondition>
      cuisinePreferencesElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'cuisinePreferences',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
          QAfterFilterCondition>
      cuisinePreferencesElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'cuisinePreferences',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'cuisinePreferences',
        value: '',
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'cuisinePreferences',
        value: '',
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cuisinePreferences',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cuisinePreferences',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cuisinePreferences',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cuisinePreferences',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cuisinePreferences',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> cuisinePreferencesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'cuisinePreferences',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dietaryRestrictions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'dietaryRestrictions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'dietaryRestrictions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'dietaryRestrictions',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'dietaryRestrictions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'dietaryRestrictions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
          QAfterFilterCondition>
      dietaryRestrictionsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'dietaryRestrictions',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
          QAfterFilterCondition>
      dietaryRestrictionsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'dietaryRestrictions',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'dietaryRestrictions',
        value: '',
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'dietaryRestrictions',
        value: '',
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dietaryRestrictions',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dietaryRestrictions',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dietaryRestrictions',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dietaryRestrictions',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dietaryRestrictions',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> dietaryRestrictionsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'dietaryRestrictions',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal,
      QAfterFilterCondition> onboardingCompletedEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'onboardingCompleted',
        value: value,
      ));
    });
  }
}

extension UserPreferencesLocalQueryObject on QueryBuilder<UserPreferencesLocal,
    UserPreferencesLocal, QFilterCondition> {}

extension UserPreferencesLocalQueryLinks on QueryBuilder<UserPreferencesLocal,
    UserPreferencesLocal, QFilterCondition> {}

extension UserPreferencesLocalQuerySortBy
    on QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QSortBy> {
  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterSortBy>
      sortByOnboardingCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.asc);
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterSortBy>
      sortByOnboardingCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.desc);
    });
  }
}

extension UserPreferencesLocalQuerySortThenBy
    on QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QSortThenBy> {
  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterSortBy>
      thenByOnboardingCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.asc);
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QAfterSortBy>
      thenByOnboardingCompletedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'onboardingCompleted', Sort.desc);
    });
  }
}

extension UserPreferencesLocalQueryWhereDistinct
    on QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QDistinct> {
  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QDistinct>
      distinctByAllergies() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'allergies');
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QDistinct>
      distinctByCuisinePreferences() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'cuisinePreferences');
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QDistinct>
      distinctByDietaryRestrictions() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'dietaryRestrictions');
    });
  }

  QueryBuilder<UserPreferencesLocal, UserPreferencesLocal, QDistinct>
      distinctByOnboardingCompleted() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'onboardingCompleted');
    });
  }
}

extension UserPreferencesLocalQueryProperty on QueryBuilder<
    UserPreferencesLocal, UserPreferencesLocal, QQueryProperty> {
  QueryBuilder<UserPreferencesLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<UserPreferencesLocal, List<String>, QQueryOperations>
      allergiesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'allergies');
    });
  }

  QueryBuilder<UserPreferencesLocal, List<String>, QQueryOperations>
      cuisinePreferencesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'cuisinePreferences');
    });
  }

  QueryBuilder<UserPreferencesLocal, List<String>, QQueryOperations>
      dietaryRestrictionsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'dietaryRestrictions');
    });
  }

  QueryBuilder<UserPreferencesLocal, bool, QQueryOperations>
      onboardingCompletedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'onboardingCompleted');
    });
  }
}
