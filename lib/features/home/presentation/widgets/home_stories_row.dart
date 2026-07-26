import 'package:flutter/material.dart';

import '../models/story_item.dart';
import 'story_avatar.dart';

class HomeStoriesRow extends StatelessWidget {
  const HomeStoriesRow({required this.items, super.key});

  final List<StoryItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 104,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) => StoryAvatar(item: items[index]),
      ),
    );
  }
}
