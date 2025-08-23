import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import '../../core/navigation.dart';
import '../ingest/ingest_jobs_provider.dart';
import '../../utils/share_url_filter.dart';

final shareHandlerServiceProvider = Provider<ShareHandlerService>((ref) {
  final svc = ShareHandlerService(ref)..init();
  return svc;
});

class ShareHandlerService {
  final Ref ref;
  StreamSubscription<List<SharedMediaFile>>? _sub;
  ShareHandlerService(this.ref);

  void init() {
    // Foreground
    _sub = ReceiveSharingIntent.instance.getMediaStream().listen((files) async {
      for (final f in files) {
        final url = _firstUrlFromSharedFile(f);
        await _maybeConfirmAndQueue(url);
      }
    }, onError: (_) {});

    // Cold start (once)
    ReceiveSharingIntent.instance.getInitialMedia().then((files) async {
      var didQueue = false;
      for (final f in files) {
        final url = _firstUrlFromSharedFile(f);
        final queued = await _maybeConfirmAndQueue(url);
        didQueue = didQueue || queued;
      }
      if (didQueue) {
        await ReceiveSharingIntent.instance.reset();
      }
    });
  }

  String? _firstUrlFromSharedFile(SharedMediaFile f) {
    final candidate = f.path;
    if (candidate.isEmpty) return null;
    final m = RegExp(r'(https?:\/\/[^\s]+)').firstMatch(candidate);
    return m?.group(0) ??
        (Uri.tryParse(candidate)?.hasAbsolutePath == true ? candidate : null);
  }

  Future<bool> _maybeConfirmAndQueue(String? url) async {
    if (!isSupportedShortVideoUrl(url)) {
      // Optional: toast that this link is unsupported
      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null && url != null) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          const SnackBar(
            content: Text(
              'Only Instagram Reels, TikTok, and YouTube Shorts are supported.',
            ),
          ),
        );
      }
      return false;
    }

    final ctx = rootNavigatorKey.currentContext;
    if (ctx == null || url == null) return false;

    final platform = platformLabelFromUrl(url);
    final confirmed = await showDialog<bool>(
      context: ctx,
      builder: (_) => AlertDialog(
        title: Text('Import $platform?'),
        content: Text(url),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Import'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(ingestJobsProvider.notifier).queue(url);
      ScaffoldMessenger.of(
        ctx,
      ).showSnackBar(const SnackBar(content: Text('Ingest queued')));
      return true;
    }
    return false;
  }

  void dispose() => _sub?.cancel();
}
