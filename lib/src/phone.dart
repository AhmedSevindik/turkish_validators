/// Validates and formats Turkish mobile phone number strings.
class TurkishPhone {
  TurkishPhone._();

  /// Returns a ten-digit local mobile number, or null for invalid input.
  static String? _normalize(String value) {
    final clean = value.replaceAll(RegExp(r'[\s\-()]'), '');
    final match =
        RegExp(r'^(?:\+90|90|0)?(5[0-9]{9})$').firstMatch(clean);
    return match?.group(1);
  }

  /// Checks the syntax of a Turkish mobile number.
  ///
  /// Supported prefixes: 0, +90, 90, or no prefix.
  /// This does not establish that a number is assigned or reachable.
  static bool validate(String value) => _normalize(value) != null;

  /// Formats a valid mobile number as 05XX XXX XX XX.
  ///
  /// Invalid input is returned unchanged.
  static String format(String value) {
    final n = _normalize(value);
    if (n == null) return value;
    return '0${n.substring(0, 3)} ${n.substring(3, 6)} '
        '${n.substring(6, 8)} ${n.substring(8)}';
  }

  /// A validator for Flutter text form fields.
  static String? formValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Telefon numarası boş olamaz';
    }
    if (!validate(value)) return 'Geçersiz telefon numarası';
    return null;
  }
}
