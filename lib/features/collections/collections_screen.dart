import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import 'collections_providers.dart';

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
              final name = await showDialog<String>(
                context: context,
                builder: (c) {
                  final ctrl = TextEditingController();
                  return AlertDialog(
                    title: const Text('Create Collection'),
                    content: TextField(
                      controller: ctrl,
                      decoration: const InputDecoration(hintText: 'Name'),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(c),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(c, ctrl.text),
                        child: const Text('Create'),
                      ),
                    ],
                  );
                },
              );
              if (name != null && name.trim().isNotEmpty) {
                await ref.read(collectionsPagerProvider.notifier).create(name);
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
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.pixels >= n.metrics.maxScrollExtent - 200) {
                ref.read(collectionsPagerProvider.notifier).fetchNext();
              }
              return false;
            },
            child: ListView.separated(
              itemCount: state.items.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (c, i) {
                if (i >= state.items.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final col = state.items[i];
                return ListTile(
                  title: Text(col.name),
                  subtitle: Text(col.description ?? ''),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      Navigator.of(context).pushNamed('/collections/${col.id}'),
                );
              },
            ),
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
