import 'dart:core';

bool isSupportedShortVideoUrl(String? raw) {
  if (raw == null) return false;
  final uri = Uri.tryParse(raw);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https')))
    return false;

  final host = uri.host.toLowerCase();
  final path = uri.path.toLowerCase();

  final isTikTok = host.endsWith(
    'tiktok.com',
  ); // includes vm.tiktok.com and vt.tiktok.com
  final isInstagramReel =
      (host == 'instagram.com' ||
          host.endsWith('.instagram.com') ||
          host == 'instagr.am') &&
      (path.startsWith('/reel/') || path.startsWith('/reels/'));
  final isYouTubeShorts =
      (host == 'youtube.com' ||
          host == 'www.youtube.com' ||
          host == 'm.youtube.com') &&
      path.startsWith('/shorts/');

  return isTikTok || isInstagramReel || isYouTubeShorts;
}
