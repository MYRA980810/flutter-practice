import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_gradient_background.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../data/mock_vendors.dart';
import '../models/service_category.dart';
import '../widgets/subcategory_chip.dart';
import '../widgets/vendor_card.dart';

/// Shortens a subcategory description (e.g. "Fotografía / video") down to
/// the label shown on its filter chip.
String _chipLabel(String subcategory) {
  final cutPoints = [
    subcategory.indexOf('('),
    subcategory.indexOf(' / '),
  ].where((i) => i != -1);
  if (cutPoints.isEmpty) return subcategory;
  return subcategory.substring(0, cutPoints.reduce((a, b) => a < b ? a : b)).trim();
}

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({required this.category, super.key});

  final ServiceCategory category;

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  String? _selectedSubcategory;

  void _onNavTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home');
      case 1:
        context.go('/services');
    }
  }

  @override
  Widget build(BuildContext context) {
    final vendors = kVendorsByCategory[widget.category.id] ?? const [];
    final filteredVendors = _selectedSubcategory == null
        ? vendors
        : vendors
            .where((vendor) => vendor.subcategory == _selectedSubcategory)
            .toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (index) => _onNavTap(context, index),
      ),
      body: AppGradientBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => context.go('/services'),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        widget.category.label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              AppSearchBar(
                hint: 'Buscar vendedores de ${widget.category.label.toLowerCase()}',
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: widget.category.subcategories.length + 1,
                  separatorBuilder: (context, index) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return SubcategoryChip(
                        label: 'Todos',
                        selected: _selectedSubcategory == null,
                        onTap: () => setState(() => _selectedSubcategory = null),
                      );
                    }
                    final subcategory = widget.category.subcategories[index - 1];
                    return SubcategoryChip(
                      label: _chipLabel(subcategory),
                      selected: _selectedSubcategory == subcategory,
                      onTap: () =>
                          setState(() => _selectedSubcategory = subcategory),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    const Text(
                      'Vendedores Destacados',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (filteredVendors.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 32),
                        child: Text(
                          'Todavía no hay proveedores en esta subcategoría.',
                          style: TextStyle(color: AppColors.textTertiary),
                        ),
                      )
                    else
                      for (final vendor in filteredVendors)
                        VendorCard(vendor: vendor, onTap: () {}),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
