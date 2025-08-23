import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/ingest/ingest_jobs_provider.dart';
import '../../utils/share_url_filter.dart';

class IngestDialog extends ConsumerStatefulWidget {
  const IngestDialog({super.key});

  @override
  ConsumerState<IngestDialog> createState() => _IngestDialogState();
}

class _IngestDialogState extends ConsumerState<IngestDialog> {
  final ctrl = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final url = ctrl.text.trim();
    if (!isSupportedShortVideoUrl(url)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Only Instagram Reels, TikTok videos, and YouTube Shorts are supported.',
          ),
        ),
      );
      return;
    }
    setState(() => _submitting = true);
    await ref.read(ingestJobsProvider.notifier).queue(url);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ingest queued')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      insetPadding: EdgeInsets.zero, // nearly full width on phones
      contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Add content', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Paste link from TikTok / Instagram / YouTube',
                hintText: 'https://…',
              ),
              onSubmitted: (_) => _submit(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: _submitting ? null : _submit,
          icon: const Icon(Icons.cloud_upload_outlined),
          label: const Text('Ingest'),
        ),
      ],
    );
  }
}
