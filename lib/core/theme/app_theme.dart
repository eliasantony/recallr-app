import 'package:flutter/material.dart';

class AppTheme {
  static const mint = Color(0xFFB8E3D0); // pastel accent
  static const softBlue = Color(0xFFD5E7F7);
  static const recipeAccent = Color(0xFFFFD7B0); // warm orange accent

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: Colors.black,
        secondary: mint,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFF8F9FB),
      appBarTheme: const AppBarTheme(centerTitle: false),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
      chipTheme: base.chipTheme.copyWith(
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      ),
    );
  }

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        secondary: softBlue,
        surface: const Color(0xFF121417),
      ),
      chipTheme: base.chipTheme.copyWith(side: BorderSide.none),
    );
  }
}
