// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item.freezed.dart';
part 'item.g.dart';

@freezed
abstract class ItemSummary with _$ItemSummary {
  const factory ItemSummary({
    required String id,
    required String title,
    required String platform,
    required String url,
    @Default(<String>[]) List<String> topics,
    @JsonKey(name: 'is_recipe') @Default(false) bool isRecipe,
    @JsonKey(name: 'author_name') String? authorName,
    @JsonKey(name: 'published_at') DateTime? publishedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'thumb_url') String? thumbUrl,
    String? summary,
  }) = _ItemSummary;

  factory ItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemSummaryFromJson(json);
}

@freezed
abstract class PaginatedItems with _$PaginatedItems {
  const factory PaginatedItems({
    required List<ItemSummary> items,
    @JsonKey(name: 'next_cursor') String? nextCursor,
  }) = _PaginatedItems;

  factory PaginatedItems.fromJson(Map<String, dynamic> json) =>
      _$PaginatedItemsFromJson(json);
}

@freezed
abstract class ItemDetail with _$ItemDetail {
  const factory ItemDetail({
    required ItemSummary item,
    Map<String, dynamic>? meta,
    Map<String, dynamic>? analysis,
    Map<String, dynamic>? recipe,
  }) = _ItemDetail;

  factory ItemDetail.fromJson(Map<String, dynamic> json) =>
      _$ItemDetailFromJson(json);
}
