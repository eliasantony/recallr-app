import 'package:flutter/material.dart';

class PendingItemCard extends StatelessWidget {
  final String? hint; // optional text like platform or URL host
  final String status; // queued|running|error
  final String? error;
  const PendingItemCard({
    super.key,
    this.hint,
    required this.status,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    final isError = status == 'error';
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fake thumbnail area
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                decoration: BoxDecoration(
                  color: isError
                      ? Colors.red.withOpacity(0.08)
                      : Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: isError
                      ? const Icon(Icons.error_outline)
                      : const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Fake title line
            Container(height: 14, width: 220, color: Colors.black12),
            const SizedBox(height: 6),
            Container(height: 12, width: 160, color: Colors.black12),
            const SizedBox(height: 8),
            Row(
              children: [
                Chip(
                  label: Text(
                    isError
                        ? 'Error'
                        : (status == 'running' ? 'Processing' : 'Queued'),
                  ),
                ),
                if (hint != null) ...[
                  const SizedBox(width: 8),
                  Chip(label: Text(hint!)),
                ],
              ],
            ),
            if (isError && (error ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
