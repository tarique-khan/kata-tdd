class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    final parts = numbers.split(RegExp(r'[,\n]'));
    int sum = 0;
    for (final part in parts) {
      sum += int.parse(part);
    }
    return sum;
  }
}
