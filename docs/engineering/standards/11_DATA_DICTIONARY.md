# IRYA Data Dictionary

| Field | Value |
|---|---|
| Document ID | DOC-011 |
| Category | Engineering |
| Version | 1.0 |
| Status | Active |
| Owner | Product & Engineering |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | Before Real Retailer Integration |

---

## 1. Purpose

This document defines the business meaning of important IRYA data elements.

It provides a shared vocabulary across:

- Product
- Engineering
- UI/UX
- Backend
- Analytics
- Provider integrations
- Testing

The objective is simple:

> **The same IRYA term should mean the same thing everywhere.**

---

# PART I — DATA PRINCIPLES

## 2. Source Fidelity

Retailer-sourced information should preserve the meaning supplied by the retailer.

If two retailers display different values for the same product, IRYA should not automatically normalize those values merely to make the comparison visually uniform.

Example:

```text
Retailer A MRP → ₹30
Retailer B MRP → ₹35
```

IRYA stores both values against their respective retailer offers.

---

## 3. Missing Data

Missing information must be distinguishable from:

```text
0
false
free
not available
```

For example:

```text
sellingPrice = null
```

means:

> Selling Price is unknown or unavailable.

It does not mean:

> Selling Price is ₹0.

---

## 4. Derived Data

IRYA must distinguish between:

- Source-provided data
- IRYA-normalized data
- IRYA-calculated data
- IRYA-inferred data

Derived values should not silently masquerade as retailer-provided values.

---

## 5. Monetary Precision

Production monetary values should use exact currency representation.

Preferred conceptual representation:

```text
₹26.50
```

as:

```text
2650 paise
```

rather than binary floating-point values.

---

# PART II — PRODUCT

## 6. Product

### Definition

A Product represents a distinct Grocery item that can contain offers from one or more retailers.

Example:

```text
Nandini Toned Milk 500 ml
```

### Conceptual Structure

```text
Product
├── id
├── name
├── brand
├── quantity
├── unit
├── category
├── imageUrl
└── offers[]
```

---

## 7. Product ID

**Name**

```text
productId
```

**Definition**

IRYA's internal identifier for a normalized product.

**Example**

```text
grocery_milk_nandini_toned_500ml
```

**Important**

A retailer's product identifier is not automatically the IRYA Product ID.

---

## 8. Product Name

**Name**

```text
name
```

**Definition**

The customer-readable identity of the product excluding information already represented separately where practical.

**Example**

```text
Toned Milk
```

Presentation may combine this with Brand and Quantity:

```text
Nandini Toned Milk 500 ml
```

---

## 9. Brand

**Name**

```text
brand
```

**Definition**

The commercial brand associated with the product.

Examples:

```text
Nandini
Amul
Heritage
Aashirvaad
Fortune
```

Brand may be unavailable for some commodity or local products.

---

## 10. Quantity

**Name**

```text
quantity
```

**Definition**

Numeric quantity associated with the product.

Examples:

```text
500
1
5
```

Quantity should not contain the unit when stored structurally.

Avoid:

```text
quantity = "500 ml"
```

Prefer:

```text
quantity = 500
unit = ml
```

---

## 11. Unit

**Name**

```text
unit
```

**Definition**

Unit associated with Product Quantity.

Examples:

```text
ml
l
g
kg
piece
pack
```

Units should eventually use standardized internal values.

---

## 12. Display Quantity

**Name**

```text
displayQuantity
```

**Definition**

Customer-readable representation of Quantity and Unit.

Examples:

```text
500 ml
1 L
5 kg
6 pieces
```

This may be generated from structured Quantity and Unit.

---

## 13. Product Display Name

**Name**

```text
displayName
```

**Definition**

Customer-facing compact product identity.

Preferred format:

```text
Brand + Product Name + Display Quantity
```

Example:

```text
Nandini Toned Milk 500 ml
```

Avoid unnecessary brackets around quantity.

---

## 14. Category

**Name**

```text
category
```

**Definition**

Logical Grocery category associated with the product.

Examples:

```text
Milk
Rice
Flour
Bread
Eggs
Cooking Oil
```

Category is useful for:

- Search
- Filtering
- Matching
- Analytics

---

## 15. Product Image URL

**Name**

```text
imageUrl
```

**Definition**

Optional customer-facing image associated with the normalized product.

**Important**

Image rights and permitted usage must be considered before production use.

---

# PART III — RETAILER

## 16. Retailer

### Definition

A Retailer represents a Grocery provider whose offer may appear in IRYA.

Examples may include:

```text
Blinkit
Zepto
BigBasket
JioMart
Swiggy Instamart
```

