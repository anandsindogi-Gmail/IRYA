# IRYA API Specification

| Field | Value |
|---|---|
| Document ID | DOC-008 |
| Category | Engineering |
| Version | 1.0 |
| Status | Draft |
| Owner | Engineering |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | Before Backend Implementation |

---

## 1. Purpose

This document defines the directional API contract between the IRYA customer application and the future IRYA backend.

The API exists to separate:

```text
Customer Application
```

from:

```text
External Provider Integrations
```

The mobile application should consume IRYA's normalized comparison model rather than understand the implementation details of individual retailers.

---

## 2. Current Status

IRYA does not currently require a production backend API.

The Grocery prototype currently uses:

```text
Flutter
    ↓
Local Service / Repository
    ↓
Mock Data
```

The expected production evolution is:

```text
Flutter
    ↓
IRYA API
    ↓
Grocery Service
    ↓
Provider Connectors
    ↓
Retailer Sources
```

Therefore this specification is:

> **Directional, not implementation-final.**

It should evolve after retailer data feasibility is understood.

---

# PART I — API PRINCIPLES

## 3. IRYA API Boundary

The Flutter application should communicate with:

```text
IRYA Backend
```

rather than directly containing production provider credentials or provider-specific integration logic.

---

## 4. Provider Abstraction

The Flutter application should not need to know whether a retailer uses:

- REST API
- GraphQL
- Partner feed
- Affiliate feed
- Commercial integration
- Other permitted mechanism

The backend should translate provider-specific responses into IRYA's domain model.

---

## 5. Source Fidelity

The API must preserve retailer-specific information.

For example:

```text
Blinkit MRP → ₹30
JioMart MRP → ₹35
```

should remain two separate retailer-offer values.

The API must not automatically convert them into one shared MRP.

---

## 6. Partial Success

Comparison APIs should support partial success.

Example:

```text
Blinkit       Success
Zepto         Success
JioMart       Timeout
BigBasket     Success
```

IRYA should still be capable of returning the successful offers.

---

## 7. Missing Data

Missing values should be represented explicitly.

Example:

```json
{
  "deliveryDisplayText": null
}
```

must not be interpreted as:

```text
Immediate Delivery
```

or:

```text
0 Minutes
```

---

## 8. Versioning

Production APIs should use an explicit version strategy.

Directional example:

```text
/api/v1/
```

The exact versioning mechanism should be confirmed during backend implementation.

---

# PART II — BASE API

## 9. Directional Base Path

Conceptually:

```text
/api/v1
```

Example endpoint:

```text
GET /api/v1/grocery/search
```

No production hostname is defined yet.

---

## 10. Transport

Production APIs should use:

```text
HTTPS
```

Unencrypted production transport is not acceptable.

---

## 11. Data Format

Initial API communication is expected to use:

```text
JSON
```

unless implementation requirements later justify another format.

---

# PART III — GROCERY SEARCH API

## 12. Endpoint

Directional endpoint:

```text
GET /api/v1/grocery/search
```

---

## 13. Purpose

Search supported Grocery providers for products matching the customer's need within the supplied location context.

Example customer query:

```text
Milk
```

---

## 14. Request Parameters

Potential request parameters:

| Parameter | Required | Description |
|---|---|---|
| `query` | Yes | Customer Grocery search query |
| `pincode` | Conditional | Delivery PIN code |
| `latitude` | Conditional | Latitude where provider requires precise location |
| `longitude` | Conditional | Longitude where provider requires precise location |
| `locality` | No | Customer-readable locality |
| `city` | No | Customer-readable city |

The final location contract depends on provider requirements.

---

## 15. Example Request

Conceptually:

```text
GET /api/v1/grocery/search?query=milk&pincode=560001
```

This is illustrative only.

---

# PART IV — SEARCH RESPONSE

## 16. Response Structure

Conceptually:

```text
GrocerySearchResponse
├── query
├── location
├── products[]
├── providers[]
└── retrievedAt
```

---

## 17. Example Response

