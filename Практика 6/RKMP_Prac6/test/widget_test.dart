import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac2/main.dart';

void main() {
  testWidgets('заставка, вход и переход на главную', (tester) async {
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

    expect(find.text('Android'), findsOneWidget);
    expect(find.text('Главная'), findsOneWidget);

    await tester.tap(find.text('Открытая платформа'));
    await tester.pumpAndSettle();
    expect(find.text('Детали'), findsOneWidget);
  });
}
