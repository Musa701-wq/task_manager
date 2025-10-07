import 'package:flutter/material.dart';

class AppColors {
  static final Color dark2 = Color(0xFF152238);
  static const Color dark4 = Color(0xFFD2C1B6);
  static const Color light3 = Color(0xFFD9E9CF);
  static const Color light4 = Color(0xFFF0F0F0);
  static const Color darker = Color(0xFF19183B);
  static const Color blue = Color(0xFF0078D7);
}

class AppTheme {
  ThemeData get darkTheme => ThemeData(
    primaryColor: AppColors.darker,
    scaffoldBackgroundColor: AppColors.dark2,
    secondaryHeaderColor: AppColors.darker,

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.dark4,
      ),
      displayMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.dark4,
      ),
      bodySmall: TextStyle(fontSize: 14, color: AppColors.dark4),
      bodyMedium: TextStyle(fontSize: 16, color: AppColors.dark4),
      bodyLarge: TextStyle(fontSize: 18, color: AppColors.dark4),
    ),
  );

  ThemeData get lightTheme => ThemeData(
    primaryColor: AppColors.blue,
    scaffoldBackgroundColor: Colors.white,
    secondaryHeaderColor: AppColors.light3,
    cardColor: Colors.white,

    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.light4,
      ),
      displayMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.blue,
      ),
      bodySmall: TextStyle(fontSize: 14, color: AppColors.blue),
      bodyMedium: TextStyle(fontSize: 16, color: AppColors.blue),
      bodyLarge: TextStyle(fontSize: 18, color: AppColors.blue),
    ),
  );
}
