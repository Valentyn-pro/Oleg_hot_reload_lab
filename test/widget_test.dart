import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hot_reload_lab/app.dart';

void main() {
  testWidgets('Лічильник збільшується і скидається', (WidgetTester tester) async {
    await tester.pumpWidget(const HotReloadApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });

  testWidgets('Поле введення має початковий текст', (WidgetTester tester) async {
    await tester.pumpWidget(const HotReloadApp());

    expect(find.text('Привіт, Flutter!'), findsOneWidget);
  });
}
