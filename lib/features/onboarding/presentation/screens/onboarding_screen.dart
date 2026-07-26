import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/pages/gestion_page.dart';
import '../widgets/pages/inspiracion_page.dart';
import '../widgets/pages/personalizacion_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  var _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _skip() => context.go('/register');

  void _register() => context.go('/register');

  void _login() => context.go('/login');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      body: PageView(
        controller: _pageController,
        onPageChanged: (page) => setState(() => _currentPage = page),
        children: [
          InspiracionPage(
            currentPage: _currentPage,
            onNext: () => _goToPage(1),
            onSkip: _skip,
          ),
          GestionPage(
            currentPage: _currentPage,
            onBack: () => _goToPage(0),
            onNext: () => _goToPage(2),
            onSkip: _skip,
          ),
          PersonalizacionPage(
            currentPage: _currentPage,
            onBack: () => _goToPage(1),
            onSkip: _skip,
            onFinish: _register,
            onLogin: _login,
          ),
        ],
      ),
    );
  }
}
