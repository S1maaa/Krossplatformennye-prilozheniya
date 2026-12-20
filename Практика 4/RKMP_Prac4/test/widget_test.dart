import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac2/main.dart';

void main() {
  testWidgets('списки Android и snackbar по карточке', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('МОБИЛЬНЫЕ ОС'), findsOneWidget);
    expect(find.text('Android'), findsOneWidget);
    expect(find.byType(ListView), findsNWidgets(2));
    expect(find.byType(Card), findsWidgets);
    expect(find.text('Открытая платформа'), findsOneWidget);

    await tester.tap(find.text('Магазин приложений'));
    await tester.pump();
    expect(find.text('Выбран пункт: Магазин приложений'), findsOneWidget);
  });
}