Actual production support depends on permitted and technically feasible integration.

---

## 17. Retailer ID

**Name**

```text
retailerId
```

**Definition**

Stable IRYA identifier for a retailer.

Example:

```text
blinkit
```

The identifier should remain stable even if the customer-facing retailer name changes.

---

## 18. Retailer Name

**Name**

```text
retailerName
```

**Definition**

Customer-facing retailer name.

Example:

```text
Blinkit
```

---

## 19. Retailer Logo

**Name**

```text
logoUrl
```

**Definition**

Location of the retailer logo used in the customer interface.

Retailer name should remain available as a fallback.

---

# PART IV — RETAILER OFFER

## 20. Retailer Offer

### Definition

A Retailer Offer represents one retailer's current known commercial information for one product in one location.

Conceptually:

```text
Product
   ↓
RetailerOffer
```

Example:

```text
Nandini Toned Milk 500 ml

Retailer: Blinkit
MRP: ₹30
Selling Price: ₹26
Savings: ₹4
Delivery: 10 min
```

---

## 21. Retailer Offer ID

**Name**

```text
offerId
```

**Definition**

IRYA identifier for a particular retailer offer representation.

The exact production identity strategy will be defined when provider integrations are known.

---

## 22. Retailer Product ID

**Name**

```text
retailerProductId
```

**Definition**

Identifier used by the source retailer for its own product listing, where available.

This is provider-specific.

Example:

```text
Retailer A Product ID → ABC123
Retailer B Product ID → 884211
```

These may both map to the same IRYA Product.

---

# PART V — PRICE

## 23. MRP

**Name**

```text
mrp
```

**Business Name**

Maximum Retail Price

**Definition**

The MRP displayed or supplied by the retailer for the relevant offer.

**Important**

MRP is retailer-offer-specific.

Do not assume:

```text
Same Product = Same Displayed MRP
```

Example:

```text
Blinkit MRP → ₹30
JioMart MRP → ₹35
```

Both values may be stored exactly as sourced.

---

## 24. Selling Price

**Name**

```text
sellingPrice
```

**Definition**

The retailer's displayed current selling price for the product for the relevant location and retrieval context.

Example:

```text
₹26
```

This is the primary price used for Grocery price ordering.

---

## 25. Price

The generic term:

```text
price
```

should be avoided in domain models where its meaning is ambiguous.

Prefer:

```text
mrp
sellingPrice
```

This prevents confusion.

---

## 26. Currency

**Name**

```text
currency
```

**Definition**

Currency associated with monetary values.

For initial IRYA Grocery:

```text
INR
```

The architecture should nevertheless avoid assuming that every future IRYA module must permanently use only INR.

---

# PART VI — SAVINGS

## 27. Displayed Savings

**Name**

```text
displayedSavings
```

**Definition**

Savings amount explicitly displayed or supplied by the retailer, where available.

Example:

```text
₹4
```

This is source information.

---

## 28. Calculated Savings

**Name**

```text
calculatedSavings
```

**Definition**

A savings amount calculated by IRYA.

Conceptually:

```text
MRP - Selling Price
```

Example:

```text
₹30 - ₹26 = ₹4
```

This must remain distinguishable from retailer-displayed savings.

---

## 29. Savings Percentage

**Name**

```text
savingsPercentage
```

**Definition**

Percentage savings where explicitly sourced or calculated.

Example:

```text
13%
```

If IRYA calculates this value, that fact should remain distinguishable internally.

---

## 30. MVP Savings Preference

Where retailer-displayed savings are available, the MVP should preserve them as retailer-sourced information.

IRYA should not silently imply independent validation.

---

# PART VII — DELIVERY

## 31. Delivery Time

The generic concept:

```text
deliveryTime
```

represents retailer-provided delivery information.

Examples:

```text
10 min
25 min
Today
Tomorrow
```

However, production modeling should distinguish structured and display representations where possible.

---

## 32. Delivery Display Text

**Name**

```text
deliveryDisplayText
```

**Definition**

Customer-readable delivery information obtained from or based on the retailer response.

Examples:

```text
10 min
Today
Tomorrow
```

---

## 33. Estimated Delivery Minutes

**Name**

```text
estimatedDeliveryMinutes
```

**Definition**

Structured delivery estimate in minutes where the source provides sufficient information.

Example:

```text
10
```

Do not convert:

```text
Today
```

into an invented minute estimate.

---

## 34. Delivery Unknown

If delivery information cannot be determined:

```text
deliveryDisplayText = null
estimatedDeliveryMinutes = null
```

Customer-facing presentation may display:

```text
Delivery unavailable
```

---

