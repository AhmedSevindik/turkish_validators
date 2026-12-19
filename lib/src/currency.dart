/// Formats and parses Turkish lira amounts.
class TurkishLira {
  TurkishLira._();

  /// Formats a finite amount using Turkish separators.
  ///
  /// [decimals] must be between 0 and 20. Amounts that cannot be
  /// represented using fixed-point notation are rejected.
  static String format(
    num amount, {
    bool showSymbol = true,
    int decimals = 2,
  }) {
    RangeError.checkValueInInterval(decimals, 0, 20, 'decimals');
    if (!amount.isFinite || amount.abs() >= 1e21) {
      throw ArgumentError.value(amount, 'amount', 'Expected a finite amount below 1e21 in absolute value');
    }

    final fixed = amount.abs().toStringAsFixed(decimals);
    final parts = fixed.split('.');
    final digits = parts[0];
    final buffer = StringBuffer();

    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }

    final sign = amount < 0 ? '-' : '';
    final symbol = showSymbol ? '₺' : '';
    final fraction = decimals == 0 ? '' : ',${parts[1]}';
    return '$sign$symbol$buffer$fraction';
  }

  /// Parses a Turkish-formatted amount, or returns null if invalid.
  ///
  /// Accepts a leading sign, optional lira symbol, properly grouped
  /// thousands and an optional decimal comma.
  static double? parse(String value) {
    final input = value.trim();
    final pattern = RegExp(
      r'^([+-]?)₺?\s*([0-9]+|[0-9]{1,3}(?:\.[0-9]{3})+)(?:,([0-9]+))?$',
    );
    final match = pattern.firstMatch(input);
    if (match == null) return null;

    final sign = match.group(1)!;
    final integer = match.group(2)!.replaceAll('.', '');
    final fraction = match.group(3);
    final normalized = fraction == null
        ? '$sign$integer'
        : '$sign$integer.$fraction';
    final parsed = double.tryParse(normalized);
    return parsed != null && parsed.isFinite ? parsed : null;
  }
}
