import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loyalty_app/main.dart';
import 'package:loyalty_app/home_screen.dart';

void main() {
  testWidgets('Home screen smoke test', (WidgetTester tester) async {
    // We use a fake image provider or just ignore image errors for this smoke test
    await tester.pumpWidget(const LoyaltyApp());

    // Verify that the Home screen is shown.
    expect(find.byType(HomeScreen), findsOneWidget);

    // Verify some text from the design.
    expect(find.text('SAN FRANCISCO, CA'), findsOneWidget);
    expect(find.text('Featured Shops'), findsOneWidget);
    expect(find.text('Nearby & Collecting'), findsOneWidget);
  });
}
