import 'package:flutter/material.dart';

/// Centralized app color palette extracted from the UI mockups.
class AppColors {
  AppColors._(); // Private constructor to prevent instantiation

  // --- Base/Layout Colors ---
  static const Color background = Color(0xFFF4F7FA);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE6EEF5);
  static const Color cardShadow = Color(0x0A0B2D5C); // Subtle navy shadow

  // --- Brand/Primary Colors ---
  static const Color primaryNavy = Color(0xFF0C2D57);
  static const Color primaryNavyDark = Color(0xFF071E3D);
  static const Color primaryNavyLight = Color(0xFF1E40AF);
  static const Color primaryBlue = Color(0xFF0F3D6E);

  // --- Text Colors ---
  static const Color textPrimary = Color(0xFF0C2D57); // Main headings & emphasis
  static const Color textSecondary = Color(0xFF64748B); // Subtitles / secondary info
  static const Color textMuted = Color(0xFF94A3B8); // Timestamps / disable/muted text
  static const Color textLight = Colors.white;

  // --- Attendance Status & Accent Colors ---
  // Present / Success / Above requirement
  static const Color green = Color(0xFF1A7A44);
  static const Color greenLight = Color(0xFFEBF7EE);
  static const Color greenBorder = Color(0xFFC2E7D9);

  // Late / Warning / Highlights
  static const Color gold = Color(0xFFDCA73D);
  static const Color goldLight = Color(0xFFFEF8EC);
  static const Color goldBorder = Color(0xFFF7E5C8);

  // Absent / Alert / Critical
  static const Color red = Color(0xFFD9383A);
  static const Color redLight = Color(0xFFFDEDED);
  static const Color redBorder = Color(0xFFFAD4D4);

  // --- Info Pills & Visuals (GPA Trend, Outstanding Fees) ---
  static const Color infoBlue = Color(0xFF1E40AF);
  static const Color infoBlueLight = Color(0xFFEFF6FF);

  // --- Profiles & Custom Elements ---
  static const Color profileCardBg = Color(0xFFEBF3FC);

  // --- Gradient Colors (GPA Trend / Visuals) ---
  static const List<Color> gpaTrendGradient = [
    Color(0xFF104F8A),
    Color(0xFF247BA0),
  ];

  static const List<Color> goldButtonGradient = [
    Color(0xFFDCA73D),
    Color(0xFFC5922C),
  ];
}