```json
{
  "query": "milk",
  "location": {
    "pincode": "560001",
    "locality": "Example Locality",
    "city": "Bengaluru"
  },
  "products": [
    {
      "productId": "grocery_nandini_toned_milk_500ml",
      "brand": "Nandini",
      "name": "Toned Milk",
      "quantity": 500,
      "unit": "ml",
      "displayName": "Nandini Toned Milk 500 ml",
      "imageUrl": null,
      "offers": [
        {
          "offerId": "offer_001",
          "retailer": {
            "retailerId": "jiomart",
            "retailerName": "JioMart",
            "logoUrl": null
          },
          "mrpMinor": 3500,
          "sellingPriceMinor": 2500,
          "displayedSavingsMinor": 1000,
          "currency": "INR",
          "deliveryDisplayText": "30 min",
          "estimatedDeliveryMinutes": 30,
          "availability": "available",
          "destination": {
            "type": "exactProduct",
            "url": "PROVIDER_DESTINATION"
          },
          "retrievedAt": "2026-08-03T10:30:00+05:30"
        },
        {
          "offerId": "offer_002",
          "retailer": {
            "retailerId": "blinkit",
            "retailerName": "Blinkit",
            "logoUrl": null
          },
          "mrpMinor": 3000,
          "sellingPriceMinor": 2600,
          "displayedSavingsMinor": 400,
          "currency": "INR",
          "deliveryDisplayText": "10 min",
          "estimatedDeliveryMinutes": 10,
          "availability": "available",
          "destination": {
            "type": "exactProduct",
            "url": "PROVIDER_DESTINATION"
          },
          "retrievedAt": "2026-08-03T10:30:01+05:30"
        }
      ]
    }
  ],
  "providers": [
    {
      "providerId": "jiomart",
      "status": "success"
    },
    {
      "providerId": "blinkit",
      "status": "success"
    },
    {
      "providerId": "example_provider",
      "status": "timeout"
    }
  ],
  "retrievedAt": "2026-08-03T10:30:02+05:30"
}
```

---

# PART V — PRODUCT OBJECT

## 18. Product Fields

Potential fields:

| Field | Required | Description |
|---|---|---|
| `productId` | Yes | IRYA normalized Product ID |
| `brand` | No | Product brand |
| `name` | Yes | Product name |
| `quantity` | No | Numeric quantity |
| `unit` | No | Quantity unit |
| `displayName` | Yes | Customer-facing product identity |
| `imageUrl` | No | Product image |
| `offers` | Yes | Retailer offers |

---

## 19. Product Grouping

One Product may contain several retailer offers.

Example:

```text
Nandini Toned Milk 500 ml
        │
        ├── JioMart
        ├── Blinkit
        ├── Zepto
        └── BigBasket
```

The API should not force the mobile application to reconstruct this relationship from unrelated rows where the backend can reliably perform the grouping.

---

# PART VI — RETAILER OFFER OBJECT

## 20. Retailer Offer Fields

Potential fields:

| Field | Required | Description |
|---|---|---|
| `offerId` | Yes | IRYA offer identifier |
| `retailer` | Yes | Retailer identity |
| `mrpMinor` | No | Retailer-displayed MRP |
| `sellingPriceMinor` | No | Current selling price |
| `displayedSavingsMinor` | No | Retailer-displayed savings |
| `currency` | Yes | Currency code |
| `deliveryDisplayText` | No | Retailer delivery text |
| `estimatedDeliveryMinutes` | No | Structured delivery estimate |
| `availability` | Yes | Availability state |
| `destination` | No | Retailer continuation destination |
| `retrievedAt` | Yes | Offer retrieval timestamp |

---

## 21. Monetary Fields

Production API monetary fields should preferably use minor currency units.

Example:

```json
{
  "currency": "INR",
  "sellingPriceMinor": 2650
}
```

means:

```text
₹26.50
```

This avoids floating-point ambiguity.

---

## 22. Retailer-Specific MRP

MRP belongs to:

```text
RetailerOffer
```

not:

```text
Product
```

because retailers may present different MRP values.

---

# PART VII — RETAILER OBJECT

## 23. Retailer Structure

Conceptually:

```json
{
  "retailerId": "blinkit",
  "retailerName": "Blinkit",
  "logoUrl": null
}
```

---

## 24. Retailer ID

`retailerId` should be stable and machine-readable.

Customer-facing code should not use the display name as the primary identifier.

---

# PART VIII — AVAILABILITY

## 25. Availability Values

Initial conceptual values:

```text
available
unavailable
unknown
```

---

## 26. Unknown Is Important

If provider information is insufficient:

```text
unknown
```

should be used rather than falsely reporting:

```text
unavailable
```

---

# PART IX — DELIVERY

## 27. Delivery Representation

Delivery may contain both:

```text
deliveryDisplayText
```

and:

```text
estimatedDeliveryMinutes
```

