import 'package:test/test.dart';
import '../lib/string_calculator.dart';

void main() {
  group('StringCalculator', () {
    late StringCalculator calculator;

    setUp(() {
      calculator = StringCalculator();
    });

    test('returns 0 for empty string', () {
      expect(calculator.add(''), equals(0));
    });

    test('returns the number for single number', () {
      expect(calculator.add('1'), equals(1));
    });

    test('returns sum of two comma-separated numbers', () {
      expect(calculator.add('1,5'), equals(6));
    });

    test('returns sum of any amount of numbers', () {
      expect(calculator.add('1,2,3,4'), equals(10));
    });

    test('supports newline as delimiter', () {
      expect(calculator.add('1\n2,3'), equals(6));
    });

    test('supports custom delimiter', () {
      expect(calculator.add('//;\n1;2'), equals(3));
    });

    test('throws exception for negative numbers', () {
      expect(
        () => calculator.add('1,-2'),
        throwsA(predicate((e) => e.toString().contains('negative numbers not allowed -2'))),
      );
    });

    test('shows all negative numbers in exception message', () {
      expect(
        () => calculator.add('1,-2,-3,4'),
        throwsA(predicate((e) => e.toString().contains('negative numbers not allowed -2,-3'))),
      );
    });

    test('ignores numbers greater than 1000', () {
      expect(calculator.add('2,1001'), equals(2));
    });

    test('includes 1000 but ignores numbers greater than 1000', () {
      expect(calculator.add('1000,1001,2'), equals(1002));
    });

    test('supports multi-character delimiter with bracket notation', () {
      expect(calculator.add('//[***]\n1***2***3'), equals(6));
    });

    test('supports multiple delimiters with bracket notation', () {
      expect(calculator.add('//[*][%]\n1*2%3'), equals(6));
    });

    test('handles consecutive delimiters by skipping empty parts', () {
      expect(calculator.add('1,,2'), equals(3));
    });
  });
}
