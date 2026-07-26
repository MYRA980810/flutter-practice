import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../onboarding_background.dart';
import '../onboarding_dots_indicator.dart';
import '../onboarding_page_scaffold.dart';
import '../onboarding_primary_button.dart';
import '../onboarding_title.dart';

class InspiracionPage extends StatelessWidget {
  const InspiracionPage({
    required this.currentPage,
    required this.onNext,
    required this.onSkip,
    super.key,
  });

  final int currentPage;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return OnboardingBackground(
      imageAsset: 'assets/images/onboarding/inspiracion_bg.png',
      child: OnboardingPageScaffold(
        children: [
          const Spacer(flex: 3),
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primary900.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primary500.withValues(alpha: 0.5),
              ),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.primary300,
            ),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: OnboardingTitle(
              leading: 'Inspiración',
              highlighted: 'sin límites',
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Descubre a los mejores proveedores para tus eventos '
              'sociales. Desde banquetes gourmet hasta las bandas más '
              'exclusivas, todo en un solo lugar.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
                height: 1.4,
              ),
            ),
          ),
          const Spacer(flex: 2),
          OnboardingDotsIndicator(pageCount: 3, currentPage: currentPage),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: OnboardingPrimaryButton(
              label: 'Siguiente',
              onPressed: onNext,
            ),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: onSkip,
            child: const Text(
              'Omitir introducción',
              style: TextStyle(color: AppColors.textTertiary),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
