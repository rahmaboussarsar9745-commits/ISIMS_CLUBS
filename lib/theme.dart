import 'package:flutter/material.dart';

class AppTheme {
  static const Color darkPurple = Color(0xFF2D1B69);
  static const Color deepBlack = Color(0xFF0B0B0F);
  static const Color neonBlue = Color(0xFF6C5CE7);
  static const Color neonGreen = Color(0xFF00B894);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: deepBlack,
    appBarTheme: const AppBarTheme(
      backgroundColor: deepBlack,
      elevation: 0,
    ),
    cardColor: const Color(0xFF1A1A2E),
    colorScheme: const ColorScheme.dark(
      primary: darkPurple,
      secondary: neonBlue,
    ),
  );
}