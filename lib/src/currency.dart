/// Türk Lirası formatlama
class TurkishLira {
  TurkishLira._();

  /// Sayıyı TL formatına çevirir
  /// Örnek: 1250.5 → ₺1.250,50
  static String format(num amount, {bool showSymbol = true, int decimals = 2}) {
    final isNegative = amount < 0;
    final abs = amount.abs();

    final parts = abs.toStringAsFixed(decimals).split('.');
    final intPart = parts[0];
    final decPart = parts.length > 1 ? parts[1] : '00';

    // Binlik ayraç ekle
    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write('.');
      buffer.write(intPart[i]);
    }

    final formatted = '${buffer.toString()},${decPart}';
    final sign = isNegative ? '-' : '';
    final symbol = showSymbol ? '₺' : '';

    return '$sign$symbol$formatted';
  }

  /// String'den TL miktarını parse eder
  /// Örnek: "₺1.250,50" → 1250.50
  static double? parse(String value) {
    try {
      final clean = value
          .replaceAll('₺', '')
          .replaceAll('.', '')
          .replaceAll(',', '.')
          .trim();
      return double.parse(clean);
    } catch (_) {
      return null;
    }
  }
}
