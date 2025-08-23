// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Ingredient _$IngredientFromJson(Map<String, dynamic> json) => _Ingredient(
  name: json['name'] as String,
  quantity: (json['quantity'] as num?)?.toDouble(),
  unit: json['unit'] as String?,
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$IngredientToJson(_Ingredient instance) =>
    <String, dynamic>{
      'name': instance.name,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'notes': instance.notes,
    };

_RecipeStep _$RecipeStepFromJson(Map<String, dynamic> json) => _RecipeStep(
  index: (json['index'] as num).toInt(),
  instruction: json['instruction'] as String,
  timerMinutes: (json['timer_minutes'] as num?)?.toInt(),
);

Map<String, dynamic> _$RecipeStepToJson(_RecipeStep instance) =>
    <String, dynamic>{
      'index': instance.index,
      'instruction': instance.instruction,
      'timer_minutes': instance.timerMinutes,
    };

_RecipeModel _$RecipeModelFromJson(Map<String, dynamic> json) => _RecipeModel(
  recipeId: json['recipe_id'] as String,
  title: json['title'] as String,
  author: json['author'] as String?,
  servings: (json['servings'] as num?)?.toInt(),
  totalTimeMinutes: (json['total_time_minutes'] as num?)?.toInt(),
  ingredients:
      (json['ingredients'] as List<dynamic>?)
          ?.map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Ingredient>[],
  steps:
      (json['steps'] as List<dynamic>?)
          ?.map((e) => RecipeStep.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <RecipeStep>[],
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$RecipeModelToJson(_RecipeModel instance) =>
    <String, dynamic>{
      'recipe_id': instance.recipeId,
      'title': instance.title,
      'author': instance.author,
      'servings': instance.servings,
      'total_time_minutes': instance.totalTimeMinutes,
      'ingredients': instance.ingredients,
      'steps': instance.steps,
      'tags': instance.tags,
    };
