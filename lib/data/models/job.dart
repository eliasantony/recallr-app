// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'job.freezed.dart';
part 'job.g.dart';

@freezed
abstract class IngestJob with _$IngestJob {
  const factory IngestJob({
    required String id,
    required String status, // queued|running|done|error
    @JsonKey(name: 'item_id') String? itemId,
    String? error,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _IngestJob;

  factory IngestJob.fromJson(Map<String, dynamic> json) =>
      _$IngestJobFromJson(json);
}
