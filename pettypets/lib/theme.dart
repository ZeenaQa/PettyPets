import 'package:flutter/material.dart';

class AppTheme {
  static const Color navy = Color(0xFF001B66);
  static const Color surface = Colors.white;

  static ThemeData get themeData {
    final base = ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: surface,
      primaryColor: navy,
      colorScheme: base.colorScheme.copyWith(
        primary: navy,
        secondary: navy,
        surface: surface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: navy,
          side: BorderSide(color: navy),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    inputDecorationTheme: InputDecorationTheme(
  filled: false, 
  contentPadding: const EdgeInsets.symmetric(
    vertical: 14,
    horizontal: 16,
  ),
  enabledBorder: OutlineInputBorder(
    borderSide: const BorderSide(
      color: Color(0xFFE1E6EF), 
      width: 1.5,
    ),
    borderRadius: BorderRadius.circular(12),
  ),
  focusedBorder: OutlineInputBorder(
    borderSide: const BorderSide(
      color: AppTheme.navy, 
      
    ),
    borderRadius: BorderRadius.circular(12),
  ),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  hintStyle: const TextStyle(
    color: Color(0xFF9AA4B2), 
  ),
),

      textTheme: _buildTextTheme(base.textTheme),
      cardTheme: CardThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        color: surface,
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
      ),
    );
  }

  static TextTheme _buildTextTheme(TextTheme base) {
    return base.copyWith(
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
        color: navy,
      ),
      bodyLarge: base.bodyLarge?.copyWith(color: navy),
      bodyMedium: base.bodyMedium?.copyWith(color: navy),
    );
  }
}
