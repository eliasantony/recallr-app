import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/item_card.dart';
import 'search_providers.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: ctrl,
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(hintText: 'Search…'),
          onSubmitted: (q) =>
              ref.read(searchControllerProvider.notifier).search(q),
          onChanged: (q) =>
              ref.read(searchControllerProvider.notifier).search(q),
        ),
      ),
      body: state.when(
        data: (mode) {
          if (mode is FeedMode) {
            final page = mode.page;
            return NotificationListener<ScrollNotification>(
              onNotification: (n) {
                if (n.metrics.pixels > n.metrics.maxScrollExtent - 200) {
                  ref.read(searchControllerProvider.notifier).fetchNextFeed();
                }
                return false;
              },
              child: ListView.builder(
                itemCount: page.items.length + (page.hasMore ? 1 : 0),
                itemBuilder: (c, i) {
                  if (i >= page.items.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return ItemCard(item: page.items[i]);
                },
              ),
            );
          } else if (mode is SearchMode) {
            if (mode.results.isEmpty) {
              return const Center(child: Text('No results.'));
            }
            return ListView.builder(
              itemCount: mode.results.length,
              itemBuilder: (c, i) =>
                  ItemCard.fromSearch(result: mode.results[i]),
            );
          }
          return const SizedBox.shrink();
        },
        loading: () => const Loading(),
        error: (e, st) => ErrorRetry(
          message: e.toString(),
          onRetry: () => ref.read(searchControllerProvider.notifier).retry(),
        ),
      ),
    );
  }
}
