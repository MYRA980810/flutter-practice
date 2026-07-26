import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class OnboardingBackground extends StatelessWidget {
  const OnboardingBackground({
    required this.imageAsset,
    required this.child,
    super.key,
  });

  final String imageAsset;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(imageAsset, fit: BoxFit.cover),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, AppColors.bgPrimary],
              stops: [0.35, 0.85],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
