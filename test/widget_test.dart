// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:assingment/main.dart';

void main() {
  testWidgets('Highlight hashtags test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const MaterialApp(home: HighlightHashtagsExample()),
    );

    // Verify that the app shows the highlight hashtags example.
    expect(find.text('Highlight Hashtags'), findsOneWidget);
    // Note: RichText doesn't show as plain text, so we check for presence of the widget
    expect(find.byType(RichText), findsWidgets);
  });
}
