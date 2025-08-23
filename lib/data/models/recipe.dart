// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recipe.freezed.dart';
part 'recipe.g.dart';

@freezed
abstract class Ingredient with _$Ingredient {
  const factory Ingredient({
    required String name,
    double? quantity,
    String? unit,
    String? notes,
  }) = _Ingredient;

  factory Ingredient.fromJson(Map<String, dynamic> json) =>
      _$IngredientFromJson(json);
}

@freezed
abstract class RecipeStep with _$RecipeStep {
  const factory RecipeStep({
    required int index,
    required String instruction,
    @JsonKey(name: 'timer_minutes') int? timerMinutes,
  }) = _RecipeStep;

  factory RecipeStep.fromJson(Map<String, dynamic> json) =>
      _$RecipeStepFromJson(json);
}

@freezed
abstract class RecipeModel with _$RecipeModel {
  const factory RecipeModel({
    @JsonKey(name: 'recipe_id') required String recipeId,
    required String title,
    String? author,
    int? servings,
    @JsonKey(name: 'total_time_minutes') int? totalTimeMinutes,
    @Default(<Ingredient>[]) List<Ingredient> ingredients,
    @Default(<RecipeStep>[]) List<RecipeStep> steps,
    @Default(<String>[]) List<String> tags,
  }) = _RecipeModel;

  factory RecipeModel.fromJson(Map<String, dynamic> json) =>
      _$RecipeModelFromJson(json);
}
