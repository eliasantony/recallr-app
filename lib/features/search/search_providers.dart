import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/search.dart';
import '../../data/repositories/search_repository.dart';

final searchControllerProvider =
    AsyncNotifierProvider<SearchController, List<SearchResult>>(
      () => SearchController(),
    );

class SearchController extends AsyncNotifier<List<SearchResult>> {
  String _lastQ = '';

  @override
  Future<List<SearchResult>> build() async => [];

  Future<void> search(String q) async {
    if (q.trim().isEmpty) {
      state = const AsyncData([]);
      return;
    }
    _lastQ = q;
    state = const AsyncLoading();
    final repo = ref.read(searchRepositoryProvider);
    state = await AsyncValue.guard(() => repo.search(q: q, k: 20));
  }

  void retry() {
    if (_lastQ.isNotEmpty) {
      search(_lastQ);
    }
  }
}
