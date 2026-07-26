import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Static ambient violet glow fading into the app's near-black base — for
/// content-heavy screens where the animated [AuroraBackground] shader would
/// be too busy or too expensive to repaint behind a scrolling feed.
class AppGradientBackground extends StatelessWidget {
  const AppGradientBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.8),
          radius: 1.3,
          colors: [AppColors.primary900, AppColors.bgPrimary],
          stops: [0, 0.75],
        ),
      ),
      child: child,
    );
  }
}
