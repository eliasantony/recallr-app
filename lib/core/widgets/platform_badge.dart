import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

IconData platformIcon(String platform) {
  switch (platform.toLowerCase()) {
    case 'youtube':
      return FontAwesomeIcons.youtube;
    case 'tiktok':
      return FontAwesomeIcons.tiktok;
    case 'instagram':
      return FontAwesomeIcons.instagram;
    case 'x':
    case 'twitter':
      return FontAwesomeIcons.xTwitter;
    default:
      return FontAwesomeIcons.link;
  }
}

Color platformColor(BuildContext context, String platform) {
  switch (platform.toLowerCase()) {
    case 'youtube':
      return Colors.redAccent;
    case 'tiktok':
      return Colors.pinkAccent;
    case 'instagram':
      return Colors.deepPurpleAccent;
    default:
      return Theme.of(context).colorScheme.secondary;
  }
}
