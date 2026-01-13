# String Calculator TDD Kata

A comprehensive Test-Driven Development (TDD) implementation of the String Calculator kata in Dart, featuring incremental commits demonstrating the Red-Green-Refactor cycle.

## About

This project demonstrates TDD principles by implementing a string calculator with the following capabilities:
- Handle empty strings and single/multiple numbers
- Support multiple delimiter types (comma, newline, custom)
- Multi-character delimiters with bracket notation
- Multiple delimiters in a single expression
- Input validation with detailed exception messages for negative numbers
- Automatic filtering of numbers greater than 1000

**Built with 21 incremental commits** following strict TDD discipline, each commit representing a complete Red-Green-Refactor cycle.

## Features

✅ **Basic Operations**
- Empty string returns 0
- Single number: `"1"` → `1`
- Multiple numbers: `"1,2,3,4"` → `10`

✅ **Flexible Delimiters**
- Default delimiters (comma and newline): `"1,2\n3"` → `6`
- Custom single-character: `"//;\n1;2"` → `3`
- Multi-character with brackets: `"//[***]\n1***2***3"` → `6`
- Multiple delimiters: `"//[*][%]\n1*2%3"` → `6`

✅ **Input Validation**
- Throws exception for negative numbers with detailed message
- Shows all negative numbers in exception: `"1,-2,-3"` → `Exception: negative numbers not allowed -2,-3`

✅ **Smart Filtering**
- Numbers greater than 1000 are ignored: `"2,1001"` → `2`
- 1000 is included: `"1000,2"` → `1002`

## Prerequisites

- Dart SDK 3.0.0 or higher (or use FVM)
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

Using FVM (Flutter Version Manager):
```bash
fvm dart test
```

## Project Structure

```
tdd-kata/
├── lib/
│   └── string_calculator.dart        # Main calculator class
├── test/
│   └── string_calculator_test.dart   # Test suite (12 tests)
├── pubspec.yaml                      # Project dependencies
└── README.md                         # This file
```

## TDD Progress

### Core Requirements
- ✅ Step 1: Empty string returns 0
- ✅ Step 2: Single number
- ✅ Step 3: Two numbers
- ✅ Step 4: Any amount of numbers
- ✅ Step 5: Newline as delimiter
- ✅ Step 6: Custom delimiters
- ✅ Step 7: Negative number exception
- ✅ Step 8: Multiple negative numbers in exception

### Extensions
- ✅ Step 9: Ignore numbers greater than 1000
- ✅ Step 10: Multi-character delimiters with bracket notation
- ✅ Step 11: Multiple delimiters with bracket notation

**Total: 11 features implemented with 21 incremental commits**

## Usage Examples

```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calculator = StringCalculator();

  // Basic usage
  print(calculator.add(""));              // Output: 0
  print(calculator.add("1"));             // Output: 1
  print(calculator.add("1,5"));           // Output: 6

  // Multiple numbers
  print(calculator.add("1,2,3,4"));       // Output: 10

  // Newline as delimiter
  print(calculator.add("1\n2,3"));        // Output: 6

  // Custom delimiter
  print(calculator.add("//;\n1;2"));      // Output: 3

  // Multi-character delimiter
  print(calculator.add("//[***]\n1***2***3")); // Output: 6

  // Multiple delimiters
  print(calculator.add("//[*][%]\n1*2%3")); // Output: 6

  // Numbers > 1000 are ignored
  print(calculator.add("2,1001"));        // Output: 2
  print(calculator.add("1000,1001,2"));   // Output: 1002

  // Negative numbers throw exception
  try {
    calculator.add("1,-2,-3");
  } catch (e) {
    print(e); // Exception: negative numbers not allowed -2,-3
  }
}
```

## Test Results

All 12 tests passing ✅

```
✓ returns 0 for empty string
✓ returns the number for single number
✓ returns sum of two comma-separated numbers
✓ returns sum of any amount of numbers
✓ supports newline as delimiter
✓ supports custom delimiter
✓ throws exception for negative numbers
✓ shows all negative numbers in exception message
✓ ignores numbers greater than 1000
✓ includes 1000 but ignores numbers greater than 1000
✓ supports multi-character delimiter with bracket notation
✓ supports multiple delimiters with bracket notation

+12: All tests passed!
```

## TDD Methodology

This project strictly follows the Test-Driven Development cycle:

1. **RED**: Write a failing test
2. **GREEN**: Write minimal code to make the test pass
3. **REFACTOR**: Improve code while keeping tests green
4. **COMMIT**: Save progress with descriptive message

Each feature was implemented with this cycle, resulting in 21 incremental commits that show the evolution of the codebase.

### Commit History Highlights

```
4126b96 Add: support multiple delimiters with brackets (GREEN)
bbbddbd Add: test for multiple delimiters with brackets (RED)
330471a Add: support multi-character delimiters with brackets (GREEN)
e914555 Add: test for multi-character delimiter with brackets (RED)
4f4e667 Add: ignore numbers greater than 1000 (GREEN)
67b3cfb Add: test for ignoring numbers > 1000 (RED)
...and 15 more commits
```

## Key Learnings

- **Incremental Development**: Small, focused changes are easier to understand and maintain
- **Test-First Approach**: Writing tests first ensures comprehensive coverage
- **Commit Discipline**: Each commit tells a story of the code's evolution
- **Backward Compatibility**: New features don't break existing functionality
- **Regex Mastery**: Proper escaping and alternation for complex delimiter patterns

## License

This is a learning project for demonstrating TDD principles.

## Acknowledgments

Based on the [Incubyte TDD Kata](https://incubyte.co) assessment with additional extensions.