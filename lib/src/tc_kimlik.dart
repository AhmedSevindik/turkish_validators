/// TC Kimlik Numarası doğrulama
class TcKimlik {
  TcKimlik._();

  /// TC Kimlik No doğrular. Geçerliyse true döner.
  static bool validate(String value) {
    final tc = value.trim();

    if (tc.length != 11) return false;
    if (!RegExp(r'^\d{11}$').hasMatch(tc)) return false;
    if (tc[0] == '0') return false;

    final digits = tc.split('').map(int.parse).toList();

    // 1. kontrol hanesi
    final sumOdd = digits[0] + digits[2] + digits[4] + digits[6] + digits[8];
    final sumEven = digits[1] + digits[3] + digits[5] + digits[7];
    final d10 = (sumOdd * 7 - sumEven) % 10;
    if (d10 != digits[9]) return false;

    // 2. kontrol hanesi
    final total = digits.sublist(0, 10).reduce((a, b) => a + b);
    if (total % 10 != digits[10]) return false;

    return true;
  }

  /// Form validator olarak kullanım için
  /// Örnek: validator: TcKimlik.formValidator
  static String? formValidator(String? value) {
    if (value == null || value.isEmpty) return 'TC Kimlik No boş olamaz';
    if (!validate(value)) return 'Geçersiz TC Kimlik No';
    return null;
  }
}
