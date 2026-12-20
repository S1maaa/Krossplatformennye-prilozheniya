import 'package:flutter/material.dart';

// точка входа
void main() {
  runApp(const MyApp());
}

// корневой виджет без состояния
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // скрыть debug-баннер
      title: 'Мобильные операционные системы',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB71C1C)),
      ),
      home: const MobileOsPage(),
    );
  }
}

// экран с изменяемым состоянием
class MobileOsPage extends StatefulWidget {
  const MobileOsPage({super.key});

  @override
  State<MobileOsPage> createState() => _MobileOsPageState();
}

class _MobileOsPageState extends State<MobileOsPage> {
  // индекс текущей картинки
  int imageIndex = 0;

  static const List<String> posters = [
    'assets/images/poster_1.png',
    'assets/images/poster_2.png',
    'assets/images/poster_3.png',
    'assets/images/poster_4.png',
    'assets/images/poster_5.png',
  ];

  // следующая картинка по кругу
  void nextImage() {
    setState(() {
      imageIndex = (imageIndex + 1) % posters.length;
    });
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
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // название
            const BorderBox(
              height: 72,
              child: Center(
                child: Text(
                  'Android',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // краткое описание
            const BorderBox(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Text(
                    'Android — мобильная операционная система на базе ядра Linux: '
                    'приложения, уведомления, настройки и интеграция с устройствами.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Divider(color: Colors.black54, thickness: 1),
            const SizedBox(height: 16),
            // ряд: картинка и список
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: BorderBox(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Center(
                          // смена картинки по нажатию на неё
                          child: GestureDetector(
                            onTap: nextImage,
                            child: Image.asset(
                              posters[imageIndex],
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: BorderBox(
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('1. Открытая платформа',
                                    style: TextStyle(fontSize: 16)),
                                SizedBox(height: 10),
                                Text('2. Магазин приложений',
                                    style: TextStyle(fontSize: 16)),
                                SizedBox(height: 10),
                                Text('3. Многозадачность',
                                    style: TextStyle(fontSize: 16)),
                                SizedBox(height: 10),
                                Text('4. Уведомления и виджеты',
                                    style: TextStyle(fontSize: 16)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // смена картинки по кнопке
            ElevatedButton(
              onPressed: nextImage,
              child: Text('Следующее изображение (${imageIndex + 1}/5)'),
            ),
            const SizedBox(height: 12),
            // фио и группа
            const Row(
              children: [
                BorderBox(
                  width: 64,
                  height: 64,
                  child: Center(
                    child: Icon(Icons.person_outline, size: 36),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: BorderBox(
                    height: 64,
                    child: Center(
                      child: Text(
                        'Деревянко М.А.  ИКБО-67-23',
                        style: TextStyle(
                          fontSize: 16,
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

// рамка блока макета
class BorderBox extends StatelessWidget {
  const BorderBox({
    super.key,
    required this.child,
    this.height,
    this.width,
  });

  final Widget child;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: child,
    );
  }
}
