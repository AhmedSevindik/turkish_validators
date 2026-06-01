/// Türk telefon numarası doğrulama ve formatlama
class TurkishPhone {
  TurkishPhone._();

  /// Telefon numarasını normalize eder (sadece rakamlar, başındaki 0 veya +90 kaldırılır)
  static String _normalize(String value) {
    String clean = value.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    if (clean.startsWith('+90')) clean = clean.substring(3);
    if (clean.startsWith('90') && clean.length == 12) clean = clean.substring(2);
    if (clean.startsWith('0')) clean = clean.substring(1);
    return clean;
  }

  /// Türk telefon numarasını doğrular
  /// Geçerli formatlar: 05XX, 5XX (10 rakam), +905XX, 905XX
  static bool validate(String value) {
    final normalized = _normalize(value);
    if (normalized.length != 10) return false;
    if (!normalized.startsWith('5')) return false;
    if (!RegExp(r'^\d{10}$').hasMatch(normalized)) return false;
    return true;
  }

  /// Türk formatına çevirir: 0532 123 45 67
  static String format(String value) {
    final n = _normalize(value);
    if (n.length != 10) return value;
    return '0${n.substring(0, 3)} ${n.substring(3, 6)} ${n.substring(6, 8)} ${n.substring(8)}';
  }

  /// Form validator olarak kullanım için
  static String? formValidator(String? value) {
    if (value == null || value.isEmpty) return 'Telefon numarası boş olamaz';
    if (!validate(value)) return 'Geçersiz telefon numarası';
    return null;
  }
}
