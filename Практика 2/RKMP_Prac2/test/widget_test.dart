import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prac2/main.dart';

void main() {
  testWidgets('страница Android отображает макет', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('МОБИЛЬНЫЕ ОС'), findsOneWidget);
    expect(find.text('Android'), findsOneWidget);
    expect(find.text('Деревянко М.А.  ИКБО-67-23'), findsOneWidget);
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
  });
}
