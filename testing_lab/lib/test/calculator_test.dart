import 'package:flutter_test/flutter_test.dart';
import 'package:testing_lab/calculator.dart'; 

void main() {
  group('Calculator.add', () {
    test('adds two positive numbers (arrange-act-assert)', () {
      // Arrange
      final calculator = Calculator();
      final a = 2;
      final b = 3;

      // Act
      final result = calculator.add(a, b);

      // Assert
      expect(result, 5);
    });

    test('adds positive and negative number', () {
      final calculator = Calculator();
      expect(calculator.add(5, -2), 3);
    });

    test('adds two negative numbers', () {
      final calculator = Calculator();
      expect(calculator.add(-4, -6), -10);
    });

    test('adds zero and number', () {
      final calculator = Calculator();
      expect(calculator.add(0, 7), 7);
      expect(calculator.add(7, 0), 7);
    });

    test('large numbers', () {
      final calculator = Calculator();
      expect(calculator.add(1000000, 2000000), 3000000);
    });

    test('mixed signs and zero', () {
      final calculator = Calculator();
      expect(calculator.add(0, -5), -5);
    });
  });
}
