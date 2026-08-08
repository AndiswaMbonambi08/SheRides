import 'package:flutter/material.dart';

/// Central color and text style definitions for SheRides.
/// Palette is a warm blush/coral/pink family, chosen to feel
/// approachable and calm rather than clinical.
class AppColors {
  static const Color blush = Color(0xFFFBEAF0);
  static const Color blushDark = Color(0xFF4B1528);
  static const Color coral = Color(0xFFFAECE7);
  static const Color coralText = Color(0xFF4A1B0C);
  static const Color coralAccent = Color(0xFFD85A30);
  static const Color pinkAccent = Color(0xFFD4537E);
  static const Color pinkText = Color(0xFF72243E);
  static const Color pinkPill = Color(0xFFED93B1);
  static const Color success = Color(0xFF3B6D11);
  static const Color successBg = Color(0xFFEAF3DE);
  static const Color danger = Color(0xFFA32D2D);
  static const Color dangerBg = Color(0xFFFCEBEB);
  static const Color white = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF7F7F7);
  static const Color textMuted = Color(0xFF8A8A88);
}

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: AppColors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.pinkAccent,
        primary: AppColors.pinkAccent,
        surface: AppColors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.blushDark,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppColors.blushDark,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.pinkAccent,
          foregroundColor: AppColors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.blushDark,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: Color(0xFFDDDDDD)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
