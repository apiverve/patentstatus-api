# Patent Status API - Dart/Flutter Client

Patent Status tells you whether a US patent is in force, expired or lapsed for unpaid maintenance fees, with its estimated expiration date and how it was worked out (filing date, parent applications, term adjustment), the maintenance fees paid and the next one due. Paid plans add the full fee event history. Automated estimate from USPTO data; not legal advice.

[![pub package](https://img.shields.io/pub/v/apiverve_patentstatus.svg)](https://pub.dev/packages/apiverve_patentstatus)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Patent Status API](https://apiverve.com/marketplace/patentstatus?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_patentstatus: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_patentstatus/apiverve_patentstatus.dart';

void main() async {
  final client = PatentstatusClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'patent': '6285999'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "patentNumber": "6285999",
    "type": "utility",
    "title": "Method for node ranking in a linked database",
    "grantDate": "2001-09-04",
    "filingDate": "1998-01-09",
    "priorityDate": null,
    "status": "expired",
    "inForce": false,
    "expirationDate": "2018-01-09",
    "expirationBasis": "20 years from the filing date",
    "termAdjustmentDays": 0,
    "terminalDisclaimer": false,
    "maintenanceFeesRequired": true,
    "feesPaid": [
      {
        "feeYear": 4,
        "paidOn": "2005-03-04"
      },
      {
        "feeYear": 8,
        "paidOn": "2009-03-02"
      },
      {
        "feeYear": 12,
        "paidOn": "2013-02-25"
      }
    ],
    "nextFeeDue": null,
    "lapsedOn": null,
    "events": [
      {
        "code": "M1551",
        "date": "2005-03-04",
        "description": "Maintenance fee paid, 4th year"
      },
      {
        "code": "M1552",
        "date": "2009-03-02",
        "description": "Maintenance fee paid, 8th year"
      },
      {
        "code": "M1553",
        "date": "2013-02-25",
        "description": "Maintenance fee paid, 12th year"
      }
    ],
    "dataAsOf": {
      "patents": "2026-11-24",
      "maintenanceFees": "2026-11-23"
    }
  }
}
```

## API Reference

- **API Home:** [Patent Status API](https://apiverve.com/marketplace/patentstatus?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/patentstatus](https://docs.apiverve.com/ref/patentstatus?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
