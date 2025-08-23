import 'package:freezed_annotation/freezed_annotation.dart';
import 'item.dart';

part 'collection.freezed.dart';
part 'collection.g.dart';

@freezed
abstract class CollectionModel with _$CollectionModel {
  const factory CollectionModel({
    required String id,
    required String name,
    String? description,
    String? color, // "#RRGGBB" (optional)
    String? icon, // string key (optional)
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _CollectionModel;

  factory CollectionModel.fromJson(Map<String, dynamic> json) =>
      _$CollectionModelFromJson(json);
}

@freezed
abstract class CollectionList with _$CollectionList {
  const factory CollectionList({
    required List<CollectionModel> items,
    required int page,
    @JsonKey(name: 'page_size') required int page_size,
  }) = _CollectionList;

  factory CollectionList.fromJson(Map<String, dynamic> json) =>
      _$CollectionListFromJson(json);
}

@freezed
abstract class CollectionItems with _$CollectionItems {
  const factory CollectionItems({
    required List<ItemSummary> items,
    required int page,
    @JsonKey(name: 'page_size') required int page_size,
  }) = _CollectionItems;

  factory CollectionItems.fromJson(Map<String, dynamic> json) =>
      _$CollectionItemsFromJson(json);
}
