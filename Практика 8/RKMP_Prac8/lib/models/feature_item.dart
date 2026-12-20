import 'package:flutter/material.dart';

// пункт каталога Android
class FeatureItem {
  const FeatureItem({
    this.id = 0,
    required this.title,
    required this.subtitle,
    required this.details,
    required this.iconName,
    required this.poster,
  });

  final int id;
  final String title;
  final String subtitle;
  final String details;
  final String iconName;
  final String poster;

  IconData get icon {
    switch (iconName) {
      case 'shop_outlined':
        return Icons.shop_outlined;
      case 'apps_outlined':
        return Icons.apps_outlined;
      case 'notifications_outlined':
        return Icons.notifications_outlined;
      default:
        return Icons.android;
    }
  }
}
