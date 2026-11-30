# Patent Status API - Ruby Gem

Patent Status tells you whether a US patent is in force, expired or lapsed for unpaid maintenance fees, with its estimated expiration date and how it was worked out (filing date, parent applications, term adjustment), the maintenance fees paid and the next one due. Paid plans add the full fee event history. Automated estimate from USPTO data; not legal advice.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_patentstatus'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_patentstatus
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_patentstatus'

# Initialize the client
client = APIVerve::Patentstatus::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({ patent: "6285999" })

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ patent: "6285999" })
  puts response["data"]
rescue APIVerve::Patentstatus::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Patentstatus::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Patentstatus::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/patentstatus?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/patentstatus?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/patentstatus?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
