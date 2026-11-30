# Patent Status API - PHP Package

Patent Status tells you whether a US patent is in force, expired or lapsed for unpaid maintenance fees, with its estimated expiration date and how it was worked out (filing date, parent applications, term adjustment), the maintenance fees paid and the next one due. Paid plans add the full fee event history. Automated estimate from USPTO data; not legal advice.

## Installation

Install via Composer:

```bash
composer require apiverve/patentstatus
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Patentstatus\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['patent' => '6285999']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Patentstatus\Client;
use APIVerve\Patentstatus\Exceptions\APIException;
use APIVerve\Patentstatus\Exceptions\ValidationException;

try {
    $response = $client->execute(['patent' => '6285999']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentstatus?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentstatus?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentstatus?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
