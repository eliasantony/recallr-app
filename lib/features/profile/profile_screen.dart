import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder for future settings (account, theme toggle, about)
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Your profile'),
            subtitle: Text('Private by default'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About recallr'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'recallr',
                // You can wire this to a dynamic version later
                applicationVersion: '1.0.0',
                children: [
                  const SizedBox(height: 8),
                  Text(
                    'What is recallr',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Recallr helps you save and organize links, videos and recipes you want to revisit. Use the Share Extension on your phone to send items into Recallr, then browse them with summaries, tags, and collections.',
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'How to use',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Share to “Recallr” from any app to ingest a link\n'
                    '• See new items on Home; tap a card to view details\n'
                    '• Open the original link via the link card or Links section\n'
                    '• Organize items by adding them to Collections\n'
                    '• Explore with tags and search across your saved items\n'
                    '• Use the Share Extension on iOS to quickly add content',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
