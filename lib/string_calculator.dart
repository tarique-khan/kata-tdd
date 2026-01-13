class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = r'[,\n]';
    String numbersToProcess = numbers;

    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      final customDelimiter = numbers.substring(2, delimiterEndIndex);
      delimiter = RegExp.escape(customDelimiter);
      numbersToProcess = numbers.substring(delimiterEndIndex + 1);
    }

    final parts = numbersToProcess.split(RegExp(delimiter));
    final negatives = <int>[];
    int sum = 0;

    for (final part in parts) {
      final num = int.parse(part);
      if (num < 0) {
        negatives.add(num);
      }
      if (num <= 1000) {
        sum += num;
      }
    }

    if (negatives.isNotEmpty) {
      throw Exception('negative numbers not allowed ${negatives.join(',')}');
    }

    return sum;
  }
}
