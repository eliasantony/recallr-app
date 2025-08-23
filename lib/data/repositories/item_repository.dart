import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_provider.dart';
import '../models/item.dart';

final itemRepositoryProvider = Provider<ItemRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return ItemRepository(dio);
});

class ItemRepository {
  final Dio _dio;
  ItemRepository(this._dio);

  Future<PaginatedItems> listItems({
    bool? isRecipe,
    String? platform,
    String? topic,
    String? after,
    int? limit,
  }) async {
    final res = await _dio.get(
      '/items',
      queryParameters: {
        if (isRecipe != null) 'is_recipe': isRecipe,
        if (platform != null) 'platform': platform,
        if (topic != null) 'topic': topic,
        if (after != null) 'after': after,
        if (limit != null) 'limit': limit,
      },
    );
    return PaginatedItems.fromJson(res.data as Map<String, dynamic>);
  }

  Future<ItemDetail> getItem(String id) async {
    final res = await _dio.get('/items/$id');
    return ItemDetail.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> rebuild(String id) async {
    await _dio.post('/items/$id/rebuild');
  }
}