Example:

```json
{
  "deliveryDisplayText": "10 min",
  "estimatedDeliveryMinutes": 10
}
```

---

## 28. Non-Numeric Delivery

Example:

```json
{
  "deliveryDisplayText": "Today",
  "estimatedDeliveryMinutes": null
}
```

Do not invent a numeric ETA.

---

# PART X — DESTINATION

## 29. Destination Structure

Conceptually:

```json
{
  "type": "exactProduct",
  "url": "PROVIDER_DESTINATION"
}
```

Potential types:

```text
exactProduct
retailerSearch
retailerHome
```

---

## 30. Destination Priority

Preferred:

```text
Exact Product
      ↓
Retailer Search
      ↓
Retailer Home
```

The returned destination type should accurately describe the destination.

---

## 31. App Versus Web Navigation

A future destination object may distinguish:

```text
appDeepLink
webUrl
```

if provider capabilities justify it.

Do not design provider-specific navigation assumptions before integrations are known.

---

# PART XI — PROVIDER STATUS

## 32. Why Provider Status Is Returned

If IRYA returns results from four providers while a fifth failed, the customer application may need to understand that the comparison is incomplete.

Therefore provider status belongs in the response independently from product offers.

---

## 33. Provider Status Structure

Conceptually:

```json
{
  "providerId": "example_provider",
  "status": "timeout"
}
```

Potential statuses:

```text
success
partial
timeout
unavailable
error
```

---

## 34. Customer Presentation

Provider technical status does not need to be displayed literally.

For example:

```text
timeout
```

may contribute to:

```text
Some retailer information is currently unavailable.
```

---

# PART XII — SORTING

## 35. Default Grocery Ordering

The backend may return retailer offers ordered by:

```text
Lowest Valid Selling Price First
```

The client should nevertheless not depend on undocumented ordering.

Ordering behaviour must become part of the final API contract if guaranteed.

---

## 36. Missing Price

An offer with:

```json
{
  "sellingPriceMinor": null
}
```

must not be interpreted as the cheapest offer.

---

## 37. Product Ordering

Products may be ordered by:

```text
Lowest Available Selling Price Across Their Offers
```

for the Grocery MVP.

This behaviour should be explicitly documented if implemented server-side.

---

# PART XIII — SEARCH METADATA

## 38. Query Echo

The API should return the effective query.

Example:

```json
{
  "query": "milk"
}
```

This assists:

- UI state
- Logging
- Debugging
- Analytics

---

## 39. Retrieval Time

The response may contain an overall:

```text
retrievedAt
```

while individual offers retain their own retrieval timestamps.

This distinction is useful when provider responses complete at different times.

---

# PART XIV — ERRORS

## 40. Error Response

A directional error structure:

```json
{
  "error": {
    "code": "INVALID_LOCATION",
    "message": "The supplied location could not be processed."
  }
}
```

---

## 41. Error Code

Error codes should be:

- Stable
- Machine-readable
- Independent of customer-facing wording

Potential examples:

```text
INVALID_QUERY
INVALID_LOCATION
LOCATION_UNSUPPORTED
RATE_LIMITED
SERVICE_UNAVAILABLE
INTERNAL_ERROR
```

---

## 42. Error Message

API error messages should be safe for application consumption.

Sensitive implementation information must not be exposed.

---

# PART XV — HTTP STATUS DIRECTION

## 43. Directional Status Usage

Potential conventional behaviour:

```text
200 → Successful response
400 → Invalid request
401 → Authentication required / invalid
403 → Forbidden
404 → Resource not found
429 → Rate limited
500 → Internal server failure
503 → Service unavailable
```

Final behaviour should be documented during backend implementation.

---

## 44. Partial Provider Failure

Partial provider failure should generally not automatically produce:

```text
500
```

when IRYA can still provide a useful comparison response.

Example:

```text
HTTP 200

providers:
3 success
1 timeout
```

This is a valid comparison result with partial coverage.

---

# PART XVI — AUTHENTICATION

## 45. Current MVP

No production authentication contract is defined yet.

The current prototype does not require production authentication.

---

## 46. Future Authentication

Authentication may become necessary for:

- Customer accounts
- Saved locations
- Search history
- Preferences
- Premium functionality

The authentication architecture should be designed when those requirements are approved.

---

## 47. Provider Credentials

External provider credentials must remain server-side.

They must never be returned to the Flutter application.

---

# PART XVII — LOCATION CONTRACT

