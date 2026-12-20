import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/catalog_data.dart';
import '../di/di.dart';
import '../models/feature_item.dart';
import '../routes.dart';
import '../widgets/border_box.dart';
import 'home/bloc/catalog_bloc.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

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
    return BlocProvider(
      create: (_) => getIt<CatalogBloc>(),
      child: Scaffold(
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
      ),
    );
  }
}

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
                itemCount: catalogPosters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      catalogPosters[index],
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
              child: BlocBuilder<CatalogBloc, CatalogState>(
                builder: (context, state) {
                  switch (state) {
                    case CatalogInitial():
                      return Center(
                        child: FilledButton(
                          onPressed: () {
                            context.read<CatalogBloc>().add(
                                  const LoadCatalogEvent(),
                                );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFB71C1C),
                            minimumSize: const Size(220, 48),
                          ),
                          child: const Text('Показать каталог'),
                        ),
                      );
                    case CatalogLoading():
                      return const Center(child: CircularProgressIndicator());
                    case CatalogError(:final message):
                      return Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(message),
                            const SizedBox(height: 12),
                            FilledButton(
                              onPressed: () {
                                context.read<CatalogBloc>().add(
                                      const LoadCatalogEvent(),
                                    );
                              },
                              child: const Text('Повторить'),
                            ),
                          ],
                        ),
                      );
                    case CatalogLoaded(:final items):
                      if (items.isEmpty) {
                        return const Center(child: Text('Список пуст'));
                      }
                      if (twoColumns) {
                        return GridView.builder(
                          itemCount: items.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: vGap,
                            childAspectRatio: 2.4,
                          ),
                          itemBuilder: (context, index) {
                            return _featureCard(context, items[index]);
                          },
                        );
                      }
                      return ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, __) => SizedBox(height: vGap),
                        itemBuilder: (context, index) {
                          return _featureCard(context, items[index]);
                        },
                      );
                  }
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

class SearchTab extends StatefulWidget {
  const SearchTab({super.key});

  @override
  State<SearchTab> createState() => _SearchTabState();
}

class _SearchTabState extends State<SearchTab> {
  String query = '';

  @override
  Widget build(BuildContext context) {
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
              child: BlocBuilder<CatalogBloc, CatalogState>(
                builder: (context, state) {
                  if (state is! CatalogLoaded) {
                    return const Center(
                      child: Text('Сначала загрузите каталог на главной'),
                    );
                  }
                  final items = state.items.where((item) {
                    final q = query.toLowerCase();
                    return item.title.toLowerCase().contains(q) ||
                        item.subtitle.toLowerCase().contains(q);
                  }).toList();
                  return ListView.separated(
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
