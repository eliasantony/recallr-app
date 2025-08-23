import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/item_card.dart';
import 'collections_providers.dart';

enum CollectionSort { newest, oldest, titleAZ, titleZA, platform }

class CollectionDetailScreen extends ConsumerStatefulWidget {
  final String collectionId;
  const CollectionDetailScreen({super.key, required this.collectionId});

  @override
  ConsumerState<CollectionDetailScreen> createState() =>
      _CollectionDetailScreenState();
}

class _CollectionDetailScreenState
    extends ConsumerState<CollectionDetailScreen> {
  CollectionSort _sort = CollectionSort.newest;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(collectionDetailProvider(widget.collectionId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collection'),
        actions: [
          PopupMenuButton<CollectionSort>(
            initialValue: _sort,
            onSelected: (v) => setState(() => _sort = v),
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: CollectionSort.newest,
                child: Text('Newest first'),
              ),
              PopupMenuItem(
                value: CollectionSort.oldest,
                child: Text('Oldest first'),
              ),
              PopupMenuItem(
                value: CollectionSort.titleAZ,
                child: Text('Title A–Z'),
              ),
              PopupMenuItem(
                value: CollectionSort.titleZA,
                child: Text('Title Z–A'),
              ),
              PopupMenuItem(
                value: CollectionSort.platform,
                child: Text('Platform'),
              ),
            ],
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
          ),
        ],
      ),
      body: state.when(
        data: (data) {
          final col = data.collection;
          final items = [...data.items];

          items.sort((a, b) {
            switch (_sort) {
              case CollectionSort.newest:
                return (b.createdAt).compareTo(a.createdAt);
              case CollectionSort.oldest:
                return (a.createdAt).compareTo(b.createdAt);
              case CollectionSort.titleAZ:
                return a.title.toLowerCase().compareTo(b.title.toLowerCase());
              case CollectionSort.titleZA:
                return b.title.toLowerCase().compareTo(a.title.toLowerCase());
              case CollectionSort.platform:
                return a.platform.toLowerCase().compareTo(
                  b.platform.toLowerCase(),
                );
            }
          });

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
          onRetry: () =>
              ref.invalidate(collectionDetailProvider(widget.collectionId)),
        ),
      ),
    );
  }
}
