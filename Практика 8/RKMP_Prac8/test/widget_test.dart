import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac2/data/catalog_database.dart';
import 'package:prac2/data/catalog_repository.dart';
import 'package:prac2/di/di.dart';
import 'package:prac2/main.dart';
import 'package:prac2/pages/home/bloc/catalog_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await getIt.reset();
    getIt
      ..registerLazySingleton<AppDatabase>(
        () => AppDatabase.forExecutor(NativeDatabase.memory()),
      )
      ..registerLazySingleton<CatalogRepository>(
        () => CatalogRepository(getIt()),
      )
      ..registerFactory<CatalogBloc>(() => CatalogBloc(getIt()));
  });

  tearDown(() async {
    await getIt<AppDatabase>().close();
    await getIt.reset();
  });

  testWidgets('заставка, вход, каталог из drift и детали', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    expect(find.text('Android'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.textContaining('Добро пожаловать'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'user@mail.ru');
    await tester.enterText(find.byType(TextFormField).at(1), 'Android12+');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();

    expect(find.text('Показать каталог'), findsOneWidget);
    await tester.tap(find.text('Показать каталог'));
    await tester.pumpAndSettle();

    expect(find.text('Открытая платформа'), findsOneWidget);
    await tester.tap(find.text('Открытая платформа'));
    await tester.pumpAndSettle();
    expect(find.text('Детали'), findsOneWidget);
  });
}
