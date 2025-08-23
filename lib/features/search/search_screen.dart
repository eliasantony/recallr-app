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
    final results = ref.watch(searchControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: ctrl,
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(
            hintText: 'Search (e.g. “chocolate cake”)',
          ),
          onSubmitted: (q) =>
              ref.read(searchControllerProvider.notifier).search(q),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                ref.read(searchControllerProvider.notifier).search(ctrl.text),
          ),
        ],
      ),
      body: results.when(
        data: (list) {
          if (list.isEmpty) {
            return const Center(child: Text('No results yet. Try a query!'));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (c, i) => ItemCard.fromSearch(result: list[i]),
          );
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
