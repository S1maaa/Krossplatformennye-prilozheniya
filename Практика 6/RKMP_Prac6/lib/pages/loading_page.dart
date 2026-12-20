import 'package:flutter/material.dart';

import '../routes.dart';

// экран заставки: через 4 секунды замена на логин
class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  void initState() {
    super.initState();
    // имитация загрузки настроек
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC6FF00),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Android',
              style: TextStyle(
                fontFamily: 'Pacifico',
                fontSize: 42,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'МОБИЛЬНЫЕ ОС',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 32),
            CircularProgressIndicator(
              color: Colors.red.shade900,
            ),
          ],
        ),
      ),
    );
  }
}
