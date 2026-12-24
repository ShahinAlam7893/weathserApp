
import 'package:flutter/material.dart';

class AppColors {
  const AppColors({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.cardColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.success,
    required this.warning,
    required this.error,
  });

  // Brand colors
  final Color primary;
  final Color secondary;

  // Background colors
  final Color background;
  final Color surface;
  final Color cardColor;

  // Text colors
  final Color textPrimary;
  final Color textSecondary;

  // Status colors
  final Color success;
  final Color warning;
  final Color error;

  // Light Theme
  static const light = AppColors(
    primary: Color(0xFF0F172A),
    secondary: Colors.blueGrey,

    background: Color(0xFFF8FAFC),
    surface: Colors.white,
    cardColor: Color(0xFFF1F5F9),

    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF64748B),

    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    error: Color(0xFFDC2626),
  );

  // Dark Theme
  static const dark = AppColors(
    primary: Color(0xFFF1F5F9),
    secondary: Color(0xFF8399a2),

    background: Color(0xFF0F172A),
    surface: Color(0xFF1E293B),
    cardColor: Color(0xFF1E293B),

    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),

    success: Color(0xFF4ADE80),
    warning: Color(0xFFFBBF24),
    error: Color(0xFFF87171),
  );
}
