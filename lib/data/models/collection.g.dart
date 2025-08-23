// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollectionModel _$CollectionModelFromJson(Map<String, dynamic> json) =>
    _CollectionModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$CollectionModelToJson(_CollectionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'color': instance.color,
      'icon': instance.icon,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_CollectionList _$CollectionListFromJson(Map<String, dynamic> json) =>
    _CollectionList(
      items: (json['items'] as List<dynamic>)
          .map((e) => CollectionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
    );

Map<String, dynamic> _$CollectionListToJson(_CollectionList instance) =>
    <String, dynamic>{
      'items': instance.items,
      'page': instance.page,
      'page_size': instance.page_size,
    };

_CollectionItems _$CollectionItemsFromJson(Map<String, dynamic> json) =>
    _CollectionItems(
      items: (json['items'] as List<dynamic>)
          .map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num).toInt(),
      page_size: (json['page_size'] as num).toInt(),
    );

Map<String, dynamic> _$CollectionItemsToJson(_CollectionItems instance) =>
    <String, dynamic>{
      'items': instance.items,
      'page': instance.page,
      'page_size': instance.page_size,
    };
