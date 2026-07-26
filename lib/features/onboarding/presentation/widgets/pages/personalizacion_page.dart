import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../onboarding_background.dart';
import '../onboarding_dots_indicator.dart';
import '../onboarding_page_scaffold.dart';
import '../onboarding_primary_button.dart';
import '../onboarding_title.dart';
import '../onboarding_top_bar.dart';

class PersonalizacionPage extends StatelessWidget {
  const PersonalizacionPage({
    required this.currentPage,
    required this.onBack,
    required this.onSkip,
    required this.onFinish,
    required this.onLogin,
    super.key,
  });

  final int currentPage;
  final VoidCallback onBack;
  final VoidCallback onSkip;
  final VoidCallback onFinish;
  final VoidCallback onLogin;

  @override
  Widget build(BuildContext context) {
    return OnboardingBackground(
      imageAsset: 'assets/images/onboarding/personalizacion_bg.png',
      child: OnboardingPageScaffold(
        children: [
          OnboardingTopBar(
            skipLabel: 'Saltar',
            onBack: onBack,
            onSkip: onSkip,
          ),
          const Spacer(flex: 3),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: OnboardingTitle(
              leading: 'Momentos',
              highlighted: 'Inolvidables',
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Personaliza cada detalle y vive la experiencia de tu '
              'evento sin preocupaciones. Tu celebración perfecta '
              'comienza aquí.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 15,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 24),
          OnboardingDotsIndicator(pageCount: 3, currentPage: currentPage),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                OnboardingPrimaryButton(
                  label: 'Empezar ahora',
                  onPressed: onFinish,
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: onLogin,
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                    shape: const StadiumBorder(),
                    side: const BorderSide(color: AppColors.borderPrimary),
                  ),
                  child: Text.rich(
                    TextSpan(
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                      children: [
                        const TextSpan(text: '¿Ya tienes cuenta? '),
                        TextSpan(
                          text: 'Iniciar sesión',
                          style: const TextStyle(color: AppColors.primary400),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
