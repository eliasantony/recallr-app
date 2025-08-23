import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/item_card.dart';
import '../../core/widgets/pending_item_card.dart';
import '../../data/models/collection.dart';
import '../ingest/ingest_jobs_provider.dart';
import '../items/items_providers.dart';
import '../collections/collections_providers.dart';
import '../collections/widgets/collection_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  Future<void> _onRefresh() async {
    await ref.read(latestItemsControllerProvider.notifier).refresh();
    ref.invalidate(recentCollectionsProvider);
    await ref
        .read(recentCollectionsProvider.future)
        .catchError((_) => <CollectionModel>[]);
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final latest = ref.watch(latestItemsControllerProvider);
    final collections = ref.watch(recentCollectionsProvider);
    final pending = ref.watch(ingestJobsProvider);

    return RefreshIndicator.adaptive(
      onRefresh: _onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverAppBar(pinned: true, title: const Text('Welcome back!')),

          // Collections
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Text(
                'Your collections',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          collections.when(
            data: (list) => SliverToBoxAdapter(
              child: SizedBox(
                height: 150,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (c, i) {
                    final col = list[i];
                    return CollectionCard(
                      collection: col,
                      onTap: () => context.push('/collections/${col.id}'),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemCount: list.length,
                ),
              ),
            ),
            loading: () => const SliverToBoxAdapter(child: Loading()),
            error: (e, st) =>
                const SliverToBoxAdapter(child: SizedBox.shrink()),
          ),

          // Latest entries
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Latest entries',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),

          // Pending placeholders (flip to real cards automatically)
          if (pending.isNotEmpty)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  for (final p in pending)
                    p.resolved != null
                        ? ItemCard(item: p.resolved!)
                        : PendingItemCard(
                            status: p.status,
                            hint: Uri.tryParse(p.url)?.host,
                            error: p.error,
                          ),
                ],
              ),
            ),

          latest.when(
            data: (state) => SliverList(
              delegate: SliverChildBuilderDelegate((c, i) {
                if (i == state.items.length) {
                  if (!state.hasMore) return const SizedBox(height: 32);
                  Future.microtask(
                    () => ref
                        .read(latestItemsControllerProvider.notifier)
                        .fetchNext(),
                  );
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final item = state.items[i];
                return ItemCard(item: item);
              }, childCount: state.items.length + 1),
            ),
            loading: () => const SliverToBoxAdapter(child: Loading()),
            error: (e, st) => SliverToBoxAdapter(
              child: ErrorRetry(
                message: e.toString(),
                onRetry: () => ref.invalidate(latestItemsControllerProvider),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
