// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'household_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HouseholdMemberImpl _$$HouseholdMemberImplFromJson(
        Map<String, dynamic> json) =>
    _$HouseholdMemberImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      dietaryRestrictions: (json['dietaryRestrictions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      allergies: (json['allergies'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      preferences: (json['preferences'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$$HouseholdMemberImplToJson(
        _$HouseholdMemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'dietaryRestrictions': instance.dietaryRestrictions,
      'allergies': instance.allergies,
      'preferences': instance.preferences,
    };
