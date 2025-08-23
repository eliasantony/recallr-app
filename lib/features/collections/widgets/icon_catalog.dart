import 'package:flutter/material.dart';

// Keep a small, safe subset. Store by string name; map to IconData at render-time.
const iconNames = [
  'folder',
  'bookmark',
  'favorite',
  'restaurant',
  'local_cafe',
  'fitness_center',
  'music_note',
  'movie',
  'school',
  'work',
  'travel',
  'shopping_bag',
  'pets',
  'emoji_food_beverage',
  'camera',
];

IconData? iconFromName(String? name) {
  switch (name) {
    case 'folder':
      return Icons.folder_outlined;
    case 'bookmark':
      return Icons.bookmark_border;
    case 'favorite':
      return Icons.favorite_border;
    case 'restaurant':
      return Icons.restaurant;
    case 'local_cafe':
      return Icons.local_cafe;
    case 'fitness_center':
      return Icons.fitness_center;
    case 'music_note':
      return Icons.music_note;
    case 'movie':
      return Icons.movie_outlined;
    case 'school':
      return Icons.school_outlined;
    case 'work':
      return Icons.work_outline;
    case 'travel':
      return Icons.flight_takeoff_outlined;
    case 'shopping_bag':
      return Icons.shopping_bag_outlined;
    case 'pets':
      return Icons.pets;
    case 'emoji_food_beverage':
      return Icons.emoji_food_beverage;
    case 'camera':
      return Icons.photo_camera_outlined;
    default:
      return null;
  }
}
