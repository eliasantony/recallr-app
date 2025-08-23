import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/widgets/loading_error.dart';
import 'ingest_providers.dart';
import 'package:go_router/go_router.dart';

class AddContentScreen extends ConsumerStatefulWidget {
  const AddContentScreen({super.key});
  @override
  ConsumerState<AddContentScreen> createState() => _AddContentScreenState();
}

class _AddContentScreenState extends ConsumerState<AddContentScreen> {
  final ctrl = TextEditingController();
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    ctrl.dispose();
    super.dispose();
  }

  void _startPolling(String jobId) {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 2), (_) async {
      final done = await ref
          .read(ingestControllerProvider.notifier)
          .poll(jobId);
      if (done.itemId != null) {
        _timer?.cancel();
        if (mounted) context.go('/items/${done.itemId}');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ingestControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Content')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: ctrl,
              decoration: const InputDecoration(
                labelText: 'Paste link from TikTok / Instagram / YouTube',
                hintText: 'https://...',
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.cloud_upload_outlined),
                    label: const Text('Ingest'),
                    onPressed: state.maybeWhen(
                      loading: () => null,
                      orElse: () => () async {
                        final url = ctrl.text.trim();
                        if (url.isEmpty) return;
                        final jobId = await ref
                            .read(ingestControllerProvider.notifier)
                            .ingest(url);
                        if (jobId != null) _startPolling(jobId);
                      },
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            state.when(
              data: (s) => s.message == null
                  ? const SizedBox.shrink()
                  : Text(s.message!),
              loading: () => const Loading(),
              error: (e, st) =>
                  ErrorRetry(message: e.toString(), onRetry: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
