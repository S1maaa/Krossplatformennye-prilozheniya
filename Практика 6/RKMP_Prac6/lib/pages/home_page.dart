import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/feature_item.dart';
import '../routes.dart';
import '../widgets/border_box.dart';
import 'profile_page.dart';

// оболочка с нижней панелью: главная, поиск, профиль
class HomePage extends StatefulWidget {
  const HomePage({super.key});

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
      details:
          'Android основан на открытом исходном коде: производители и разработчики могут менять интерфейс, добавлять функции и собирать собственные сборки. Это учебный экран детализации пункта списка.',
      icon: Icons.android,
      poster: 'assets/images/poster_1.png',
    ),
    FeatureItem(
      title: 'Магазин приложений',
      subtitle: 'Приложения, игры и обновления',
      details:
          'Магазин Google Play даёт доступ к приложениям, играм и обновлениям системы. В учебной версии это просто описание пункта и переход на экран детализации.',
      icon: Icons.shop_outlined,
      poster: 'assets/images/poster_2.png',
    ),
    FeatureItem(
      title: 'Многозадачность',
      subtitle: 'Окна, разделение экрана и фоновые задачи',
      details:
          'Многозадачность позволяет работать с несколькими приложениями одновременно: делить экран, переключаться по недавним задачам и запускать фоновые процессы. Нажатие на карточку открывает этот экран через Navigator.pushNamed.',
      icon: Icons.apps_outlined,
      poster: 'assets/images/poster_3.png',
    ),
    FeatureItem(
      title: 'Уведомления и виджеты',
      subtitle: 'Быстрый доступ к функциям',
      details:
          'Уведомления и виджеты показывают события и дают быстрый доступ к функциям прямо с главного экрана. Карточка открывается поверх главной, кнопка «Назад» вызывает Navigator.pop.',
      icon: Icons.notifications_outlined,
      poster: 'assets/images/poster_4.png',
    ),
  ];

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();
    screens = const [
      CatalogTab(),
      SearchTab(),
      ProfilePage(showBackButton: false),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFFFFF59D),
        indicatorColor: const Color(0xFFC6FF00),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Поиск',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }
}

// вкладка каталога из практики 4 + адаптив
class CatalogTab extends StatelessWidget {
  const CatalogTab({super.key});

  bool get isDesktopOrWeb {
    if (kIsWeb) return true;
    switch (defaultTargetPlatform) {
      case TargetPlatform.windows:
      case TargetPlatform.macOS:
      case TargetPlatform.linux:
        return true;
      default:
        return false;
    }
  }

  void openDetail(BuildContext context, FeatureItem item) {
    Navigator.pushNamed(context, Routes.detail, arguments: item);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final twoColumns = width > 600;
    final vGap = isDesktopOrWeb ? 16.0 : 8.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'МОБИЛЬНЫЕ ОС',
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC6FF00),
        foregroundColor: Colors.black,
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
            SizedBox(height: isDesktopOrWeb ? 20 : 12),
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
            SizedBox(height: isDesktopOrWeb ? 20 : 12),
            SizedBox(
              height: 132,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: HomePage.posters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      HomePage.posters[index],
                      width: 100,
                      height: 132,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: isDesktopOrWeb ? 20 : 12),
            Expanded(
              child: twoColumns
                  ? GridView.builder(
                      itemCount: HomePage.features.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: vGap,
                        childAspectRatio: 2.4,
                      ),
                      itemBuilder: (context, index) {
                        return _featureCard(
                          context,
                          HomePage.features[index],
                        );
                      },
                    )
                  : ListView.separated(
                      itemCount: HomePage.features.length,
                      separatorBuilder: (_, __) => SizedBox(height: vGap),
                      itemBuilder: (context, index) {
                        return _featureCard(
                          context,
                          HomePage.features[index],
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

  Widget _featureCard(BuildContext context, FeatureItem item) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Icon(item.icon, color: const Color(0xFFB71C1C)),
        title: Text(item.title),
        subtitle: Text(item.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => openDetail(context, item),
      ),
    );
  }
}

// вкладка поиска по пунктам каталога
class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final items = HomePage.features.where((item) {
      final q = query.toLowerCase();
      return item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Поиск',
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 22),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFC6FF00),
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Что ищем',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => query = value),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Card(
                    child: ListTile(
                      leading: Icon(item.icon, color: const Color(0xFFB71C1C)),
                      title: Text(item.title),
                      subtitle: Text(item.subtitle),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          Routes.detail,
                          arguments: item,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
