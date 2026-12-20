import 'package:flutter/material.dart';

import '../widgets/border_box.dart';
import 'profile_page.dart';

// пункт вертикального списка
class FeatureItem {
  const FeatureItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;
}

// экран Android из практики 4
class MobileOsPage extends StatelessWidget {
  const MobileOsPage({super.key});

  static const List<String> posters = [
    'assets/images/poster_1.png',
    'assets/images/poster_2.png',
    'assets/images/poster_3.png',
    'assets/images/poster_4.png',
    'assets/images/poster_5.png',
  ];

  static const List<FeatureItem> features = [
    FeatureItem(
      title: 'Открытая платформа',
      subtitle: 'Исходный код и свобода настройки',
      icon: Icons.android,
    ),
    FeatureItem(
      title: 'Магазин приложений',
      subtitle: 'Приложения, игры и обновления',
      icon: Icons.shop_outlined,
    ),
    FeatureItem(
      title: 'Многозадачность',
      subtitle: 'Окна, разделение экрана и фоновые задачи',
      icon: Icons.apps_outlined,
    ),
    FeatureItem(
      title: 'Уведомления и виджеты',
      subtitle: 'Быстрый доступ к функциям',
      icon: Icons.notifications_outlined,
    ),
  ];

  void showNotice(BuildContext context, String title) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Выбран пункт: $title'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFFB71C1C),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'МОБИЛЬНЫЕ ОС',
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC6FF00),
        foregroundColor: Colors.black,
        actions: [
          IconButton(
            tooltip: 'Профиль',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const BorderBox(
              height: 64,
              child: Center(
                child: Text(
                  'Android',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const BorderBox(
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Center(
                  child: Text(
                    'Android — мобильная операционная система на базе ядра Linux: '
                    'приложения, уведомления, настройки и интеграция с устройствами.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 132,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: posters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      posters[index],
                      width: 100,
                      height: 132,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: features.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final item = features[index];
                  return Card(
                    elevation: 2,
                    child: ListTile(
                      leading: Icon(item.icon, color: const Color(0xFFB71C1C)),
                      title: Text(item.title),
                      subtitle: Text(item.subtitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showNotice(context, item.title),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                BorderBox(
                  width: 56,
                  height: 56,
                  child: Center(
                    child: Icon(Icons.person_outline, size: 32),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: BorderBox(
                    height: 56,
                    child: Center(
                      child: Text(
                        'Деревянко М.А.  ИКБО-67-23',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
