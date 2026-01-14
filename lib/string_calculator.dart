class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    String delimiter = r'[,\n]';
    String numbersToProcess = numbers;

    if (numbers.startsWith('//')) {
      final delimiterEndIndex = numbers.indexOf('\n');
      var customDelimiter = numbers.substring(2, delimiterEndIndex);

      // Check if delimiter is in bracket notation: [delimiter] or multiple [delim1][delim2]
      if (customDelimiter.startsWith('[') && customDelimiter.endsWith(']')) {
        // Extract all delimiters from brackets
        final delimiterPattern = RegExp(r'\[([^\]]+)\]');
        final matches = delimiterPattern.allMatches(customDelimiter);
        final delimiters = matches.map((m) => RegExp.escape(m.group(1)!)).toList();

        // Join delimiters with OR (|) for alternation
        delimiter = delimiters.join('|');
      } else {
        delimiter = RegExp.escape(customDelimiter);
      }
      numbersToProcess = numbers.substring(delimiterEndIndex + 1);
    }

    final parts = numbersToProcess.split(RegExp(delimiter));
    final negatives = <int>[];
    int sum = 0;

    for (final part in parts) {
      // Skip empty parts (from consecutive delimiters)
      if (part.isEmpty) continue;
      
      final num = int.parse(part.trim());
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
