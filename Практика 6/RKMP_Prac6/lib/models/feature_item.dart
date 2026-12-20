import 'package:flutter/material.dart';

// пункт каталога Android
class FeatureItem {
  const FeatureItem({
    required this.title,
    required this.subtitle,
    required this.details,
    required this.icon,
    required this.poster,
  });

  final String title;
  final String subtitle;
  final String details;
  final IconData icon;
  final String poster;
}
