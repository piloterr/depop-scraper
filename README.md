<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=depop-scraper"><img src="images/banner.png" alt="Depop Scraper API by Piloterr – scrape Depop data as JSON" width="100%"></a>
</p>

# Depop Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=depop-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Depop Scraper API** lets you extract public data from Depop as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Depop Product API** — Get one Depop listing from its URL or slug: title, price, brand, condition, availability, photo and seller.
- **Depop Search API** — Search Depop second-hand fashion listings by keyword or search URL and get titles, prices, images and links as JSON.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Depop Product API](#depop-product-api) | `/v2/depop/product` | 100 | Get one Depop listing from its URL or slug |
| [Depop Search API](#depop-search-api) | `/v2/depop/search` | 100 | Search Depop second-hand fashion listings by keyword or search URL and get titles, prices, images and links as JSON. |

## Table of contents

- [How it works](#how-it-works)
- [Depop Product API](#depop-product-api)
- [Depop Search API](#depop-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=depop-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Depop Product API

Get one Depop listing from its URL or slug: title, price, brand, condition, availability, photo and seller.

`GET | POST https://api.piloterr.com/v2/depop/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a depop.com listing, its /products/ path or its slug. |
| `return_page_source` | boolean | — | Set to true to get the page HTML in a result field instead of the parsed listing. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/depop/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.depop.com/products/anfuw-nike-dunk-low-panda-sneakers-af6e/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DepopProduct = {
  url?: string;
  slug?: string;
  brand?: string;
  image?: string;
  price?: number;
  title?: string;
  seller?: string;
  currency?: string;
  in_stock?: boolean;
  condition?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.depop.com/products/anfuw-nike-dunk-low-panda-sneakers-af6e/",
});

const response = await fetch(`https://api.piloterr.com/v2/depop/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DepopProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/depop/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.depop.com/products/anfuw-nike-dunk-low-panda-sneakers-af6e/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.depop.com/products/anfuw-nike-dunk-low-panda-sneakers-af6e/",
  "slug": "anfuw-nike-dunk-low-panda-sneakers-af6e",
  "brand": "Nike",
  "image": "https://media-photos.depop.com/r1/411584071/5532130181_1b83bf407e8448caba8e7822defa07e8/P0.jpg",
  "price": 25,
  "title": "Nike Dunk Low Panda sneakers in black and white #panda #basketball",
  "seller": "example",
  "currency": "EUR",
  "in_stock": true,
  "condition": "Excellent",
  "price_display": "€25.00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | Public URL of the listing. |
| `slug` | string | Identifier of the listing taken from its URL. |
| `brand` | string | Brand of the item, when given. |
| `image` | string | URL of the main photo. |
| `price` | integer | Price of the item, in the listing currency. |
| `title` | string | Title of the listing, as written by the seller. |
| `seller` | string | Depop username of the seller, when shown. |
| `currency` | string | Currency code of the price, such as EUR or USD. |
| `in_stock` | boolean | True when the item is still available. |
| `condition` | string | Condition shown on the listing, when given. |
| `price_display` | string | Price formatted with its currency symbol. |

## Depop Search API

Search Depop second-hand fashion listings by keyword or search URL and get titles, prices, images and links as JSON.

`GET | POST https://api.piloterr.com/v2/depop/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Search words, or a depop.com/search URL. |
| `country` | string | — | Depop location, which sets the currency: au, ca, de, fr, gb, ie, it, nz or us. Default fr. |
| `page` | number | — | Only page 1 is served; any other value returns a 400 error. |
| `return_page_source` | boolean | — | Set to true to get the page HTML in a result field instead of the parsed listings. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/depop/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "levi 501",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DepopSearch = {
  results?: {
    url?: string;
    size?: unknown;
    slug?: string;
    image?: string;
    price?: number;
    title?: string;
    currency?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "levi 501",
});

const response = await fetch(`https://api.piloterr.com/v2/depop/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DepopSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/depop/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "levi 501"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.depop.com/products/justinamcarranzg-levis-501-jeans-medium-07cb/",
      "size": null,
      "slug": "justinamcarranzg-levis-501-jeans-medium-07cb",
      "image": "https://media-photos.depop.com/r1/49318210/5597180773_aed450baffac4b66b7bf337e3eeac548/P0.jpg",
      "price": 6,
      "title": "Levi’s 501 Jeans - medium blue 28x30 #womenslevis #levijeans #501",
      "currency": "USD",
      "price_display": "$6.00"
    },
    {
      "url": "https://www.depop.com/products/hana_islami-levi-501-great-condition-32x30-6457/",
      "size": null,
      "slug": "hana_islami-levi-501-great-condition-32x30-6457",
      "image": "https://media-photos.depop.com/r1/430065854/repop_239461223_4604062962/5602005668_2a58bcf7609e4861ad6bb05280bf9c5b/P0.jpg",
      "price": 19.2,
      "title": "Levi 501 Great condition 32x30 HMU FOR MORE DETAILS",
      "currency": "USD",
      "price_display": "$19.20"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 24,
    "total_pages": null,
    "total_results": 199000
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: title, url, slug, image, price, price_display, currency and size (null when the card does not show a single size). |
| `results[].url` | string |  |
| `results[].size` | null |  |
| `results[].slug` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page (always 1), per_page (listings returned), total_results announced by Depop when shown, total_pages and next (null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Depop plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=depop-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Depop?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/depop/product` **100**, `/v2/depop/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=depop-scraper) for plans.

### What data does the Depop API return?

Each endpoint returns structured JSON: **Depop Product** — `url`, `slug`, `brand`, `image`, `price`, `title`; **Depop Search** — `results[]`, `results[].url`, `results[].size`, `results[].slug`, `results[].image`, `results[].price`.

### How do I paginate Depop results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `country` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=depop-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=depop-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=depop-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=depop-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Depop is a trademark of its respective owner. This repository is not affiliated with or endorsed by Depop. Examples are released under the MIT license.</sub>
