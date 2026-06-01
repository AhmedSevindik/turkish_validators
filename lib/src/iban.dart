/// Türk IBAN doğrulama ve formatlama
class TurkishIban {
  TurkishIban._();

  /// Ham IBAN string'ini doğrular (TR ile başlamalı, 26 karakter)
  static bool validate(String value) {
    final iban = value.replaceAll(' ', '').toUpperCase();

    if (iban.length != 26) return false;
    if (!iban.startsWith('TR')) return false;
    if (!RegExp(r'^TR\d{24}$').hasMatch(iban)) return false;

    // MOD-97 kontrolü
    final rearranged = iban.substring(4) + iban.substring(0, 4);
    final numeric = rearranged.split('').map((c) {
      final code = c.codeUnitAt(0);
      return code >= 65 ? (code - 55).toString() : c;
    }).join();

    BigInt number = BigInt.parse(numeric);
    return number % BigInt.from(97) == BigInt.one;
  }

  /// IBAN'ı okunabilir formata çevirir
  /// TR33 0006 1005 1978 6457 8413 26
  static String format(String value) {
    final clean = value.replaceAll(' ', '').toUpperCase();
    final buffer = StringBuffer();
    for (int i = 0; i < clean.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(clean[i]);
    }
    return buffer.toString();
  }

  /// Form validator olarak kullanım için
  static String? formValidator(String? value) {
    if (value == null || value.isEmpty) return 'IBAN boş olamaz';
    final clean = value.replaceAll(' ', '');
    if (!validate(clean)) return 'Geçersiz IBAN numarası';
    return null;
  }
}
