import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac2/main.dart';

void main() {
  testWidgets('валидация входа и переход на Android', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.textContaining('Добро пожаловать'), findsOneWidget);

    await tester.tap(find.text('Войти'));
    await tester.pump();
    expect(find.text('Поле не может быть пустым'), findsWidgets);

    await tester.enterText(find.byType(TextFormField).at(0), 'user@mail.ru');
    await tester.enterText(find.byType(TextFormField).at(1), 'Android12+');
    await tester.tap(find.text('Войти'));
    await tester.pumpAndSettle();

    expect(find.text('Android'), findsOneWidget);
  });
}
