// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemSummary _$ItemSummaryFromJson(Map<String, dynamic> json) => _ItemSummary(
  id: json['id'] as String,
  title: json['title'] as String,
  platform: json['platform'] as String,
  url: json['url'] as String,
  topics:
      (json['topics'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isRecipe: json['is_recipe'] as bool? ?? false,
  authorName: json['author_name'] as String?,
  publishedAt: json['published_at'] == null
      ? null
      : DateTime.parse(json['published_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  thumbUrl: json['thumb_url'] as String?,
  summary: json['summary'] as String?,
);

Map<String, dynamic> _$ItemSummaryToJson(_ItemSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'platform': instance.platform,
      'url': instance.url,
      'topics': instance.topics,
      'is_recipe': instance.isRecipe,
      'author_name': instance.authorName,
      'published_at': instance.publishedAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'thumb_url': instance.thumbUrl,
      'summary': instance.summary,
    };

_PaginatedItems _$PaginatedItemsFromJson(Map<String, dynamic> json) =>
    _PaginatedItems(
      items: (json['items'] as List<dynamic>)
          .map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['next_cursor'] as String?,
    );

Map<String, dynamic> _$PaginatedItemsToJson(_PaginatedItems instance) =>
    <String, dynamic>{
      'items': instance.items,
      'next_cursor': instance.nextCursor,
    };

_ItemDetail _$ItemDetailFromJson(Map<String, dynamic> json) => _ItemDetail(
  item: ItemSummary.fromJson(json['item'] as Map<String, dynamic>),
  meta: json['meta'] as Map<String, dynamic>?,
  analysis: json['analysis'] as Map<String, dynamic>?,
  recipe: json['recipe'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$ItemDetailToJson(_ItemDetail instance) =>
    <String, dynamic>{
      'item': instance.item,
      'meta': instance.meta,
      'analysis': instance.analysis,
      'recipe': instance.recipe,
    };
