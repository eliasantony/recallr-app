import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/job_repository.dart';
import '../../data/repositories/item_repository.dart';
import '../../data/models/item.dart';

class PendingJob {
  final String jobId;
  final String url;
  String status; // queued|running|done|error
  String? error;
  ItemSummary? resolved; // when done, we replace the placeholder with real card
  final DateTime enqueuedAt;
  Timer? _timer;
  PendingJob({
    required this.jobId,
    required this.url,
    required this.status,
    this.error,
    this.resolved,
    required this.enqueuedAt,
  });

  void stop() {
    _timer?.cancel();
  }
}

final ingestJobsProvider =
    StateNotifierProvider<IngestJobsNotifier, List<PendingJob>>(
      (ref) => IngestJobsNotifier(ref),
    );

class IngestJobsNotifier extends StateNotifier<List<PendingJob>> {
  final Ref ref;
  IngestJobsNotifier(this.ref) : super(const []);

  Future<void> queue(String url) async {
    final jobs = ref.read(jobRepositoryProvider);
    final items = ref.read(itemRepositoryProvider);

    final jobId = await jobs.ingest(url);
    final job = PendingJob(
      jobId: jobId,
      url: url,
      status: 'queued',
      enqueuedAt: DateTime.now(),
    );
    state = [job, ...state];

    // Poll every 2s until done/error; then resolve the item and update the card.
    job._timer = Timer.periodic(const Duration(seconds: 2), (_) async {
      try {
        final j = await jobs.getJob(job.jobId);
        // Update status in-place
        job.status = j.status;
        if (j.status == 'error') {
          job.error = j.error ?? 'unknown';
          _emit(); // show error on placeholder
          job.stop();
          // auto-dismiss after a while
          Future.delayed(const Duration(seconds: 10), () => remove(job.jobId));
        } else if (j.status == 'done' && j.itemId != null) {
          // fetch minimal info to render card
          final detail = await items.getItem(j.itemId!);
          job.resolved = detail.item;
          _emit();
          job.stop();
          // Optionally auto-dismiss after a bit to avoid duplication with feed
          Future.delayed(const Duration(seconds: 20), () => remove(job.jobId));
        } else {
          _emit();
        }
      } catch (_) {
        // keep polling; transient errors can happen
      }
    });
  }

  void _emit() => state = [...state];

  void remove(String jobId) {
    final j = state.firstWhere(
      (e) => e.jobId == jobId,
      orElse: () => null as dynamic,
    );
    j?.stop();
    state = state.where((e) => e.jobId != jobId).toList();
  }

  @override
  void dispose() {
    for (final j in state) {
      j.stop();
    }
    super.dispose();
  }
}
