import 'package:flutter/material.dart';

class StoryItem {
  const StoryItem({
    required this.label,
    required this.icon,
    this.isAddStory = false,
  });

  final String label;
  final IconData icon;
  final bool isAddStory;
}
