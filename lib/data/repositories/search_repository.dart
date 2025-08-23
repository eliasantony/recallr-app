import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_provider.dart';
import '../models/search.dart';

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepository(ref.watch(dioProvider));
});

class SearchRepository {
  final Dio _dio;
  SearchRepository(this._dio);

  Future<List<SearchResult>> search({
    required String q,
    int k = 10,
    bool? isRecipe,
    String? platform,
    String? topic,
  }) async {
    final res = await _dio.post(
      '/search',
      data: {
        'q': q,
        'k': k,
        if (isRecipe != null) 'is_recipe': isRecipe,
        if (platform != null) 'platform': platform,
        if (topic != null) 'topic': topic,
      },
    );
    final list = (res.data['results'] as List).cast<Map<String, dynamic>>();
    return list.map(SearchResult.fromJson).toList();
  }
}
