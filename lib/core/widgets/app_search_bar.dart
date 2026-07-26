import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({required this.hint, super.key});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.bgElevated,
          borderRadius: BorderRadius.circular(AppRadius.button),
          border: Border.all(color: AppColors.borderPrimary),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.search_rounded,
              color: AppColors.textTertiary,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              hint,
              style: const TextStyle(
                color: AppColors.textPlaceholder,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
