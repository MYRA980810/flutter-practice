import 'package:flutter/material.dart';

/// Color tokens for the "Premium Nocturno" design system v1.0.
abstract final class AppColors {
  // Brand / Primary (violet scale)
  static const primary50 = Color(0xFFF5F3FF);
  static const primary100 = Color(0xFFEDE9FE);
  static const primary200 = Color(0xFFDDD6FE);
  static const primary300 = Color(0xFFC4B5FD);
  static const primary400 = Color(0xFFA78BFA);
  static const primary500 = Color(0xFF8B5CF6);
  static const primary600 = Color(0xFF7C3AED);
  static const primary700 = Color(0xFF6D28D9);
  static const primary800 = Color(0xFF5B21B6);
  static const primary900 = Color(0xFF4C1D95);

  // Backgrounds
  static const bgPrimary = Color(0xFF09090B);
  static const bgSecondary = Color(0xFF111113);
  static const bgTertiary = Color(0xFF18181B);
  static const bgElevated = Color(0xFF1F1F23);
  static const bgModal = Color(0xFF202027);
  static const bgSidebar = Color(0xFF101014);
  static const bgHeader = Color(0xFF0D0D11);
  static const bgFooter = Color(0xFF09090B);

  // Typography
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFC4C4D0);
  static const textTertiary = Color(0xFFA1A1AA);
  static const textDisabled = Color(0xFF71717A);
  static const textPlaceholder = Color(0xFF6B7280);
  static const textLink = Color(0xFFA78BFA);

  // Buttons
  static const buttonPrimary = Color(0xFF7C3AED);
  static const buttonHover = Color(0xFF8B5CF6);
  static const buttonPressed = Color(0xFF6D28D9);
  static const buttonDisabled = Color(0xFF3F3F46);
  static const buttonText = Color(0xFFFFFFFF);
  static const buttonSecondaryBorder = Color(0xFF7C3AED);
  static const buttonGhostHover = Color.fromRGBO(255, 255, 255, 0.06);

  // Inputs
  static const inputBackground = Color(0xFF111113);
  static const inputBorder = Color(0xFF2A2A31);
  static const inputFocus = Color(0xFF7C3AED);
  static const inputHover = Color(0xFF34343D);
  static const inputText = Color(0xFFFFFFFF);
  static const inputLabel = Color(0xFFD4D4D8);
  static const inputError = Color(0xFFEF4444);
  static const inputSuccess = Color(0xFF22C55E);

  // Status
  static const statusSuccess = Color(0xFF22C55E);
  static const statusWarning = Color(0xFFF59E0B);
  static const statusDanger = Color(0xFFEF4444);
  static const statusInfo = Color(0xFF3B82F6);

  // Borders
  static const borderPrimary = Color(0xFF2E2E35);
  static const borderSecondary = Color(0xFF3A3A45);
  static const borderFocus = Color(0xFF7C3AED);

  // Glass / glassmorphism
  static const glassBackground = Color.fromRGBO(24, 24, 27, 0.65);
  static const glassBorder = Color.fromRGBO(255, 255, 255, 0.08);
}
