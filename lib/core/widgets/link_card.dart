import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data/models/item.dart';
import 'platform_badge.dart';

class LinkCard extends StatelessWidget {
  final ItemSummary item;
  const LinkCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final url = Uri.tryParse(item.url);
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: platformColor(context, item.platform).withAlpha(50),
          child: Icon(
            platformIcon(item.platform),
            color: platformColor(context, item.platform),
            size: 16,
          ),
        ),
        title: Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(
            [
            item.authorName,
            item.platform.isNotEmpty ? item.platform[0].toUpperCase() + item.platform.substring(1) : item.platform,
          ].where((e) => (e ?? '').isNotEmpty).join(' • '),
        ),
        trailing: IconButton(
          tooltip: 'Open link',
          icon: const Icon(Icons.open_in_new),
          onPressed: url == null
              ? null
              : () => launchUrl(url, mode: LaunchMode.externalApplication),
        ),
        onTap: url == null
            ? null
            : () => launchUrl(url, mode: LaunchMode.externalApplication),
      ),
    );
  }
}
