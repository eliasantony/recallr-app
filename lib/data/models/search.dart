// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'search.freezed.dart';
part 'search.g.dart';

@freezed
abstract class SearchResult with _$SearchResult {
  const factory SearchResult({
    required String id,
    required String title,
    required String platform,
    required String url,
    @Default(<String>[]) List<String> topics,
    @JsonKey(name: 'is_recipe') @Default(false) bool isRecipe,
    @JsonKey(name: 'author_name') String? authorName,
    @JsonKey(name: 'published_at') DateTime? publishedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    required double distance,
    String? snippet,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);
}
