import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models/feature_item.dart';
import 'pages/detail_page.dart';
import 'pages/home/bloc/catalog_bloc.dart';
import 'pages/home_page.dart';
import 'pages/loading_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'routes.dart';

// точка входа
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Мобильные операционные системы',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB71C1C)),
      ),
      initialRoute: Routes.loading,
      routes: {
        Routes.loading: (_) => const LoadingPage(),
        Routes.login: (_) => const LoginPage(),
        Routes.register: (_) => const RegisterPage(),
        Routes.home: (_) => BlocProvider(
          create: (_) => CatalogBloc(),
          child: const HomePage(),
        ),
      },
      onGenerateRoute: (settings) {
        if (settings.name == Routes.detail) {
          final item = settings.arguments as FeatureItem;
          return MaterialPageRoute(
            settings: settings,
            builder: (_) => DetailPage(item: item),
          );
        }
        return null;
      },
    );
  }
}
