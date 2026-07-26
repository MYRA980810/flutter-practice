import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../models/promotion_item.dart';
import 'promotion_card.dart';

class PromotionsSection extends StatelessWidget {
  const PromotionsSection({required this.items, super.key});

  final List<PromotionItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Nuevas Promociones',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'VER TODAS  ›',
                  style: TextStyle(
                    color: AppColors.primary400,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 278,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) => PromotionCard(item: items[index]),
          ),
        ),
      ],
    );
  }
}
