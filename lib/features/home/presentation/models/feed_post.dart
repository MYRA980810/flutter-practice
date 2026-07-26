import 'package:flutter/material.dart';

class FeedPost {
  const FeedPost({
    required this.authorName,
    required this.timeAgo,
    required this.category,
    required this.captionPrefix,
    required this.captionHighlight,
    required this.captionSuffix,
    required this.likes,
    required this.comments,
    required this.ctaLabel,
    required this.icon,
  });

  final String authorName;
  final String timeAgo;
  final String category;
  final String captionPrefix;
  final String captionHighlight;
  final String captionSuffix;
  final int likes;
  final int comments;
  final String ctaLabel;
  final IconData icon;
}
