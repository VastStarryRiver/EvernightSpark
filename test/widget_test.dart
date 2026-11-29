import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:evernightspark/main.dart';

void main() {
  testWidgets('1 + 2 equals 3', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tapKeys(tester, '1+2=');
    expect(displayOf(tester), '3');
  });

  testWidgets('1.5 + 2 equals 3.5', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tapKeys(tester, '1.5+2=');
    expect(displayOf(tester), '3.5');
  });

  testWidgets('long number keeps digits and decimal', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tapKeys(tester, '12345678901234567890.25+0=');
    expect(displayOf(tester), '12345678901234567890.25');
  });
}

Future<void> tapKeys(WidgetTester tester, String keys) async {
  for (final key in keys.split('')) {
    await tester.tap(find.text(key));
    await tester.pump();
  }
}

String? displayOf(WidgetTester tester) {
  return tester.widget<Text>(find.byKey(const Key('calculator-display'))).data;
}