# PART VIII — AVAILABILITY

## 35. Availability

**Name**

```text
availability
```

**Definition**

The known availability state of a retailer offer.

Preferred conceptual values:

```text
available
unavailable
unknown
```

---

## 36. Available

Means the source indicates the product can currently be purchased or selected for the relevant context.

---

## 37. Unavailable

Means the source indicates the product cannot currently be purchased for the relevant context.

Possible reasons may include:

- Out of stock
- Not serviceable
- Temporarily unavailable

Where the exact reason is known, it may be represented separately.

---

## 38. Unknown Availability

Means IRYA cannot reliably determine current availability.

Unknown must not automatically be treated as unavailable.

---

# PART IX — LOCATION

## 39. Location Context

### Definition

Location Context represents the customer location against which Grocery information is being compared.

Conceptually:

```text
LocationContext
├── pincode
├── locality
├── city
├── latitude
└── longitude
```

Not every field is required for the MVP.

---

## 40. PIN Code

**Name**

```text
pincode
```

**Definition**

Indian Postal Index Number associated with the customer comparison context.

Example:

```text
560001
```

PIN Code should generally be treated as text rather than numeric arithmetic data.

---

## 41. Locality

**Name**

```text
locality
```

**Definition**

Customer-readable locality or neighbourhood.

Example:

```text
Indiranagar
```

---

## 42. City

**Name**

```text
city
```

**Definition**

Customer-readable city.

Example:

```text
Bengaluru
```

---

## 43. Latitude

**Name**

```text
latitude
```

**Definition**

Geographic latitude where required by future provider integrations.

Not required merely because the field exists.

---

## 44. Longitude

**Name**

```text
longitude
```

**Definition**

Geographic longitude where required by future provider integrations.

---

# PART X — SEARCH

## 45. Search Query

**Name**

```text
query
```

**Definition**

Customer-provided Grocery search input.

Examples:

```text
Milk
Rice Flour
Nandini Milk
```

---

## 46. Normalized Search Query

**Name**

```text
normalizedQuery
```

**Definition**

Internally normalized representation used for search processing.

Potential normalization may include:

- Trimming whitespace
- Case normalization
- Safe character normalization

Normalization must not unnecessarily alter customer intent.

---

## 47. Search Result

**Name**

```text
searchResult
```

**Definition**

The structured Grocery response associated with a customer query and location.

Conceptually:

```text
SearchResult
├── query
├── location
├── products[]
├── providerStatus[]
└── retrievedAt
```

---

# PART XI — PRODUCT MATCHING

## 48. Match

A Match indicates that multiple retailer listings are considered representations of the same underlying IRYA Product.

---

## 49. Match Confidence

**Name**

```text
matchConfidence
```

**Definition**

Internal indication of confidence that retailer listings represent the same product.

The exact representation is not yet fixed.

Possible future representations include:

```text
exact
high
medium
low
```

or a numeric score.

This is an implementation decision for the production matching phase.

---

## 50. Matching Rule

The governing business rule is:

> **When matching confidence is insufficient, keep the listings separate.**

---

## 51. Match Evidence

Potential matching evidence may include:

- Brand
- Product name
- Variant
- Quantity
- Unit
- Pack count
- Category
- EAN
- GTIN
- UPC
- Provider identifiers

No single attribute should automatically be assumed sufficient in every case.

---

# PART XII — PROVIDER

## 52. Provider

A Provider is an external service from which IRYA may obtain comparison information.

For Grocery, Provider and Retailer may often refer to the same organization.

However, the concepts should remain distinguishable.

A future Ride provider is not a Grocery retailer.

---

## 53. Provider ID

**Name**

```text
providerId
```

**Definition**

Stable IRYA identifier for an external provider.

Examples:

```text
blinkit
zepto
ride_provider_x
```

---

## 54. Provider Status

**Name**

```text
providerStatus
```

**Definition**

Operational result of attempting to obtain information from a provider.

Possible conceptual values:

```text
success
partial
timeout
unavailable
error
```

---

# PART XIII — RETRIEVAL AND FRESHNESS

## 55. Retrieved At

**Name**

```text
retrievedAt
```

**Definition**

Timestamp indicating when IRYA obtained the relevant information.

Example conceptual representation:

```text
2026-08-03T10:30:00+05:30
```

Production timestamps should use a consistent standard.

---

## 56. Freshness

Freshness describes how current a piece of retailer information is.

It is not necessarily a single stored field.

It may be determined from:

```text
currentTime - retrievedAt
```

and the relevant data freshness policy.

---

## 57. Stale

**Definition**

Information older than the freshness threshold defined for that type of data.

