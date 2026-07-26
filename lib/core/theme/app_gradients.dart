import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Gradient tokens for the "Premium Nocturno" design system v1.0.
abstract final class AppGradients {
  static const brand = LinearGradient(
    colors: [AppColors.primary700, AppColors.primary500],
  );

  static const hero = LinearGradient(
    colors: [AppColors.primary600, Color(0xFF06B6D4)],
  );

  static const premium = LinearGradient(
    colors: [AppColors.primary700, Color(0xFFF43F5E)],
  );

  static const event = LinearGradient(
    colors: [AppColors.primary600, Color(0xFF06B6D4), Color(0xFFEC4899)],
  );

  static const aurora = LinearGradient(
    colors: [Color(0xFF06B6D4), AppColors.primary600, Color(0xFFA855F7)],
  );
}
