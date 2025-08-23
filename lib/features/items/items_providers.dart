import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/item.dart';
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

final latestItemsControllerProvider =
    AsyncNotifierProvider<LatestItemsController, ItemsPageState>(
      () => LatestItemsController(),
    );

class LatestItemsController extends AsyncNotifier<ItemsPageState> {
  static const pageSize = 30;

  @override
  Future<ItemsPageState> build() async {
    final repo = ref.read(itemRepositoryProvider);
    final res = await repo.listItems(limit: pageSize);
    return ItemsPageState(
      items: res.items,
      cursor: res.nextCursor,
      hasMore: res.nextCursor != null,
    );
  }

  Future<void> fetchNext() async {
    final cur = state.valueOrNull;
    if (cur == null || !cur.hasMore) return;
    final repo = ref.read(itemRepositoryProvider);
    final res = await repo.listItems(limit: pageSize, after: cur.cursor);
    state = AsyncData(
      ItemsPageState(
        items: [...cur.items, ...res.items],
        cursor: res.nextCursor,
        hasMore: res.nextCursor != null,
      ),
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await build());
  }
}

final itemDetailProvider = FutureProvider.family<ItemDetail, String>((
  ref,
  id,
) async {
  final repo = ref.read(itemRepositoryProvider);
  return repo.getItem(id);
});
