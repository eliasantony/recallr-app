// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchResult _$SearchResultFromJson(Map<String, dynamic> json) =>
    _SearchResult(
      id: json['id'] as String,
      title: json['title'] as String,
      platform: json['platform'] as String,
      url: json['url'] as String,
      topics:
          (json['topics'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      isRecipe: json['is_recipe'] as bool? ?? false,
      authorName: json['author_name'] as String?,
      publishedAt: json['published_at'] == null
          ? null
          : DateTime.parse(json['published_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      distance: (json['distance'] as num).toDouble(),
      snippet: json['snippet'] as String?,
    );

Map<String, dynamic> _$SearchResultToJson(_SearchResult instance) =>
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
      'distance': instance.distance,
      'snippet': instance.snippet,
    };
