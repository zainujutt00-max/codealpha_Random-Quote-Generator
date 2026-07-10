import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:randomquotegenerator/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RandomQuoteApp());

    // Wait for splash screen animations
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });
}
