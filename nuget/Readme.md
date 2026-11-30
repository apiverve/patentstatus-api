Patent Status API
============

Patent Status tells you whether a US patent is in force, expired or lapsed for unpaid maintenance fees, with its estimated expiration date and how it was worked out (filing date, parent applications, term adjustment), the maintenance fees paid and the next one due. Paid plans add the full fee event history. Automated estimate from USPTO data; not legal advice.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.PatentStatus.svg)](https://www.nuget.org/packages/APIVerve.API.PatentStatus)

This is a .NET wrapper for the [Patent Status API](https://apiverve.com/marketplace/patentstatus?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.PatentStatus
```

Using the Package Manager:
```
nuget install APIVerve.API.PatentStatus
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.PatentStatus
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.PatentStatus"
5. Click on the APIVerve.API.PatentStatus package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Patent Status API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.PatentStatus;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentStatusQueryOptions {
            Patent = "6285999"
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Patent Status API documentation is found here: [https://docs.apiverve.com/ref/patentstatus](https://docs.apiverve.com/ref/patentstatus?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Patent Status API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PatentStatus;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentStatusQueryOptions {
            Patent = "6285999"
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.PatentStatus;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentStatusQueryOptions {
            Patent = "6285999"
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PatentStatus;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PatentStatusQueryOptions {
            Patent = "6285999"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PatentStatus;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new PatentStatusQueryOptions {
            Patent = "6285999"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new PatentStatusQueryOptions {
    Patent = "6285999"
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new PatentStatusQueryOptions {
    Patent = "6285999"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new PatentStatusQueryOptions {
    Patent = "6285999"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new PatentStatusQueryOptions {
    Patent = "6285999"
};

using (var apiClient = new PatentStatusAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
