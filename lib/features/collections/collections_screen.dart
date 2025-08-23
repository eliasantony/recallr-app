import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/loading_error.dart';
import 'collections_providers.dart';
import 'widgets/create_collection_dialog.dart';
import 'widgets/collection_card.dart';

class CollectionsScreen extends ConsumerWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(collectionsPagerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collections'),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await showDialog<CreateCollectionResult>(
                context: context,
                builder: (_) => const CreateCollectionDialog(),
              );
              if (result != null) {
                await ref
                    .read(collectionsPagerProvider.notifier)
                    .create(
                      name: result.name,
                      description: result.description,
                      colorHex: result.colorHex,
                      icon: result.icon,
                    );
              }
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: list.when(
        data: (state) {
          if (state.items.isEmpty) {
            return const Center(child: Text('No collections yet'));
          }

          final width = MediaQuery.of(context).size.width;
          final crossAxisCount = width < 600 ? 2 : (width < 900 ? 3 : 4);

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemCount: state.items.length,
            itemBuilder: (c, i) {
              final col = state.items[i];
              return CollectionCard(
                collection: col,
                onTap: () => context.push('/collections/${col.id}'),
              );
            },
          );
        },
        loading: () => const Loading(),
        error: (e, st) => ErrorRetry(
          message: e.toString(),
          onRetry: () => ref.invalidate(collectionsPagerProvider),
        ),
      ),
    );
  }
}
