import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_gradients.dart';

/// Tokens outside Material's [ColorScheme]: status colors, glassmorphism
/// and brand gradients. Access via `context.appColors`.
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
    required this.glassBackground,
    required this.glassBorder,
    required this.brandGradient,
    required this.heroGradient,
    required this.premiumGradient,
    required this.eventGradient,
    required this.auroraGradient,
  });

  static const dark = AppColorsExtension(
    success: AppColors.statusSuccess,
    warning: AppColors.statusWarning,
    danger: AppColors.statusDanger,
    info: AppColors.statusInfo,
    glassBackground: AppColors.glassBackground,
    glassBorder: AppColors.glassBorder,
    brandGradient: AppGradients.brand,
    heroGradient: AppGradients.hero,
    premiumGradient: AppGradients.premium,
    eventGradient: AppGradients.event,
    auroraGradient: AppGradients.aurora,
  );

  final Color success;
  final Color warning;
  final Color danger;
  final Color info;
  final Color glassBackground;
  final Color glassBorder;
  final Gradient brandGradient;
  final Gradient heroGradient;
  final Gradient premiumGradient;
  final Gradient eventGradient;
  final Gradient auroraGradient;

  @override
  AppColorsExtension copyWith({
    Color? success,
    Color? warning,
    Color? danger,
    Color? info,
    Color? glassBackground,
    Color? glassBorder,
    Gradient? brandGradient,
    Gradient? heroGradient,
    Gradient? premiumGradient,
    Gradient? eventGradient,
    Gradient? auroraGradient,
  }) {
    return AppColorsExtension(
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      info: info ?? this.info,
      glassBackground: glassBackground ?? this.glassBackground,
      glassBorder: glassBorder ?? this.glassBorder,
      brandGradient: brandGradient ?? this.brandGradient,
      heroGradient: heroGradient ?? this.heroGradient,
      premiumGradient: premiumGradient ?? this.premiumGradient,
      eventGradient: eventGradient ?? this.eventGradient,
      auroraGradient: auroraGradient ?? this.auroraGradient,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      info: Color.lerp(info, other.info, t)!,
      glassBackground: Color.lerp(glassBackground, other.glassBackground, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
      brandGradient: Gradient.lerp(brandGradient, other.brandGradient, t)!,
      heroGradient: Gradient.lerp(heroGradient, other.heroGradient, t)!,
      premiumGradient:
          Gradient.lerp(premiumGradient, other.premiumGradient, t)!,
      eventGradient: Gradient.lerp(eventGradient, other.eventGradient, t)!,
      auroraGradient: Gradient.lerp(auroraGradient, other.auroraGradient, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  /// Shortcut for `Theme.of(context).extension<AppColorsExtension>()!`.
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>()!;
}
