# Patent Status API

Patent Status tells you whether a US patent is in force, expired or lapsed for unpaid maintenance fees, with its estimated expiration date and how it was worked out (filing date, parent applications, term adjustment), the maintenance fees paid and the next one due. Paid plans add the full fee event history. Automated estimate from USPTO data; not legal advice.

[![npm version](https://img.shields.io/npm/v/@apiverve/patentstatus.svg)](https://www.npmjs.com/package/@apiverve/patentstatus)

This is a JavaScript wrapper for the [Patent Status API](https://apiverve.com/marketplace/patentstatus?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/patentstatus
```

Using yarn:
```shell
yarn add @apiverve/patentstatus
```

---

## Configuration

Before using the Patent Status API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Patent Status API documentation is found here: [https://docs.apiverve.com/ref/patentstatus](https://docs.apiverve.com/ref/patentstatus?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const patentstatusAPI = require('@apiverve/patentstatus');
const api = new patentstatusAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  patent: "6285999"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  patent: "6285999"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  patent: "6285999"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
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

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
