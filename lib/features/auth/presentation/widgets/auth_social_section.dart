import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'auth_social_button.dart';

class AuthSocialSection extends StatelessWidget {
  const AuthSocialSection({
    required this.onGooglePressed,
    required this.onApplePressed,
    super.key,
  });

  final VoidCallback onGooglePressed;
  final VoidCallback onApplePressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(color: AppColors.borderPrimary)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'O CONTINÚA CON',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const Expanded(child: Divider(color: AppColors.borderPrimary)),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: AuthSocialButton(
                icon: Icons.g_mobiledata_rounded,
                label: 'Google',
                onPressed: onGooglePressed,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: AuthSocialButton(
                icon: Icons.apple_rounded,
                label: 'Apple',
                onPressed: onApplePressed,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
