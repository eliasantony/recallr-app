import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/widgets/loading_error.dart';
import '../../core/widgets/recipe_section.dart';
import '../../core/widgets/link_card.dart';
import '../../core/widgets/tag_scroller.dart';
import '../../utils/date_format.dart';
import '../../utils/platform_formater.dart';
import '../collections/collections_providers.dart';
import '../collections/widgets/create_collection_dialog.dart';
import '../items/items_providers.dart';

class ItemDetailScreen extends ConsumerWidget {
  final String itemId;
  const ItemDetailScreen({super.key, required this.itemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item = ref.watch(itemDetailProvider(itemId));
    return item.when(
      data: (data) {
        final i = data.item;
        debugPrint('Item Detail Screen: ${i.url}');

        return Scaffold(
          appBar: AppBar(
            title: const Text('Item'),
            actions: [
              IconButton(
                tooltip: 'Add to collection',
                icon: const Icon(Icons.folder_special_outlined),
                onPressed: () => _showAddToCollectionSheet(context, ref, i.id),
              ),
            ],
          ),
          body: ListView(
            children: [
              if (i.thumbUrl != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      i.thumbUrl!,
                      fit: BoxFit.cover,
                      height: 200,
                      alignment: Alignment.center,
                    ),
                  ),
                ),
              // Link card (open external)
              LinkCard(item: i),

              // Metadata section (more than just summary)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      i.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    if (i.authorName != null && i.authorName!.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          '${formatPlatform(i.platform)} by @${i.authorName}',
                        ),
                      ),
                    ] else ...[
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(formatPlatform(i.platform)),
                      ),
                    ],

                    if (i.publishedAt != null) ...[
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Published: ${DateFmt.short(i.publishedAt!.toLocal())}',
                        ),
                      ),
                    ],
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Added: ${DateFmt.short(i.createdAt.toLocal())}',
                      ),
                    ),
                    SizedBox(height: 8),

                    // Topics as horizontal scroller
                    if (i.topics.isNotEmpty) ...[
                      Text(
                        'Tags',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      TagScroller(tags: i.topics),
                    ],
                    const SizedBox(height: 12),
                    if ((data.analysis?['summary'] ?? '')
                        .toString()
                        .isNotEmpty) ...[
                      Text(
                        'Summary',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Text(data.analysis!['summary']),
                    ],
                    const SizedBox(height: 12),
                    if (data.analysis != null &&
                        data.analysis!['links'] != null) ...[
                      Text(
                        'Links',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8.0,
                        children: (data.analysis!['links'] as List<dynamic>)
                            .map(
                              (link) => ActionChip(
                                label: Text(
                                  link.toString(),
                                  style: const TextStyle(color: Colors.blue),
                                ),
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.surfaceBright,
                                onPressed: () async {
                                  final raw = link.toString().trim();
                                  final uri = _toLaunchableUri(raw);
                                  if (uri != null) {
                                    final ok = await launchUrl(
                                      uri,
                                      mode: LaunchMode.externalApplication,
                                    );
                                    if (!ok && context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text('Could not open $raw'),
                                        ),
                                      );
                                    }
                                  } else if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Invalid link: $raw'),
                                      ),
                                    );
                                  }
                                },
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),

              // Recipe (if any)
              if (data.recipe != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: RecipeSection(rawRecipe: data.recipe!),
                ),

              const SizedBox(height: 24),
            ],
          ),
        );
      },
      loading: () => const Scaffold(body: Loading()),
      error: (e, st) => Scaffold(
        body: ErrorRetry(
          message: e.toString(),
          onRetry: () => ref.invalidate(itemDetailProvider(itemId)),
        ),
      ),
    );
  }

  Future<void> _showAddToCollectionSheet(
    BuildContext context,
    WidgetRef ref,
    String itemId,
  ) async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (c) {
        final nameCtrl = TextEditingController();
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(c).viewInsets.bottom + 16,
              left: 16,
              right: 16,
              top: 8,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Add to collection',
                  style: Theme.of(c).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                Consumer(
                  builder: (context, ref, _) {
                    final list = ref.watch(allCollectionsProvider);
                    return list.when(
                      data: (cols) {
                        if (cols.isEmpty)
                          return const Text('No collections yet.');
                        return Flexible(
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: cols.length,
                            itemBuilder: (ctx, i) {
                              final col = cols[i];
                              return Card(
                                color: Theme.of(
                                  context,
                                ).colorScheme.surfaceBright,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                child: ListTile(
                                  title: Text(col.name),
                                  subtitle:
                                      col.description != null &&
                                          col.description!.isNotEmpty
                                      ? Text(
                                          col.description ?? '',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        )
                                      : null,
                                  trailing: const Icon(Icons.add),
                                  onTap: () async {
                                    await ref
                                        .read(collectionsActionProvider)
                                        .addItem(col.id, itemId);
                                    if (context.mounted) Navigator.pop(c);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Added to "${col.name}"'),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        );
                      },
                      loading: () => const Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(),
                      ),
                      error: (e, st) => Text('Error: $e'),
                    );
                  },
                ),
                const Divider(height: 24),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Quick create (name only)',
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.tonal(
                        onPressed: () async {
                          // Full dialog (name, desc, color, icon)
                          final res = await showDialog<CreateCollectionResult>(
                            context: context,
                            builder: (_) => const CreateCollectionDialog(),
                          );
                          if (res != null) {
                            final actions = ref.read(collectionsActionProvider);
                            final id = await actions.create(
                              res.name,
                              description: res.description,
                              colorHex: res.colorHex,
                              icon: res.icon,
                            );
                            await actions.addItem(id, itemId);
                            if (context.mounted) Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Added to "${res.name}"')),
                            );
                          }
                        },
                        child: const Center(
                          child: Text(
                            'Create with options',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () async {
                          final name = nameCtrl.text.trim();
                          if (name.isEmpty) return;
                          final actions = ref.read(collectionsActionProvider);
                          final id = await actions.create(name);
                          await actions.addItem(id, itemId);
                          if (context.mounted) Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Added to "$name"')),
                          );
                        },
                        child: const Text('Quick create & add'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Convert plain text like "example.com" into a launchable Uri by adding
// a default https:// scheme when missing and trimming common surrounding punctuation.
Uri? _toLaunchableUri(String raw) {
  try {
    String cleaned = raw.trim();
    cleaned = _stripSurrounding(cleaned);

    // Parse initially
    Uri? uri = Uri.tryParse(cleaned);
    if (uri == null || !uri.hasScheme) {
      uri = Uri.tryParse('https://$cleaned');
    }
    if (uri == null) return null;
    if (!(uri.scheme == 'http' || uri.scheme == 'https')) return null;
    return uri;
  } catch (_) {
    return null;
  }
}

String _stripSurrounding(String s) {
  String res = s;
  const leading = '<([{"\'';
  const trailing = ')]}>"\'.,;: ';
  while (res.isNotEmpty && leading.contains(res[0])) {
    res = res.substring(1);
  }
  while (res.isNotEmpty && trailing.contains(res[res.length - 1])) {
    res = res.substring(0, res.length - 1);
  }
  return res;
}
