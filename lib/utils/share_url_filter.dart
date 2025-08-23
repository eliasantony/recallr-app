bool isSupportedShortVideoUrl(String? raw) {
  if (raw == null) return false;
  final uri = Uri.tryParse(raw);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https')))
    return false;

  final host = uri.host.toLowerCase();
  final path = uri.path.toLowerCase();

  final isTikTok = host.endsWith(
    'tiktok.com',
  ); // vm.tiktok.com, vt.tiktok.com etc.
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

String platformLabelFromUrl(String raw) {
  final uri = Uri.tryParse(raw);
  if (uri == null) return 'Link';
  final host = uri.host.toLowerCase();
  if (host.contains('tiktok')) return 'TikTok';
  if (host.contains('instagram')) return 'Instagram Reel';
  if (host.contains('youtube')) return 'YouTube Shorts';
  return 'Link';
}
