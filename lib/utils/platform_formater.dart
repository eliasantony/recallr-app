String formatPlatform(String platform) {
  if (platform.isEmpty) {
    return platform;
  }
  switch (platform) {
    case 'youtube':
      return 'YouTube';
    case 'instagram':
      return 'Instagram';
    case 'tiktok':
      return 'TikTok';
    default:
      return platform[0].toUpperCase() + platform.substring(1).toLowerCase();
  }
}
