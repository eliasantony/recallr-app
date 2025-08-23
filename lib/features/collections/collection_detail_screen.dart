import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/item_card.dart';
import 'collections_providers.dart';

class CollectionDetailScreen extends ConsumerWidget {
  final String collectionId;
  const CollectionDetailScreen({super.key, required this.collectionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(collectionDetailProvider(collectionId));

    return Scaffold(
      appBar: AppBar(title: const Text('Collection')),
      body: state.when(
        data: (data) {
          final col = data.collection;
          final items = data.items;
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: ListTile(
                  title: Text(
                    col.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  subtitle: Text(col.description ?? ''),
                ),
              ),
              SliverList.builder(
                itemCount: items.length,
                itemBuilder: (c, i) => ItemCard(item: items[i]),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          );
        },
        loading: () => const Loading(),
        error: (e, st) => ErrorRetry(
          message: e.toString(),
          onRetry: () => ref.invalidate(collectionDetailProvider(collectionId)),
        ),
      ),
    );
  }
}