## 48. Location Requirements

Different providers may require different location inputs.

Examples:

```text
PIN Code
Latitude / Longitude
Service Area
Store
Delivery Address
```

IRYA's API should shield the mobile application from unnecessary provider-specific location complexity where practical.

---

## 49. Location Precision

IRYA should request only the location precision required to provide the relevant service.

---

# PART XVIII — PAGINATION

## 50. Current Position

Pagination is not required for the initial mock Grocery prototype.

Production search may eventually require:

```text
limit
cursor
nextCursor
```

or another pagination mechanism.

Do not introduce pagination before actual result volume requires it.

---

# PART XIX — FILTERING

## 51. Current Position

The Grocery MVP does not require complex API filtering.

Potential future filters may include:

```text
Brand
Quantity
Availability
Retailer
```

These should be introduced based on actual customer need.

---

# PART XX — SORT PARAMETERS

## 52. Current Position

The initial default is:

```text
Lowest Selling Price First
```

Future API options might include:

```text
price_asc
delivery_asc
```

but these should not be implemented until corresponding customer functionality is approved.

---

# PART XXI — CACHE BEHAVIOUR

## 53. API and Cache

The backend may return cached provider information where permitted and appropriate.

The API should preserve:

```text
retrievedAt
```

so freshness can be understood.

---

## 54. Cache Transparency

If production requirements demand explicit stale-data communication, the API may later include fields such as:

```text
isStale
```

or:

```text
freshnessStatus
```

No exact model is approved yet.

---

# PART XXII — REQUEST IDENTIFICATION

## 55. Request ID

Production responses should consider returning a diagnostic request identifier.

Example:

```text
requestId
```

This can help support and engineering correlate customer failures with backend logs.

---

## 56. Request ID Is Not Customer Identity

A request identifier should identify an API transaction.

It should not unnecessarily encode customer information.

---

# PART XXIII — PERFORMANCE

## 57. API Performance

The comparison API should be optimized for interactive customer use.

However, formal latency targets should be established only after provider behaviour is understood.

---

## 58. Slow Providers

The backend should eventually define:

- Provider timeouts
- Overall search timeout
- Partial-result behaviour
- Cache fallback behaviour

These values should be evidence-based.

---

# PART XXIV — PROVIDER CONNECTOR BOUNDARY

## 59. API Specification Versus Provider Specification

This document defines:

```text
Flutter ↔ IRYA Backend
```

It does not define:

```text
IRYA ↔ Blinkit
IRYA ↔ Zepto
IRYA ↔ JioMart
IRYA ↔ BigBasket
```

Those integrations require separate provider-specific documentation after legitimate access mechanisms are identified.

---

## 60. Provider Connector Example

Conceptually:

```text
Retailer Raw Response
        ↓
Provider Connector
        ↓
IRYA Internal Model
        ↓
Grocery Service
        ↓
IRYA API Response
```

Provider-specific fields should generally not leak through the public IRYA API.

---

# PART XXV — FUTURE PROVIDER DOCUMENTATION

## 61. Provider Integration Documents

When real providers are integrated, create separate technical documents where appropriate.

Conceptually:

```text
providers/
├── blinkit.md
├── zepto.md
├── jiomart.md
└── bigbasket.md
```

These names are illustrative.

Documents should only be created when real integration knowledge exists.

---

## 62. Provider Documentation Should Include

Where applicable:

- Integration type
- Authentication
- Search request
- Location requirements
- Price mapping
- MRP mapping
- Savings mapping
- Delivery mapping
- Availability mapping
- Deep-link behaviour
- Rate limits
- Timeouts
- Errors
- Terms / restrictions
- Known limitations

---

# PART XXVI — FUTURE RIDE API

## 63. Ride Must Have Its Own Domain Contract

Future Ride comparison should not reuse Grocery search merely because both return provider options.

Conceptually:

```text
POST /api/v1/ride/compare
```

may eventually exist.

No Ride API is approved yet.

---

## 64. Ride Request

A future Ride request may contain concepts such as:

```text
pickup
destination
vehicleType
```

---

## 65. Ride Response

A future response may contain:

```text
RideOffer
├── provider
├── fare
├── pickupETA
├── vehicleType
└── destination
```

This remains future discovery material.

---

# PART XXVII — API EVOLUTION

## 66. Compatibility

Once production clients depend on an API contract, changes should avoid unnecessarily breaking older supported application versions.

---

## 67. Additive Changes

