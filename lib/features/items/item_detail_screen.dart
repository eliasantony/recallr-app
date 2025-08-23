import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/recipe_section.dart';
import 'items_providers.dart';

class ItemDetailScreen extends ConsumerWidget {
  final String itemId;
  const ItemDetailScreen({super.key, required this.itemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(itemDetailProvider(itemId));
    return Scaffold(
      appBar: AppBar(title: const Text('Item')),
      body: item.when(
        data: (data) {
          final i = data.item;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (i.thumbUrl != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    i.thumbUrl!,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              const SizedBox(height: 12),
              Text(i.title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Wrap(
                spacing: 8,
                children: [
                  Chip(label: Text(i.platform)),
                  for (final t in i.topics) Chip(label: Text(t)),
                ],
              ),
              const SizedBox(height: 12),
              if (data.analysis?['summary'] != null) ...[
                Text('Summary', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(data.analysis!['summary']),
                const SizedBox(height: 12),
              ],
              if (data.recipe != null) RecipeSection(rawRecipe: data.recipe!),
            ],
          );
        },
        loading: () => const Loading(),
        error: (e, st) => ErrorRetry(
          message: e.toString(),
          onRetry: () => ref.invalidate(itemDetailProvider(itemId)),
        ),
      ),
    );
  }
}
