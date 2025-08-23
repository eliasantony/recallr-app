import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/collection.dart';
import '../../data/models/item.dart';
import '../../data/repositories/collection_repository.dart';

class _PageState<T> {
  final List<T> items;
  final int page;
  final bool hasMore;
  const _PageState({
    required this.items,
    required this.page,
    required this.hasMore,
  });
}

final collectionsPagerProvider =
    AsyncNotifierProvider<_CollectionsPager, _PageState<CollectionModel>>(
      () => _CollectionsPager(),
    );

class _CollectionsPager extends AsyncNotifier<_PageState<CollectionModel>> {
  static const pageSize = 20;

  @override
  Future<_PageState<CollectionModel>> build() async {
    final repo = ref.read(collectionRepositoryProvider);
    final res = await repo.list(page: 1, pageSize: pageSize);
    final hasMore = res.items.length == pageSize;
    return _PageState(items: res.items, page: 1, hasMore: hasMore);
  }

  Future<void> fetchNext() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore) return;
    final nextPage = current.page + 1;
    final repo = ref.read(collectionRepositoryProvider);
    final res = await repo.list(page: nextPage, pageSize: pageSize);
    state = AsyncData(
      _PageState(
        items: [...current.items, ...res.items],
        page: nextPage,
        hasMore: res.items.length == pageSize,
      ),
    );
  }

  Future<void> create(String name) async {
    final repo = ref.read(collectionRepositoryProvider);
    await repo.create(name: name);
    state = const AsyncLoading();
    state = await AsyncValue.guard(build);
  }
}

class CollectionDetailData {
  final CollectionModel collection;
  final List<ItemSummary> items;
  CollectionDetailData(this.collection, this.items);
}

final collectionDetailProvider =
    FutureProvider.family<CollectionDetailData, String>((ref, id) async {
      final repo = ref.read(collectionRepositoryProvider);
      final col = await repo.get(id);
      final items = await repo.listItems(id, page: 1, pageSize: 100);
      return CollectionDetailData(col, items.items);
    });

final recentCollectionsProvider = FutureProvider<List<CollectionModel>>((
  ref,
) async {
  final repo = ref.read(collectionRepositoryProvider);
  final res = await repo.list(page: 1, pageSize: 12);
  return res.items;
});
