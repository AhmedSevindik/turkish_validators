# Turkish Validators

A lightweight Flutter package for Turkish-specific validation and formatting. It provides local, synchronous validation for identification numbers, IBANs, mobile phone numbers, and Turkish lira amounts.

> **Scope:** These validators check syntax and checksums only. They do not verify identity, account ownership, account existence, or whether a phone number is assigned.

## Features

| API | Purpose |
| --- | --- |
| `TcKimlik` | 11-digit identification number and checksum validation |
| `TurkishIban` | Turkish IBAN syntax, MOD-97 checksum and grouping |
| `TurkishPhone` | Mobile number syntax and formatting |
| `TurkishLira` | Turkish currency formatting and strict numeric parsing |

## Installation

Requires Flutter and Dart 3. Install directly from this repository:

```yaml
dependencies:
  turkish_validators:
    git:
      url: https://github.com/AhmedSevindik/turkish_validators.git
      ref: main
```

Run `flutter pub get`.

## Usage

```dart
import 'package:turkish_validators/turkish_validators.dart';

// Check a number without sending data to an external service.
final validId = TcKimlik.validate('12345678901'); // false

final isMobile = TurkishPhone.validate('0532 123 45 67'); // true
final phone = TurkishPhone.format('+905321234567'); // 0532 123 45 67

final formatted = TurkishLira.format(1250.5); // ₺1.250,50
final whole = TurkishLira.format(1250, decimals: 0); // ₺1.250
final parsed = TurkishLira.parse('₺1.250,50'); // 1250.5
final invalid = TurkishLira.parse('12.34,56'); // null
```

### Flutter form validation

```dart
TextFormField(validator: TcKimlik.formValidator);
TextFormField(validator: TurkishIban.formValidator);
TextFormField(validator: TurkishPhone.formValidator);
```

### Behavior

- Phone validation accepts local numbers starting with 5, with no prefix or exactly one supported prefix (`0`, `90`, `+90`). Invalid input is returned unchanged by the phone formatter.
- IBAN formatting groups characters for display; call `TurkishIban.validate` separately.
- Currency parsing accepts Turkish thousands grouping and decimal commas, with an optional leading sign and lira symbol. Malformed or non-finite input returns `null`.
- Currency formatting accepts finite amounts with absolute value below 1e21 and 0–20 decimal places.
- Currency values use Dart numeric types, not arbitrary-precision decimal arithmetic. For financial ledgers, use a suitable decimal or integer minor-unit representation.

## Development

```bash
git clone https://github.com/AhmedSevindik/turkish_validators.git
cd turkish_validators
flutter pub get
flutter analyze
flutter test
```

The test suite covers valid fixtures, invalid syntax, checksum errors, formatting, form validators and currency edge cases.

## License

MIT — see [LICENSE](LICENSE).

## Türkçe

Türkiye'ye özel yerel doğrulama ve formatlama paketi. Kimlik numarası, IBAN, mobil telefon ve Türk Lirası değerleri için kullanılır. Doğrulama gerçek kişi, banka hesabı veya telefon hattının varlığını teyit etmez; yalnızca biçim ve kontrol basamaklarını denetler.
