// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IngestJob _$IngestJobFromJson(Map<String, dynamic> json) => _IngestJob(
  id: json['id'] as String,
  status: json['status'] as String,
  itemId: json['item_id'] as String?,
  error: json['error'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$IngestJobToJson(_IngestJob instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'item_id': instance.itemId,
      'error': instance.error,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
