
import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/utils/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);

  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(
    AppColors colors,
    Brightness brightness,
  ) {
    final colorScheme = ColorScheme(
      brightness: brightness,

      primary: colors.primary,
      onPrimary: colors.background,

      secondary: colors.secondary,
      onSecondary: colors.background,

      error: colors.error,
      onError: Colors.white,

      surface: colors.surface,
      onSurface: colors.textPrimary,

      surfaceContainerHighest: colors.cardColor,
      
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,

      scaffoldBackgroundColor: colors.background,

      cardTheme: CardThemeData(
        color: colors.cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: colors.secondary.withValues(alpha: 0.2),
          ),
        ),
      ),
    );
  }
}

extension ThemeContextExt on BuildContext {
  ColorScheme get color => Theme.of(this).colorScheme;

  LinearGradient get backgroundGradient {
    return Theme.of(this).brightness == Brightness.dark
        ? AppColors.dark.backgroundGradient
        : AppColors.light.backgroundGradient;
  }
}
