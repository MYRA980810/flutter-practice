import 'package:flutter/material.dart';

class Vendor {
  const Vendor({
    required this.name,
    required this.tagline,
    required this.subcategory,
    required this.rating,
    required this.priceFrom,
    required this.icon,
    required this.gradient,
  });

  final String name;
  final String tagline;
  final String subcategory;
  final double rating;
  final String priceFrom;
  final IconData icon;
  final Gradient gradient;
}
