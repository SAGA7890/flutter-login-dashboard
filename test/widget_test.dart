import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:login_app/login.dart';

void main() {
  testWidgets('Login page loads correctly', (WidgetTester tester) async {
    // Load LoginPage inside MaterialApp
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginPage(),
      ),
    );

    // Let widgets settle
    await tester.pumpAndSettle();

    // Login text appears (AppBar + Button)
    expect(find.text('Login'), findsWidgets);

    // Email & Password fields
    expect(find.byType(TextFormField), findsNWidgets(2));

    // Login button exists
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
