import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryColor = Color(0xFF6C5CE7);
  static const Color primaryDark = Color(0xFF5F3DC4);
  static const Color primaryLight = Color(0xFF8E7CC3);

  // Secondary Colors
  static const Color secondaryColor = Color(0xFF00B894);
  static const Color secondaryDark = Color(0xFF00A383);
  static const Color secondaryLight = Color(0xFF55EFC4);

  // Neutral Colors
  static const Color backgroundColor = Color(0xFFFAFAFA);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1C1C1C);

  // Text Colors
  static const Color textPrimary = Color(0xFF1C1C1C);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textLight = Color(0xFF9CA3AF);

  // Action Colors
  static const Color successColor = Color(0xFF00B894);
  static const Color warningColor = Color(0xFFFFBE21);
  static const Color errorColor = Color(0xFFFF7675);
  static const Color infoColor = Color(0xFF0984E3);

  // Border Colors
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color dividerColor = Color(0xFFF0F0F0);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
