class CurrencyFormatter {
  CurrencyFormatter._();

  static String formatRupiah(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer();
    final length = digits.length;

    for (var i = 0; i < length; i++) {
      buffer.write(digits[i]);
      final remaining = length - i - 1;
      if (remaining > 0 && remaining % 3 == 0) {
        buffer.write('.');
      }
    }

    return 'Rp $buffer';
  }
}
