import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:testing_lab/login_screen.dart'; 

void main() {
  testWidgets('Login validation: required fields, invalid email, valid submit enabled', (WidgetTester tester) async {
    // Arrange
    bool submitted = false;
    await tester.pumpWidget(LoginScreen(onSubmit: () => submitted = true));

    final emailField = find.byKey(const Key('emailField'));
    final passField = find.byKey(const Key('passwordField'));
    final submitButton = find.byKey(const Key('submitButton'));

    // Act & Assert: Fields empty -> required errors after pressing submit
    await tester.tap(submitButton);
    await tester.pump(); // show validation messages
    expect(find.text('Email required'), findsOneWidget);
    expect(find.text('Password required'), findsOneWidget);
    expect(submitted, isFalse);

    // Act: enter invalid email
    await tester.enterText(emailField, 'invalid-email');
    await tester.enterText(passField, 'password123');
    await tester.tap(submitButton);
    await tester.pump();
    // Assert: invalid email error shown
    expect(find.text('Invalid email'), findsOneWidget);
    expect(submitted, isFalse);

    // Act: enter valid email
    await tester.enterText(emailField, 'user@example.com');
    // Submit
    await tester.tap(submitButton);
    await tester.pump();
    // Assert: no validation errors and submit callback ran
    expect(find.text('Invalid email'), findsNothing);
    expect(find.text('Email required'), findsNothing);
    expect(find.text('Password required'), findsNothing);
    expect(submitted, isTrue);
  });
}
