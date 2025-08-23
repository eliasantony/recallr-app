import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/search.dart';
import '../../data/models/item.dart';
import '../../data/repositories/search_repository.dart';
import '../../data/repositories/item_repository.dart';

class ItemsPageState {
  final List<ItemSummary> items;
  final String? cursor;
  final bool hasMore;
  const ItemsPageState({
    required this.items,
    required this.cursor,
    required this.hasMore,
  });
}

sealed class SearchOrFeedState {
  const SearchOrFeedState();
}

class FeedMode extends SearchOrFeedState {
  final ItemsPageState page;
  const FeedMode(this.page);
}

class SearchMode extends SearchOrFeedState {
  final String query;
  final List<SearchResult> results;
  const SearchMode(this.query, this.results);
}

final searchControllerProvider =
    AsyncNotifierProvider<SearchController, SearchOrFeedState>(
      () => SearchController(),
    );

class SearchController extends AsyncNotifier<SearchOrFeedState> {
  static const pageSize = 24;

  @override
  Future<SearchOrFeedState> build() async {
    return _loadFirstFeed();
  }

  Future<SearchOrFeedState> _loadFirstFeed() async {
    final repo = ref.read(itemRepositoryProvider);
    final res = await repo.listItems(limit: pageSize);
    return FeedMode(
      ItemsPageState(
        items: res.items,
        cursor: res.nextCursor,
        hasMore: res.nextCursor != null,
      ),
    );
  }

  Future<void> fetchNextFeed() async {
    final current = state.valueOrNull;
    if (current is! FeedMode || !current.page.hasMore) return;
    final repo = ref.read(itemRepositoryProvider);
    final res = await repo.listItems(
      limit: pageSize,
      after: current.page.cursor,
    );
    state = AsyncData(
      FeedMode(
        ItemsPageState(
          items: [...current.page.items, ...res.items],
          cursor: res.nextCursor,
          hasMore: res.nextCursor != null,
        ),
      ),
    );
  }

  Future<void> search(String q) async {
    final query = q.trim();
    if (query.isEmpty) {
      state = const AsyncLoading();
      state = AsyncData(await _loadFirstFeed());
      return;
    }
    state = const AsyncLoading();
    final repo = ref.read(searchRepositoryProvider);
    final results = await repo.search(q: query, k: 30);
    state = AsyncData(SearchMode(query, results));
  }

  void retry() async {
    final current = state.valueOrNull;
    if (current is SearchMode) {
      await search(current.query);
    } else {
      state = const AsyncLoading();
      state = AsyncData(await _loadFirstFeed());
    }
  }
}
