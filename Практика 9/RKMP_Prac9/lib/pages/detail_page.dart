import 'package:flutter/material.dart';

import '../models/feature_item.dart';
import '../theme/theme_toggle_action.dart';
import '../widgets/border_box.dart';

// экран детализации пункта каталога
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.item});

  final FeatureItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Детали',
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 22),
        ),
        actions: const [ThemeToggleAction()],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item.poster,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),
          BorderBox(
            child: ListTile(
              leading: Icon(item.icon),
              title: Text(
                item.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(item.subtitle),
            ),
          ),
          const SizedBox(height: 12),
          BorderBox(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                item.details,
                style: const TextStyle(fontSize: 15, height: 1.4),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 220,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Назад'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
