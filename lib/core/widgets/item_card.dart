import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/item.dart';
import '../../data/models/search.dart';
import '../theme/app_theme.dart';

class ItemCard extends StatelessWidget {
  final ItemSummary item;
  const ItemCard({super.key, required this.item});

  factory ItemCard.fromSearch({required SearchResult result}) {
    return ItemCard(
      item: ItemSummary(
        id: result.id,
        title: result.title,
        platform: result.platform,
        url: result.url,
        topics: result.topics,
        isRecipe: result.isRecipe,
        authorName: result.authorName,
        publishedAt: result.publishedAt,
        createdAt: result.createdAt,
        thumbUrl: null,
        summary: result.snippet,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: InkWell(
        onTap: () => context.push('/items/${item.id}'),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: item.isRecipe
                      ? AppTheme.recipeAccent
                      : Theme.of(
                          context,
                        ).colorScheme.secondary.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.isRecipe ? Icons.restaurant : Icons.play_circle_outline,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: -8,
                      children: [
                        Chip(label: Text(item.platform)),
                        for (final t in item.topics.take(3))
                          Chip(label: Text(t)),
                      ],
                    ),
                    if ((item.summary ?? '').isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        item.summary!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
