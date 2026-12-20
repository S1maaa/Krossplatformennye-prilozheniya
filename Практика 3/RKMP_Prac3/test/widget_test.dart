import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac2/main.dart';

void main() {
  testWidgets('экран Android и циклическая смена картинок', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('МОБИЛЬНЫЕ ОС'), findsOneWidget);
    expect(find.text('Android'), findsOneWidget);
    expect(find.text('Следующее изображение (1/5)'), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('Следующее изображение (2/5)'), findsOneWidget);

    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();
    expect(find.text('Следующее изображение (3/5)'), findsOneWidget);
  });
}
