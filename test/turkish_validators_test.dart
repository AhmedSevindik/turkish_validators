import 'package:flutter_test/flutter_test.dart';
import 'package:turkish_validators/turkish_validators.dart';

void main() {
  group('TcKimlik', () {
    test('geçerli TC doğrulanmalı', () {
      expect(TcKimlik.validate('10000000146'), true);
    });
    test('geçersiz TC reddedilmeli', () {
      expect(TcKimlik.validate('12345678901'), false);
    });
    test('0 ile başlayan TC reddedilmeli', () {
      expect(TcKimlik.validate('01234567890'), false);
    });
  });

  group('TurkishIban', () {
    test('geçerli IBAN doğrulanmalı', () {
      expect(TurkishIban.validate('TR330006100519786457841326'), true);
    });
    test('formatlama çalışmalı', () {
      expect(TurkishIban.format('TR330006100519786457841326'),
          'TR33 0006 1005 1978 6457 8413 26');
    });
  });

  group('TurkishPhone', () {
    test('geçerli telefon doğrulanmalı', () {
      expect(TurkishPhone.validate('05321234567'), true);
      expect(TurkishPhone.validate('+905321234567'), true);
    });
    test('formatlama çalışmalı', () {
      expect(TurkishPhone.format('05321234567'), '0532 123 45 67');
    });
  });

  group('TurkishLira', () {
    test('formatlama çalışmalı', () {
      expect(TurkishLira.format(1250.5), '₺1.250,50');
    });
    test('parse çalışmalı', () {
      expect(TurkishLira.parse('₺1.250,50'), 1250.50);
    });
  });
}
