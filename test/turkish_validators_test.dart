import 'package:flutter_test/flutter_test.dart';
import 'package:turkish_validators/turkish_validators.dart';

void main() {
  group('TcKimlik', () {
    test('accepts a checksum-valid fixture', () {
      expect(TcKimlik.validate('10000000146'), isTrue);
      expect(TcKimlik.validate(' 10000000146 '), isTrue);
    });
    test('rejects an invalid checksum', () {
      expect(TcKimlik.validate('10000000147'), isFalse);
      expect(TcKimlik.validate('12345678901'), isFalse);
    });
    test('rejects leading zero, letters and wrong length', () {
      for (final input in ['01234567890', 'abc12345678', '', '1234567890']) {
        expect(TcKimlik.validate(input), isFalse, reason: input);
      }
    });
    test('form validator distinguishes valid and invalid input', () {
      expect(TcKimlik.formValidator(null), isNotNull);
      expect(TcKimlik.formValidator(''), isNotNull);
      expect(TcKimlik.formValidator('12345678901'), isNotNull);
      expect(TcKimlik.formValidator('10000000146'), isNull);
    });
  });

  group('TurkishIban', () {
    const iban = 'TR330006100519786457841326';
    const formatted = 'TR33 0006 1005 1978 6457 8413 26';

    test('accepts checksum-valid compact and spaced fixtures', () {
      expect(TurkishIban.validate(iban), isTrue);
      expect(TurkishIban.validate(formatted.toLowerCase()), isTrue);
    });
    test('rejects altered checksum and invalid lengths', () {
      for (final input in [
        'TR340006100519786457841326',
        'GB330006100519786457841326',
        'TR33000610051978645784132',
        'TR33000610051978645784132A',
        '',
      ]) {
        expect(TurkishIban.validate(input), isFalse, reason: input);
      }
    });
    test('formatting is idempotent', () {
      expect(TurkishIban.format(iban), formatted);
      expect(TurkishIban.format(formatted), formatted);
    });
    test('form validator handles valid and invalid input', () {
      expect(TurkishIban.formValidator(null), isNotNull);
      expect(TurkishIban.formValidator(''), isNotNull);
      expect(TurkishIban.formValidator('TR1234'), isNotNull);
      expect(TurkishIban.formValidator(formatted), isNull);
    });
  });

  group('TurkishPhone', () {
    test('accepts supported local and international formats', () {
      for (final input in [
        '05321234567',
        '5321234567',
        '+905321234567',
        '905321234567',
        '+90 (532) 123-45-67',
      ]) {
        expect(TurkishPhone.validate(input), isTrue, reason: input);
        expect(TurkishPhone.format(input), '0532 123 45 67');
      }
    });
    test('rejects malformed numbers and double prefixes', () {
      for (final input in [
        '',
        '1234567890',
        '532123456',
        '53212345678',
        '5a21234567',
        '+9005321234567',
        '005321234567',
      ]) {
        expect(TurkishPhone.validate(input), isFalse, reason: input);
        expect(TurkishPhone.format(input), input);
      }
    });
    test('formatting is idempotent', () {
      expect(TurkishPhone.format('0532 123 45 67'), '0532 123 45 67');
    });
    test('form validator handles whitespace and invalid data', () {
      expect(TurkishPhone.formValidator(null), isNotNull);
      expect(TurkishPhone.formValidator('  '), isNotNull);
      expect(TurkishPhone.formValidator('123'), isNotNull);
      expect(TurkishPhone.formValidator('05321234567'), isNull);
    });
  });

  group('TurkishLira', () {
    test('formats grouped amounts with default decimals', () {
      expect(TurkishLira.format(1250.5), '₺1.250,50');
      expect(TurkishLira.format(0), '₺0,00');
      expect(TurkishLira.format(1234567.89), '₺1.234.567,89');
    });
    test('handles zero decimals, negative amounts and optional symbol', () {
      expect(TurkishLira.format(1250, decimals: 0), '₺1.250');
      expect(TurkishLira.format(-1250.5), '-₺1.250,50');
      expect(TurkishLira.format(1250.5, showSymbol: false), '1.250,50');
    });
    test('rejects non-finite, out-of-range and invalid precision', () {
      for (final input in [double.nan, double.infinity, 1e21]) {
        expect(() => TurkishLira.format(input), throwsArgumentError);
      }
      expect(() => TurkishLira.format(1, decimals: -1), throwsRangeError);
      expect(() => TurkishLira.format(1, decimals: 21), throwsRangeError);
    });
    test('parses valid Turkish amounts', () {
      expect(TurkishLira.parse('₺1.250,50'), 1250.5);
      expect(TurkishLira.parse('-₺1.250,50'), -1250.5);
      expect(TurkishLira.parse('1250'), 1250);
      expect(TurkishLira.parse('  ₺ 1.250,50  '), 1250.5);
      expect(TurkishLira.parse('0,25'), 0.25);
    });
    test('rejects malformed or non-finite strings', () {
      for (final input in [
        '',
        'NaN',
        'Infinity',
        '1.25',
        '12.34,56',
        '1,2,3',
        '1e3',
        '₺₺100',
        '1.234.',
        '1,',
      ]) {
        expect(TurkishLira.parse(input), isNull, reason: input);
      }
    });
    test('round-trips formatted amounts at supported precision', () {
      for (final amount in [0.0, 0.25, 12.5, -1250.5, 1234567.89]) {
        expect(TurkishLira.parse(TurkishLira.format(amount)),
            closeTo(amount, 0.000001));
      }
    });
  });
}
