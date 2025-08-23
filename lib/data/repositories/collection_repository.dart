import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_provider.dart';
import '../models/collection.dart';
import '../models/item.dart';

final collectionRepositoryProvider = Provider<CollectionRepository>((ref) {
  return CollectionRepository(ref.watch(dioProvider));
});

class CollectionRepository {
  final Dio _dio;
  CollectionRepository(this._dio);

  Future<CollectionList> list({int page = 1, int pageSize = 20}) async {
    final res = await _dio.get(
      '/collections',
      queryParameters: {'page': page, 'page_size': pageSize},
    );
    return CollectionList.fromJson(res.data as Map<String, dynamic>);
  }

  Future<CollectionModel> get(String id) async {
    final res = await _dio.get('/collections/$id');
    return CollectionModel.fromJson(res.data as Map<String, dynamic>);
  }

  Future<String> create({
    required String name,
    String? description,
    String? color,
    String? icon,
  }) async {
    final res = await _dio.post(
      '/collections',
      data: {
        'name': name,
        if (description != null) 'description': description,
        if (color != null) 'color': color,
        if (icon != null) 'icon': icon,
      },
    );
    return res.data['id'] as String;
  }

  Future<void> update(
    String id, {
    String? name,
    String? description,
    String? color,
    String? icon,
  }) async {
    await _dio.patch(
      '/collections/$id',
      data: {
        if (name != null) 'name': name,
        if (description != null) 'description': description,
        if (color != null) 'color': color,
        if (icon != null) 'icon': icon,
      },
    );
  }

  Future<void> remove(String id) async {
    await _dio.delete('/collections/$id');
  }

  Future<CollectionItems> listItems(
    String id, {
    int page = 1,
    int pageSize = 24,
  }) async {
    final res = await _dio.get(
      '/collections/$id/items',
      queryParameters: {'page': page, 'page_size': pageSize},
    );
    return CollectionItems.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> addItem(String id, String itemId) async {
    await _dio.post('/collections/$id/items', data: {'item_id': itemId});
  }

  Future<void> removeItem(String id, String itemId) async {
    await _dio.delete('/collections/$id/items/$itemId');
  }
}
