import 'package:flutter/material.dart';

/// Centralized app colors for the Faculty App extracted from the design mockups.
class AppColors {
  AppColors._();

  // --- Base & Layout Colors ---
  static const Color background = Color(0xFFF4F7FA);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE6EEF5);
  static const Color shadow = Color(0x0A0C2D57); // Soft navy shadow

  // --- Brand/Primary Colors ---
  static const Color primaryNavy = Color(0xFF0C2D57); // Headings, active states
  static const Color primaryNavyDark = Color(0xFF071E3D);
  static const Color textPrimary = Color(0xFF0C2D57);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  // --- Accent & Action Colors ---
  // Gold (Action buttons, primary highlights)
  static const Color gold = Color(0xFFDCA73D);
  static const Color goldLight = Color(0xFFFEF8EC);
  static const Color goldBorder = Color(0xFFF7E5C8);
  static const Color goldText = Color(0xFF9E7E38);

  // Blue (Info tags, secondary actions like 'Take attendance')
  static const Color blue = Color(0xFF1E40AF);
  static const Color blueLight = Color(0xFFEFF6FF);
  static const Color blueBorder = Color(0xFFDBEAFE);

  // Green (Attendance present states)
  static const Color green = Color(0xFF1A7A44);
  static const Color greenLight = Color(0xFFEBF7EE);
  static const Color greenBorder = Color(0xFFC2E7D9);

  // Red (Attendance absent states)
  static const Color red = Color(0xFFD9383A);
  static const Color redLight = Color(0xFFFDEDED);
  static const Color redBorder = Color(0xFFFAD4D4);

  // --- Colorful Roster Avatar Colors ---
  // Pink avatar (e.g. "AS")
  static const Color avatarPinkBg = Color(0xFFFCE7F3);
  static const Color avatarPinkText = Color(0xFFDB2777);

  // Green avatar (e.g. "DK")
  static const Color avatarGreenBg = Color(0xFFD1FAE5);
  static const Color avatarGreenText = Color(0xFF059669);

  // Yellow avatar (e.g. "IV")
  static const Color avatarYellowBg = Color(0xFFFEF9C3);
  static const Color avatarYellowText = Color(0xFFD97706);

  // Blue avatar (e.g. "ST")
  static const Color avatarBlueBg = Color(0xFFE0F2FE);
  static const Color avatarBlueText = Color(0xFF0284C7);

  // Purple avatar (e.g. "MA")
  static const Color avatarPurpleBg = Color(0xFFF3E8FF);
  static const Color avatarPurpleText = Color(0xFF7C3AED);
}
