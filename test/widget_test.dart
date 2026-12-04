import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuis1_mola_nanda/main.dart';

void main() {
  testWidgets('Homescreen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreenClone()));
    expect(find.byType(HomeScreenClone), findsOneWidget);
  });
}