Different data may eventually have different freshness requirements.

For example:

- Selling Price
- Availability
- Delivery ETA

may require different treatment.

No universal threshold should be invented before provider behaviour is understood.

---

# PART XIV — RETAILER DESTINATION

## 58. Product URL

**Name**

```text
productUrl
```

**Definition**

Destination associated with the retailer offer.

Preferred destination:

```text
Exact Retailer Product
```

---

## 59. Destination Type

**Name**

```text
destinationType
```

**Definition**

Describes what the destination represents.

Potential values:

```text
exactProduct
retailerSearch
retailerHome
```

This prevents fallback destinations from being mistaken for exact product links.

---

## 60. App Deep Link

**Name**

```text
appDeepLink
```

**Definition**

Provider-supported URI intended to open the relevant destination in the retailer's installed application.

Availability depends on provider support.

---

## 61. Web URL

**Name**

```text
webUrl
```

**Definition**

Web-based retailer destination where available.

---

# PART XV — ERROR DATA

## 62. Error Code

**Name**

```text
errorCode
```

**Definition**

Machine-readable IRYA error identifier.

Example:

```text
PROVIDER_TIMEOUT
```

---

## 63. Error Message

**Name**

```text
errorMessage
```

**Definition**

Internal diagnostic description of the error.

This should not automatically be shown directly to customers.

---

## 64. Customer Message

**Name**

```text
customerMessage
```

**Definition**

Safe customer-facing explanation.

Example:

```text
Some retailer information is currently unavailable.
```

---

# PART XVI — SOURCE ATTRIBUTION

## 65. Source

**Name**

```text
source
```

**Definition**

Identifies where information originated.

Potential conceptual values:

```text
retailer
iryaCalculated
iryaInferred
cache
```

A more detailed production provenance model may be introduced later.

---

## 66. Source Provider

**Name**

```text
sourceProvider
```

**Definition**

Identifies the external provider from which the information originated.

Example:

```text
blinkit
```

---

# PART XVII — CURRENT FLUTTER MODEL ALIGNMENT

## 67. Current Product Model

The existing Flutter prototype currently uses:

```text
Product
```

The current model may be simpler than the target domain model.

That is acceptable during prototype development.

---

## 68. Current Retailer Offer Model

The Grocery prototype should now evolve around:

```text
RetailerOffer
```

with fields sufficient to demonstrate:

```text
Retailer
MRP
Selling Price
Savings
Delivery Time
Availability
Product Link
```

The model may evolve as the UI is implemented.

---

## 69. Prototype Versus Production Models

Prototype models do not need to anticipate every future field.

However, their business meaning should remain consistent with this Data Dictionary.

For example, if the prototype uses:

```text
price
```

it should eventually be renamed or clarified as:

```text
sellingPrice
```

because generic `price` is ambiguous.

---

# PART XVIII — FUTURE RIDE DATA

## 70. Ride Data Is Not Defined Here Yet

The future Ride module will require its own domain vocabulary.

Potential concepts include:

```text
RideRequest
Pickup
Destination
RideOffer
Fare
ETA
VehicleType
RideProvider
```

These should be formally defined when Ride discovery begins.

Do not force Ride terminology into Grocery models prematurely.

---

# PART XIX — NAMING RULES

## 71. Use Explicit Names

Prefer:

```text
sellingPrice
```

over:

```text
price
```

Prefer:

```text
retailerProductId
```

over:

```text
externalId
```

Prefer:

```text
deliveryDisplayText
```

over:

```text
time
```

Explicit names reduce interpretation errors.

---

## 72. Avoid UI-Specific Names in Domain Models

Avoid domain fields such as:

```text
greenPriceText
leftColumnValue
subtitle2
```

Domain models should describe business meaning.

Presentation decides how that meaning appears.

---

## 73. Avoid Provider-Specific Names in Shared Models

Avoid:

```text
blinkitPrice
zeptoPrice
bigBasketPrice
```

Prefer:

```text
RetailerOffer
    retailerId
    sellingPrice
```

This allows new retailers without changing the Product structure.

---

# PART XX — NULLABILITY RULES

## 74. Null Means Unknown or Unavailable

For optional values:

```text
null
```

means the value is not currently known or supplied.

Example:

```text
mrp = null
```

does not mean:

```text
mrp = 0
```

---

## 75. Zero Is a Real Value

Where zero is valid, it should represent actual zero.

Example:

```text
displayedSavings = ₹0
```

means the retailer indicates no monetary saving.

It is different from:

```text
displayedSavings = null
```

which means Savings information is unavailable.

---

# PART XXI — BOOLEAN RULES

