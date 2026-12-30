<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=webmotors-scraper"><img src="images/banner.png" alt="Webmotors Scraper API by Piloterr – scrape Webmotors data as JSON" width="100%"></a>
</p>

# Webmotors Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=webmotors-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Webmotors Scraper API** lets you extract public data from Webmotors as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Webmotors Ad API** — Read one Webmotors used-car ad from its URL: price, year, mileage, fuel, transmission, location and seller.
- **Webmotors Search API** — Search used cars on Webmotors in Brazil by make and model or listing URL: price, year, photo and the next page link.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Webmotors Ad API](#webmotors-ad-api) | `/v2/webmotors/ad` | 200 | Read one Webmotors used-car ad from its URL |
| [Webmotors Search API](#webmotors-search-api) | `/v2/webmotors/search` | 100 | Search used cars on Webmotors in Brazil by make and model or listing URL |

## Table of contents

- [How it works](#how-it-works)
- [Webmotors Ad API](#webmotors-ad-api)
- [Webmotors Search API](#webmotors-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=webmotors-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Webmotors Ad API

Read one Webmotors used-car ad from its URL: price, year, mileage, fuel, transmission, location and seller.

`GET | POST https://api.piloterr.com/v2/webmotors/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Webmotors ad URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/webmotors/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.webmotors.com.br/comprar/audi/q5/20-45-tfsi-gasolina-s-line-black-quattro-s-tronic/4-portas/2024/82104020",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type WebmotorsAd = {
  id?: string;
  url?: string;
  body?: string;
  fuel?: string;
  make?: string;
  name?: string;
  trim?: string;
  year?: number;
  color?: string;
  doors?: number;
  image?: string;
  model?: string;
  price?: number;
  mileage?: number;
  currency?: string;
  location?: string;
  seller_name?: string;
  transmission?: string;
  price_display?: string;
  mileage_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.webmotors.com.br/comprar/audi/q5/20-45-tfsi-gasolina-s-line-black-quattro-s-tronic/4-portas/2024/82104020",
});

const response = await fetch(`https://api.piloterr.com/v2/webmotors/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as WebmotorsAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/webmotors/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.webmotors.com.br/comprar/audi/q5/20-45-tfsi-gasolina-s-line-black-quattro-s-tronic/4-portas/2024/82104020"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "82104020",
  "url": "https://www.webmotors.com.br/comprar/audi/q5/20-45-tfsi-gasolina-s-line-black-quattro-s-tronic/4-portas/2024/82104020",
  "body": "Utilitário esportivo",
  "fuel": "Gasolina",
  "make": "AUDI",
  "name": "AUDI Q5 2.0 45 TFSI GASOLINA S LINE BLACK QUATTRO S TRONIC",
  "trim": "2.0 45 TFSI GASOLINA S LINE BLACK QUATTRO S TRONIC",
  "year": 2024,
  "color": "Branco",
  "doors": 4,
  "image": "https://image.webmotors.com.br/_fotos/anunciousados/gigante/2026/202611/20261110/audi-q5-2.0-45-tfsi-gasolina-s-line-black-quattro-s-tron…",
  "model": "Q5",
  "price": 249900,
  "mileage": 33000,
  "currency": "BRL",
  "location": "Campinas, SP",
  "seller_name": "example",
  "transmission": "Automática",
  "price_display": "R$ 249.900",
  "mileage_display": "33.000 km"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad id. |
| `url` | string | Ad URL. |
| `body` | string | Body type. |
| `fuel` | string | Fuel type. |
| `make` | string | Car make. |
| `name` | string | Ad title. |
| `trim` | string | Version of the model. |
| `year` | integer | Model year. |
| `color` | string | Colour. |
| `doors` | integer | Number of doors. |
| `image` | string | Main photo URL. |
| `model` | string | Car model. |
| `price` | integer | Asking price. |
| `mileage` | integer | Mileage in kilometres. |
| `currency` | string | Currency code. |
| `location` | string | City and state. |
| `seller_name` | string | Seller name. |
| `transmission` | string | Transmission type. |
| `price_display` | string | Price with its label. |
| `mileage_display` | string | Mileage with its unit. |

## Webmotors Search API

Search used cars on Webmotors in Brazil by make and model or listing URL: price, year, photo and the next page link.

`GET | POST https://api.piloterr.com/v2/webmotors/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A make, a make and a model, or a Webmotors listing URL. A model alone or an unknown make returns 404. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/webmotors/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "honda civic",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type WebmotorsSearch = {
  results?: {
    id?: string;
    url?: string;
    make?: string;
    name?: string;
    year?: number;
    doors?: number;
    image?: string;
    model?: string;
    price?: number;
    currency?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "honda civic",
});

const response = await fetch(`https://api.piloterr.com/v2/webmotors/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as WebmotorsSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/webmotors/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "honda civic"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "83401233",
      "url": "https://www.webmotors.com.br/comprar/mini/countryman/6645-kw-eletrico-se-exclusive-all4/4-portas/2024-2025/83401233",
      "make": "Mini",
      "name": "MINI COUNTRYMAN 66,45 KW ELÉTRICO SE EXCLUSIVE ALL4",
      "year": 2025,
      "doors": 4,
      "image": "https://image.webmotors.com.br/_fotos/anunciousados/gigante/2026/202612/20261228/mini-countryman-6645-kw-eletrico-se-exclusive-all4-wmima…",
      "model": "Countryman",
      "price": 259990,
      "currency": "BRL",
      "price_display": "R$ 259.990"
    },
    {
      "id": "83401502",
      "url": "https://www.webmotors.com.br/comprar/land-rover/range-rover-evoque/20-p250-flex-se-awd-automatico/4-portas/2023/83401502",
      "make": "Land Rover",
      "name": "LAND ROVER RANGE ROVER EVOQUE 2.0 P250 FLEX SE AWD AUTOMÁTICO",
      "year": 2023,
      "doors": 4,
      "image": "https://image.webmotors.com.br/_fotos/anunciousados/gigante/2026/202612/20261228/land-rover-range-rover-evoque-2.0-p250-flex-se-awd-autom…",
      "model": "Range Rover Evoque",
      "price": 219990,
      "currency": "BRL",
      "price_display": "R$ 219.990"
    }
  ],
  "pagination": {
    "next": "https://www.webmotors.com.br/carros-usados/estoque?page=2",
    "page": 1,
    "per_page": 24,
    "total_pages": null,
    "total_results": 271699
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Cars of the page: id, name, url, price, price_display, currency, year, doors, make, model and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].make` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].doors` | integer |  |
| `results[].image` | string |  |
| `results[].model` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results (null from page 2), total_pages (null) and next, the URL of the following page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Webmotors plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=webmotors-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Webmotors?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/webmotors/ad` **200**, `/v2/webmotors/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=webmotors-scraper) for plans.

### What data does the Webmotors API return?

Each endpoint returns structured JSON: **Webmotors Ad** — `id`, `url`, `body`, `fuel`, `make`, `name`; **Webmotors Search** — `results[]`, `results[].id`, `results[].url`, `results[].make`, `results[].name`, `results[].year`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=webmotors-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=webmotors-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=webmotors-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=webmotors-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Webmotors is a trademark of its respective owner. This repository is not affiliated with or endorsed by Webmotors. Examples are released under the MIT license.</sub>