Where practical, prefer additive evolution.

Example:

```text
Existing field remains
+
New optional field introduced
```

rather than changing the meaning of an existing field.

---

## 68. Semantic Stability

The meaning of:

```text
sellingPriceMinor
```

should not later silently change from:

```text
Retailer Selling Price
```

to:

```text
IRYA Estimated Final Checkout Cost
```

A different concept requires a different field.

---

# PART XXVIII — SECURITY

## 69. Input Validation

The backend should validate:

- Query
- Location
- Pagination
- Sort options
- Other client inputs

Client input must not be trusted merely because it originates from the IRYA application.

---

## 70. Output Validation

Provider responses should also be validated before becoming IRYA API output.

External provider data is external input.

---

## 71. Secrets

API responses must never expose:

- Provider secrets
- API keys
- Internal credentials
- Private tokens
- Internal infrastructure details

---

# PART XXIX — OBSERVABILITY

## 72. Search Diagnostics

Backend observability should eventually support:

```text
Request ID
Query processing time
Provider latency
Provider success/failure
Normalization errors
Matching errors
Cache behaviour
Response time
```

---

## 73. Customer Privacy

Diagnostic capability should be designed without unnecessarily storing sensitive customer information.

---

# PART XXX — PROTOTYPE ALIGNMENT

## 74. Prototype Contract

Although the current Flutter prototype does not call this API, its internal models should gradually align with the same conceptual structure.

Conceptually:

```text
Current

Flutter
  ↓
ProductSearchService
  ↓
Mock Data
```

should evolve toward:

```text
Flutter
  ↓
Grocery Repository
  ↓
Mock Grocery Repository
```

and eventually:

```text
Flutter
  ↓
Grocery Repository
  ↓
API Grocery Repository
  ↓
IRYA API
```

---

## 75. Why This Matters

If the UI depends on domain concepts rather than mock-data implementation details, replacing:

```text
Mock Data
```

with:

```text
API Data
```

becomes substantially easier.

---

# PART XXXI — MVP CONTRACT SUMMARY

## 76. Minimum Search Request

Conceptually:

```text
Query
+
Location
```

---

## 77. Minimum Useful Search Response

Conceptually:

```text
Products
   ↓
Retailer Offers
      ↓
Retailer
MRP
Selling Price
Savings
Delivery
Availability
Destination
```

---

## 78. Customer-Facing Flow

```text
Customer searches "Milk"
        ↓
Flutter requests Grocery comparison
        ↓
IRYA searches supported sources
        ↓
IRYA normalizes results
        ↓
IRYA groups equivalent products
        ↓
IRYA orders useful results
        ↓
Flutter displays comparison
        ↓
Customer chooses retailer
        ↓
Retailer destination opens
```

---

# PART XXXII — OPEN QUESTIONS

## 79. Questions Requiring Real Integration Evidence

The following should remain unresolved until provider feasibility research:

- Which retailers provide permitted APIs?
- Which retailers provide partner feeds?
- Which require latitude/longitude?
- Which provide delivery ETA?
- Which provide MRP?
- Which provide savings?
- Which support exact product deep links?
- Which require authentication?
- Which impose rate limits?
- How fresh is each source?
- What caching is permitted?
- What commercial agreements are required?

These are not documentation gaps.

They are legitimate discovery questions.

---

# PART XXXIII — IMPLEMENTATION RULE

## 80. Do Not Code Against Imaginary Provider APIs

The existence of this API specification must not be interpreted as evidence that any particular retailer integration is available.

Provider connectors should only be implemented against verified technical and permitted access mechanisms.

---

# PART XXXIV — FINAL API PRINCIPLE

## 81. Principle

The IRYA API should provide the customer application with:

> **A stable, normalized and source-faithful comparison model while isolating the application from provider-specific complexity.**

The Flutter application should care about:

```text
Product
Retailer Offer
Price
Delivery
Availability
Destination
```

not:

```text
How Retailer X happens to expose those values.
```

That complexity belongs behind the IRYA API boundary.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-004 — Product Decisions
- DOC-005 — Decision Log
- DOC-009 — Product Roadmap
- DOC-010 — Technical Architecture
- DOC-011 — Data Dictionary
- DOC-012 — UI / UX Guidelines
- CURRENT_STATUS.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established the directional IRYA API contract for Grocery search, normalized products, retailer offers, provider status, pricing, delivery, availability, destinations, partial success, errors, security, and future provider integration boundaries |