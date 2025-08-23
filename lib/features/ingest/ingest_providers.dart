import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/job_repository.dart';

class IngestState {
  final String? jobId;
  final String? message;
  const IngestState({this.jobId, this.message});
}

final ingestControllerProvider =
    AsyncNotifierProvider<IngestController, IngestState>(
      () => IngestController(),
    );

class IngestController extends AsyncNotifier<IngestState> {
  @override
  Future<IngestState> build() async => const IngestState();

  Future<String?> ingest(String url) async {
    state = const AsyncLoading();
    final repo = ref.read(jobRepositoryProvider);
    final jobId = await repo.ingest(url);
    state = AsyncData(IngestState(jobId: jobId, message: 'Queued…'));
    return jobId;
  }

  Future<_JobResult> poll(String jobId) async {
    final repo = ref.read(jobRepositoryProvider);
    final job = await repo.getJob(jobId);
    if (job.status == 'error') {
      state = AsyncData(
        IngestState(jobId: jobId, message: 'Error: ${job.error ?? 'unknown'}'),
      );
      return _JobResult(null);
    } else if (job.status == 'done' && job.itemId != null) {
      state = AsyncData(IngestState(jobId: jobId, message: 'Done! Opening…'));
      return _JobResult(job.itemId);
    } else {
      state = AsyncData(
        IngestState(jobId: jobId, message: 'Status: ${job.status}'),
      );
      return _JobResult(null);
    }
  }
}

class _JobResult {
  final String? itemId;
  _JobResult(this.itemId);
}
