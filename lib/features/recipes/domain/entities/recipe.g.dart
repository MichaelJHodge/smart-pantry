// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecipeImpl _$$RecipeImplFromJson(Map<String, dynamic> json) => _$RecipeImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      ingredients: (json['ingredients'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      instructions: (json['instructions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      missingIngredients: (json['missingIngredients'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      usesExpiringItemsScore:
          (json['usesExpiringItemsScore'] as num).toDouble(),
    );

Map<String, dynamic> _$$RecipeImplToJson(_$RecipeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'ingredients': instance.ingredients,
      'instructions': instance.instructions,
      'missingIngredients': instance.missingIngredients,
      'usesExpiringItemsScore': instance.usesExpiringItemsScore,
    };
