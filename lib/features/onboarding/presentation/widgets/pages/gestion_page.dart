import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../onboarding_background.dart';
import '../onboarding_dots_indicator.dart';
import '../onboarding_feature_chip.dart';
import '../onboarding_page_scaffold.dart';
import '../onboarding_primary_button.dart';
import '../onboarding_title.dart';
import '../onboarding_top_bar.dart';

class GestionPage extends StatelessWidget {
  const GestionPage({
    required this.currentPage,
    required this.onBack,
    required this.onNext,
    required this.onSkip,
    super.key,
  });

  final int currentPage;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return OnboardingBackground(
      imageAsset: 'assets/images/onboarding/gestion_bg.png',
      child: OnboardingPageScaffold(
        children: [
          OnboardingTopBar(
            skipLabel: 'OMITIR',
            onBack: onBack,
            onSkip: onSkip,
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Row(
                  children: const [
                    Expanded(
                      child: OnboardingFeatureChip(
                        icon: Icons.star_rounded,
                        label: 'PROVEEDORES DE ÉLITE',
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: OnboardingFeatureChip(
                        icon: Icons.groups_rounded,
                        label: 'CONTROL DE INVITADOS',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: const [
                    Expanded(
                      child: OnboardingFeatureChip(
                        icon: Icons.account_balance_wallet_rounded,
                        label: 'PRESUPUESTO INTELIGENTE',
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: OnboardingFeatureChip(
                        icon: Icons.sensors_rounded,
                        label: 'SEGUIMIENTO EN VIVO',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: OnboardingTitle(leading: 'Gestión de Élite'),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              'Toma el control total de tu evento con herramientas '
              'profesionales diseñadas para la excelencia y facilidad '
              'de uso.',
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
            child: OnboardingPrimaryButton(
              label: 'Siguiente',
              onPressed: onNext,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
