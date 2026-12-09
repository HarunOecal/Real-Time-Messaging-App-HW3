import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:messaging_app/main.dart';

void main() {
  testWidgets('Login page displays correctly', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Live Chat'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Join Chat'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('Username input accepts text', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField), 'Harun');

    expect(find.text('Harun'), findsOneWidget);
  });
}
