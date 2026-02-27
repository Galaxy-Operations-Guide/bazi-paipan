import 'package:flutter/material.dart';

class AppTheme {
  // 颜色定义
  static const Color primary = Color(0xFF1A1A2E);
  static const Color secondary = Color(0xFF16213E);
  static const Color accent = Color(0xFFE94560);
  static const Color gold = Color(0xFFD4AF37);
  static const Color light = Color(0xFFF5F5F5);
  
  // 十神配色
  static const Map<String, Color> shishenColors = {
    '比肩': Color(0xFF4A90D9),
    '劫财': Color(0xFF5BA3F5),
    '食神': Color(0xFF7ED321),
    '伤官': Color(0xFFF5A623),
    '偏财': Color(0xFFF8E71C),
    '正财': Color(0xFFB8E986),
    '七杀': Color(0xFFD0021B),
    '正官': Color(0xFF9013FE),
    '偏印': Color(0xFFBD10E0),
    '正印': Color(0xFF4A148C),
  };
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        secondary: secondary,
        surface: secondary,
        onPrimary: light,
        onSecondary: light,
        onSurface: light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: light,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: secondary,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: light,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accent,
          side: const BorderSide(color: accent),
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: secondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: light,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: light,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: light,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          color: light,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: light,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: light,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: light,
        ),
      ),
    );
  }
}
