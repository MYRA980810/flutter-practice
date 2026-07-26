import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav.dart';
import '../../../../core/widgets/app_gradient_background.dart';
import '../../../../core/widgets/app_search_bar.dart';
import '../models/feed_post.dart';
import '../models/promotion_item.dart';
import '../models/story_item.dart';
import '../widgets/feed_post_card.dart';
import '../widgets/home_stories_row.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/promotions_section.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  static const _stories = [
    StoryItem(label: 'Tú', icon: Icons.person_rounded, isAddStory: true),
    StoryItem(label: 'Martínez', icon: Icons.restaurant_rounded),
    StoryItem(label: 'The Jazz', icon: Icons.music_note_rounded),
    StoryItem(label: 'Vista Palace', icon: Icons.villa_rounded),
  ];

  static const _promotions = [
    PromotionItem(
      badge: '-20% OFF',
      title: 'Menú Gala de Primavera',
      subtitle: 'Martínez Catering & Eventos',
      ctaLabel: 'APROVECHAR',
      icon: Icons.restaurant_menu_rounded,
    ),
    PromotionItem(
      badge: 'BOTELLA GRATIS',
      title: 'Terraza Vista Palace',
      subtitle: 'Reserva para tu próximo evento',
      ctaLabel: 'RESERVAR',
      icon: Icons.wine_bar_rounded,
    ),
  ];

  static const _posts = [
    FeedPost(
      authorName: 'Chef Martínez Gourmet',
      timeAgo: 'Hace 2 horas',
      category: 'Catering',
      captionPrefix: '¡Reserva ahora y obtén un ',
      captionHighlight: '15% de descuento',
      captionSuffix:
          ' en el menú de degustación para tu boda de invierno! 🥂✨',
      likes: 124,
      comments: 18,
      ctaLabel: 'VER PERFIL',
      icon: Icons.restaurant_rounded,
    ),
    FeedPost(
      authorName: 'The Jazz Collective',
      timeAgo: 'Hace 5 horas',
      category: 'Música en Vivo',
      captionPrefix:
          'Nuevas fechas disponibles para eventos corporativos en '
          'Noviembre. ',
      captionHighlight: 'Música suave, ambiente inolvidable.',
      captionSuffix: ' 🎷🎶',
      likes: 89,
      comments: 5,
      ctaLabel: 'CONTACTAR',
      icon: Icons.music_note_rounded,
    ),
  ];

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
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.buttonPrimary,
        child: const Icon(Icons.event_available_rounded, color: Colors.white),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 0,
        onTap: (index) => _onNavTap(context, index),
      ),
      body: AppGradientBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
            children: [
              const HomeTopBar(),
              const SizedBox(height: 8),
              const AppSearchBar(hint: 'Buscar proveedores, servicios...'),
              const SizedBox(height: 20),
              const HomeStoriesRow(items: _stories),
              const SizedBox(height: 24),
              const PromotionsSection(items: _promotions),
              const SizedBox(height: 8),
              const Divider(color: AppColors.borderPrimary, height: 32),
              for (final post in _posts) ...[
                FeedPostCard(post: post),
                const Divider(color: AppColors.borderPrimary, height: 1),
              ],
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
