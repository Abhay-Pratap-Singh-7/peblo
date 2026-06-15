import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color.fromARGB(255, 58, 0, 87);
  static const Color cardBg = Color.fromARGB(255, 36, 0, 55);
  static const Color shadowBorder = Color.fromARGB(255, 81, 0, 124);
  static const Color accentAmber = Colors.amber;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontFamily: 'fredoka',
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: accentAmber,
        ),
        titleMedium: TextStyle(
          fontFamily: 'fredoka',
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white,
          height: 1.3,
        ),
        bodyLarge: TextStyle(
          fontFamily: 'fredoka',
          fontSize: 18,
          color: Colors.white70,
        ),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: accentAmber),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 219, 144, 5),
          foregroundColor: Colors.black,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
    );
  }
}