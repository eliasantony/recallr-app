import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import '../ingest/ingest_jobs_provider.dart';

final shareHandlerServiceProvider = Provider<ShareHandlerService>((ref) {
  final svc = ShareHandlerService(ref)..init();
  return svc;
});

class ShareHandlerService {
  final Ref ref;
  StreamSubscription<List<SharedMediaFile>>? _sub;
  ShareHandlerService(this.ref);

  void init() {
    // Foreground: stream of lists of SharedMediaFile
    _sub = ReceiveSharingIntent.instance.getMediaStream().listen((files) {
      for (final f in files) {
        final url = _firstUrlFromSharedFile(f);
        if (_isSupportedShortVideoUrl(url)) {
          ref.read(ingestJobsProvider.notifier).queue(url!);
        }
      }
    }, onError: (_) {});

    // Cold start: once
    ReceiveSharingIntent.instance.getInitialMedia().then((files) async {
      var queued = false;
      for (final f in files) {
        final url = _firstUrlFromSharedFile(f);
        if (_isSupportedShortVideoUrl(url)) {
          await ref.read(ingestJobsProvider.notifier).queue(url!);
          queued = true;
        }
      }
      // Avoid duplicate delivery on next resume
      if (queued) {
        await ReceiveSharingIntent.instance.reset();
      }
    });
  }

  String? _firstUrlFromSharedFile(SharedMediaFile f) {
    // For this plugin, .path carries file path OR the shared URL/text.
    final candidate = f.path;
    if (candidate.isEmpty) return null;
    // If it's pure URL, great; if it's text, extract first URL.
    final m = RegExp(r'(https?:\/\/[^\s]+)').firstMatch(candidate);
    return m?.group(0) ??
        (Uri.tryParse(candidate)?.hasAbsolutePath == true ? candidate : null);
  }

  // Only accept Instagram Reels, TikTok videos, YouTube Shorts
  bool _isSupportedShortVideoUrl(String? raw) {
    if (raw == null) return false;
    final uri = Uri.tryParse(raw);
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https')))
      return false;

    final host = uri.host.toLowerCase();
    final path = uri.path.toLowerCase();

    // TikTok (includes vm.tiktok.com short links)
    final isTikTok = host.endsWith('tiktok.com');

    // Instagram Reels
    // Typical: instagram.com/reel/<id>/ or instagram.com/reels/<id>/
    final isInstagramReel =
        (host == 'instagram.com' ||
            host.endsWith('.instagram.com') ||
            host == 'instagr.am') &&
        (path.startsWith('/reel/') || path.startsWith('/reels/'));

    // YouTube Shorts (strict: /shorts/<id>)
    final isYouTubeShorts =
        (host == 'youtube.com' ||
            host == 'www.youtube.com' ||
            host == 'm.youtube.com') &&
        path.startsWith('/shorts/');

    return isTikTok || isInstagramReel || isYouTubeShorts;
  }

  void dispose() => _sub?.cancel();
}
