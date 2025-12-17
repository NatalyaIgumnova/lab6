import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab6/main.dart';

void main() {
  testWidgets('SpaceX app initializes without errors',
      (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const SpaceXApp());

    // Verify the app renders without errors
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('App shows correct title', (WidgetTester tester) async {
    await tester.pumpWidget(const SpaceXApp());

    // Find the AppBar and check title
    final appBarFinder = find.byType(AppBar);
    expect(appBarFinder, findsOneWidget);

    // Alternative way to check title
    expect(find.text('SpaceX Launches'), findsOneWidget);
  });
}