## 76. Avoid Boolean Where Three States Exist

Do not use:

```text
isAvailable = false
```

when the actual business possibilities are:

```text
Available
Unavailable
Unknown
```

Use an explicit availability state.

This prevents unknown data from being incorrectly interpreted as unavailable.

---

# PART XXII — DATA OWNERSHIP

## 77. Product-Owned Data

IRYA may own normalized concepts such as:

- Internal Product ID
- Normalized Product Name
- Category
- Product Matching
- Internal Search Metadata

---

## 78. Provider-Owned Data

Providers may remain authoritative for sourced information such as:

- Displayed MRP
- Selling Price
- Displayed Savings
- Availability
- Delivery estimate
- Provider Product ID
- Provider destination

subject to the actual integration mechanism.

---

## 79. Customer-Owned Data

Customer-provided information may include:

- Search query
- Selected location
- Future preferences

Customer information should be handled according to applicable privacy requirements.

---

# PART XXIII — MVP MINIMUM DATA SET

## 80. Product Minimum

For useful prototype comparison:

```text
name
brand
quantity
unit
offers
```

---

## 81. Retailer Offer Minimum

For useful prototype comparison:

```text
retailer
sellingPrice
delivery
```

The preferred fuller MVP representation is:

```text
retailer
mrp
sellingPrice
displayedSavings
delivery
availability
productUrl
```

---

## 82. Location Minimum

Current prototype location context may contain:

```text
pincode
locality
city
```

---

# PART XXIV — DATA QUALITY

## 83. Data Quality Dimensions

Production IRYA should eventually evaluate:

```text
Accuracy
Completeness
Freshness
Consistency
Match Confidence
Provider Coverage
```

---

## 84. Accuracy

Does the IRYA value correctly represent the source?

---

## 85. Completeness

Are expected fields present?

---

## 86. Freshness

Is the information recent enough for the customer's decision?

---

## 87. Consistency

Does the internal representation follow IRYA's defined data rules?

Consistency does not mean forcing retailer values to become identical.

---

## 88. Match Quality

Are retailer listings correctly grouped into products?

---

## 89. Provider Coverage

How many relevant supported retailer sources are represented?

Coverage should not be confused with accuracy.

Five incorrect retailer offers are worse than three accurate ones.

---

# PART XXV — EXAMPLE COMPLETE RECORD

## 90. Example

Conceptually:

```text
Product

productId:
grocery_nandini_toned_milk_500ml

brand:
Nandini

name:
Toned Milk

quantity:
500

unit:
ml

displayName:
Nandini Toned Milk 500 ml


Offers:

Offer 1
-------
retailerId:
blinkit

mrp:
₹30

sellingPrice:
₹26

displayedSavings:
₹4

deliveryDisplayText:
10 min

availability:
available

productUrl:
Exact product destination

retrievedAt:
Timestamp


Offer 2
-------
retailerId:
zepto

mrp:
₹30

sellingPrice:
₹27

displayedSavings:
₹3

deliveryDisplayText:
12 min

availability:
available


Offer 3
-------
retailerId:
jiomart

mrp:
₹35

sellingPrice:
₹25

displayedSavings:
₹10

deliveryDisplayText:
30 min

availability:
available
```

The important observation is:

```text
One Product
     ↓
Multiple Retailer Offers
     ↓
Each Offer Preserves Its Own Commercial Data
```

---

# PART XXVI — GOVERNANCE

## 91. Adding a Data Term

When introducing a significant new domain field:

1. Choose an explicit name.
2. Define its business meaning.
3. Identify who owns the value.
4. Define whether it can be missing.
5. Define its unit or format.
6. Define whether it is sourced or calculated.
7. Update this dictionary when the term is important across components.

---

## 92. Changing a Definition

Changing a field's business meaning is more significant than renaming a variable.

Before changing an established definition, review impact on:

- UI
- API
- Backend
- Analytics
- Tests
- Documentation

---

## 93. Final Data Principle

IRYA's data model should make it difficult to accidentally misrepresent information.

A good model should help engineers distinguish:

```text
What the retailer said
```

from:

```text
What IRYA calculated
```

from:

```text
What IRYA does not know
```

That distinction is fundamental to customer trust.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-004 — Product Decisions
- DOC-005 — Decision Log
- DOC-009 — Product Roadmap
- DOC-010 — Technical Architecture
- 08_API_SPECIFICATION.md
- 12_UI_UX_GUIDELINES.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established the initial IRYA Grocery data vocabulary covering products, retailer offers, pricing, savings, delivery, availability, location, search, product matching, provider status, freshness, destinations, provenance, nullability, and data quality |