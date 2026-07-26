import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_radius.dart';
import 'app_theme_extension.dart';

/// Central [ThemeData] builder for the "Premium Nocturno" design system v1.0.
///
/// This is the single source of truth for colors — every screen and widget
/// must read colors from `Theme.of(context)` / `context.appColors`, never
/// hardcode a [Color] literal.
abstract final class AppTheme {
  static ThemeData get dark {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.primary600,
      onPrimary: AppColors.textPrimary,
      primaryContainer: AppColors.primary900,
      onPrimaryContainer: AppColors.primary100,
      secondary: AppColors.primary500,
      onSecondary: AppColors.textPrimary,
      surface: AppColors.bgSecondary,
      onSurface: AppColors.textPrimary,
      surfaceContainerLowest: AppColors.bgPrimary,
      surfaceContainerLow: AppColors.bgSecondary,
      surfaceContainer: AppColors.bgTertiary,
      surfaceContainerHigh: AppColors.bgElevated,
      surfaceContainerHighest: AppColors.bgModal,
      error: AppColors.statusDanger,
      onError: AppColors.textPrimary,
      outline: AppColors.borderPrimary,
      outlineVariant: AppColors.borderSecondary,
    );

    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.bgPrimary,
      canvasColor: AppColors.bgPrimary,
      extensions: const [AppColorsExtension.dark],
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bgHeader,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: AppColors.textPrimary),
        bodyMedium: TextStyle(color: AppColors.textSecondary),
        bodySmall: TextStyle(color: AppColors.textTertiary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.bgElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: const BorderSide(color: AppColors.borderPrimary),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonPrimary,
          foregroundColor: AppColors.buttonText,
          disabledBackgroundColor: AppColors.buttonDisabled,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputBackground,
        labelStyle: const TextStyle(color: AppColors.inputLabel),
        hintStyle: const TextStyle(color: AppColors.textPlaceholder),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.inputFocus, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.inputError),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.borderPrimary),
    );
  }
}
