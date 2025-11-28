import 'package:flutter_test/flutter_test.dart';
import 'package:testing_lab/counter_app.dart'; 
import 'package:flutter/material.dart';

void main() {
  testWidgets('Counter starts at 0 and increments to 1 when button tapped', (WidgetTester tester) async {
    // Arrange: pump the widget
    await tester.pumpWidget(const CounterApp());

    // Act & Assert: initial value is '0'
    expect(find.text('0'), findsOneWidget);
    expect(find.byKey(const Key('counterText')), findsOneWidget);

    // Act: tap the button
    await tester.tap(find.byKey(const Key('incrementButton')));
    await tester.pump(); // rebuild after tap

    // Assert: value updated to '1'
    expect(find.text('1'), findsOneWidget);
  });
}
