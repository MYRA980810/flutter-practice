import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class OnboardingTitle extends StatelessWidget {
  const OnboardingTitle({required this.leading, this.highlighted, super.key});

  final String leading;
  final String? highlighted;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          height: 1.15,
        ),
        children: [
          TextSpan(text: leading),
          if (highlighted != null) ...[
            const TextSpan(text: ' '),
            TextSpan(
              text: highlighted,
              style: const TextStyle(color: AppColors.primary400),
            ),
          ],
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
