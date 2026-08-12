import 'package:flutter/material.dart';

class AppColors {
  // Primary Theme Colors (AIMER student app)
  static const Color primary = Color(0xFF113255);
  static const Color background = Color(0xFFF7F9FB);
  static const Color surface = Colors.white;
  
  // Text Colors
  static const Color textPrimary = Color(0xFF113255);
  static const Color textSecondary = Color(0xFF4A607A);
  static const Color textLight = Color(0xFF839BB0);

  // Borders
  static const Color border = Color(0xFFE4E9F0);

  // Soft Alert / Toast Theme Colors
  // Success (Teal/Green)
  static const Color successBg = Color(0xFFF3FAF8);
  static const Color successBorder = Color(0xFFCBEFE5);
  static const Color successText = Color(0xFF0D6853);
  static const Color successIcon = Color(0xFF1BB58F);

  // Info (Blue)
  static const Color infoBg = Color(0xFFF4F8FA);
  static const Color infoBorder = Color(0xFFD5E8F3);
  static const Color infoText = Color(0xFF0F4C81);
  static const Color infoIcon = Color(0xFF2D8CFF);

  // Warning (Yellow/Amber)
  static const Color warningBg = Color(0xFFFFFDF6);
  static const Color warningBorder = Color(0xFFFEEAA8);
  static const Color warningText = Color(0xFF7A5C00);
  static const Color warningIcon = Color(0xFFF1A80A);

  // Error (Red)
  static const Color errorBg = Color(0xFFFFF5F5);
  static const Color errorBorder = Color(0xFFFFE3E3);
  static const Color errorText = Color(0xFF9E2A2B);
  static const Color errorIcon = Color(0xFFE53935);
}

class AppThemes {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        surface: AppColors.surface,
        onSurface: AppColors.textPrimary,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        floatingLabelStyle: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.border),
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        titleLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: AppColors.textLight,
          fontSize: 12,
        ),
      ),
    );
  }
}
