import 'package:flutter/material.dart';

class PromotionItem {
  const PromotionItem({
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.icon,
  });

  final String badge;
  final String title;
  final String subtitle;
  final String ctaLabel;
  final IconData icon;
}
