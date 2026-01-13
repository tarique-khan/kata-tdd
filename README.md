# String Calculator TDD Kata

A Test-Driven Development (TDD) implementation of the String Calculator kata in Dart.

## About

This project demonstrates TDD principles by implementing a string calculator that can:
- Handle empty strings
- Add single and multiple numbers
- Support different delimiters (comma, newline, custom)
- Validate input and throw exceptions for negative numbers

## Prerequisites

- Dart SDK 3.0.0 or higher
- Git

## Installation

1. Install Dart from [https://dart.dev/get-dart](https://dart.dev/get-dart)

2. Clone this repository:
```bash
git clone <repository-url>
cd tdd-kata
```

3. Install dependencies:
```bash
dart pub get
```

## Running Tests

Run all tests:
```bash
dart test
```

Run tests with verbose output:
```bash
dart test --reporter expanded
```

## Project Structure

```
tdd-kata/
├── lib/
│   └── string_calculator.dart    # Main calculator class
├── test/
│   └── string_calculator_test.dart   # Test suite
├── pubspec.yaml                  # Project dependencies
└── README.md                     # This file
```

## TDD Progress

- [ ] Step 1: Empty string returns 0
- [ ] Step 2: Single number
- [ ] Step 3: Two numbers
- [ ] Step 4: Any amount of numbers
- [ ] Step 5: Newline as delimiter
- [ ] Step 6: Custom delimiters
- [ ] Step 7: Negative number exception
- [ ] Step 8: Multiple negative numbers in exception

## Usage Example

```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calculator = StringCalculator();

  print(calculator.add(""));        // 0
  print(calculator.add("1"));       // 1
  print(calculator.add("1,5"));     // 6
  print(calculator.add("1\n2,3"));  // 6
  print(calculator.add("//;\n1;2")); // 3
}
```

## Test Results

Screenshots and test results will be added as the kata progresses.