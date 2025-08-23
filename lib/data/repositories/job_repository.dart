import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/network/dio_provider.dart';
import '../models/job.dart';

final jobRepositoryProvider = Provider<JobRepository>((ref) {
  return JobRepository(ref.watch(dioProvider));
});

class JobRepository {
  final Dio _dio;
  JobRepository(this._dio);

  Future<String> ingest(
    String url, {
    bool allowInference = true,
    bool refresh = false,
  }) async {
    final res = await _dio.post(
      '/ingest',
      data: {'url': url, 'allow_inference': allowInference, 'refresh': refresh},
    );
    return res.data['job_id'] as String;
  }

  Future<IngestJob> getJob(String id) async {
    final res = await _dio.get('/jobs/$id');
    return IngestJob.fromJson(res.data as Map<String, dynamic>);
  }
}
