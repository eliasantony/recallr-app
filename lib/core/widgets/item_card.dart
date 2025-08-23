import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/item.dart';
import '../../data/models/search.dart';
import 'tag_scroller.dart';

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail with small category badge
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: item.thumbUrl != null
                      ? ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.network(
                            item.thumbUrl!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Container(
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            color: Color(0x11000000),
                          ),
                          child: const Center(
                            child: Icon(Icons.image_outlined, size: 40),
                          ),
                        ),
                ),
                if (item.isRecipe)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.65),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.restaurant, size: 14, color: Colors.white),
                          SizedBox(width: 6),
                          Text(
                            'Recipe',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
              child: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            if ((item.summary ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
                child: Text(
                  item.summary!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            // Horizontal tags (topics)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TagScroller(
                tags: item.topics,
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
