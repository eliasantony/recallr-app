import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/item_card.dart';
import '../items/items_providers.dart';
import '../collections/collections_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final latest = ref.watch(latestItemsControllerProvider);
    final collections = ref.watch(recentCollectionsProvider);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          title: const Text('Welcome back!'),
          actions: const [SizedBox(width: 8)],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Latest entries',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        latest.when(
          data: (state) => SliverList(
            delegate: SliverChildBuilderDelegate(
              (c, i) {
                if (i == state.items.length) {
                  if (!state.hasMore) {
                    return const SizedBox(height: 32);
                  }
                  // trigger next page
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
              },
              childCount: state.items.length + 1,
            ),
          ),
          loading: () => const SliverToBoxAdapter(child: Loading()),
          error: (e, st) {
            print('An error occurred: $e');
            return SliverToBoxAdapter(
              child: ErrorRetry(
          message: e.toString(),
          onRetry: () => ref.invalidate(latestItemsControllerProvider),
              ),
            );
          },
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Row(
              children: [
                Text(
                  'Recent collections',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => DefaultTabController.of(context),
                  child: const Text('See all'),
                ),
              ],
            ),
          ),
        ),
        collections.when(
          data: (list) => SliverToBoxAdapter(
            child: SizedBox(
              height: 110,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemBuilder: (c, i) {
                  final col = list.take(12).toList()[i];
                  return ActionChip(
                    label: Text(col.name),
                    onPressed: () => Navigator.of(
                      context,
                    ).pushNamed('/collections/${col.id}'),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemCount: list.length > 12 ? 12 : list.length,
              ),
            ),
          ),
          loading: () => const SliverToBoxAdapter(child: Loading()),
          error: (e, st) => SliverToBoxAdapter(child: SizedBox.shrink()),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
