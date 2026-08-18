# IRYA Product Decisions

| Field | Value |
|---|---|
| Document ID | DOC-004 |
| Category | Product |
| Version | 1.0 |
| Status | Active |
| Owner | Product |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | Before MVP Beta |

---

## 1. Purpose

This document records the currently approved product decisions for IRYA.

It exists to provide a concise answer to:

> **What have we decided?**

This document contains the current decision state.

It does not contain the complete discussion, alternatives considered, or historical reasoning behind every decision.

Those belong in:

```text
05_DECISION_LOG.md
```

If a decision changes, this document should reflect the new approved position while the Decision Log preserves the history.

---

## 2. Decision Hierarchy

IRYA product decisions should remain consistent with:

1. Founder's Note
2. Product Manifesto
3. Product Requirements Document
4. Architecture Vision
5. Approved Decisions

When conflicts appear, they should be resolved explicitly rather than allowing contradictory documentation to remain active.

---

## 3. Product Positioning

### DEC-0001 — IRYA Is a Comparison Platform

**Decision:** Approved

IRYA is positioned as a comparison platform rather than a single-purpose Grocery application.

Grocery is the first comparison domain.

Potential future domains may include:

- Ride
- Food Delivery
- Pharmacy
- Hotels
- Flights

Future domains are not part of the Grocery MVP.

---

### DEC-0002 — One IRYA Application Direction

**Decision:** Approved

The preferred long-term direction is one IRYA customer application supporting multiple comparison modules.

IRYA should not unnecessarily require customers to install separate applications such as:

```text
IRYA Grocery
IRYA Ride
IRYA Food
```

The exact future navigation mechanism remains open to product validation.

---

### DEC-0003 — Grocery Is the First Validation Domain

**Decision:** Approved

IRYA will validate the comparison-platform hypothesis through Grocery first.

Future comparison modules must not distract from completing and validating Grocery MVP.

---

## 4. Grocery Search

### DEC-0004 — Search Is Need-First

**Decision:** Approved

Grocery search begins with the customer's need.

Examples:

```text
Milk
Rice
Wheat
Rice Flour
Atta
Eggs
Bread
Oil
```

Search is not retailer-first.

Search is not required to be brand-first.

---

### DEC-0005 — Generic Search Must Be Supported

**Decision:** Approved

Customers must be able to search generic grocery terms without specifying a brand.

A customer searching:

```text
Milk
```

should be able to discover relevant milk products across brands.

---

### DEC-0006 — Brand Search Is Also Supported

**Decision:** Approved

Customers may search more specifically when they choose.

Examples:

```text
Nandini Milk
Amul Milk
Aashirvaad Atta
```

Supporting brand-specific search does not change the need-first search philosophy.

---

## 5. Search Result Experience

### DEC-0007 — Comparison Happens Within the Search Journey

**Decision:** Approved

Customers should not need to:

```text
Search
  ↓
Select Product
  ↓
Open Separate Comparison Screen
  ↓
Compare Retailers
```

merely to see retailer comparison information.

The preferred journey is:

```text
Search
  ↓
Matching Products
  ↓
Retailer Offers Visible
  ↓
Customer Compares
```

This reduces unnecessary interaction.

---

### DEC-0008 — Search Results May Contain Multiple Brands

**Decision:** Approved

A generic search such as:

```text
Milk
```

may display products from multiple brands.

Example:

```text
Nandini Toned Milk 500 ml
Amul Taaza Milk 500 ml
Heritage Toned Milk 500 ml
```

The customer is not required to choose a brand before seeing useful comparison information.

---

## 6. Product Representation

### DEC-0009 — Product Identity Should Be Compact

**Decision:** Approved

Product name, brand, and quantity should be presented compactly.

Preferred example:

```text
Nandini Toned Milk 500 ml
```

rather than unnecessarily separating quantity into another row.

---

### DEC-0010 — No Unnecessary Brackets Around Quantity

**Decision:** Approved

Preferred:

```text
Nandini Toned Milk 500 ml
```

Avoid unnecessary presentation such as:

```text
Nandini Toned Milk (500 ml)
```

unless future design requirements provide a specific reason.

---

### DEC-0011 — Avoid Repeating Shared Product Information

**Decision:** Approved

Product-level information should appear once when multiple retailer offers belong to the same product.

Avoid:

```text
Nandini 500 ml — Blinkit
Nandini 500 ml — Zepto
Nandini 500 ml — BigBasket
Nandini 500 ml — JioMart
```

Prefer:

```text
Nandini Toned Milk 500 ml

Blinkit
Zepto
BigBasket
JioMart
```

with retailer-specific information displayed for each retailer.

---

## 7. Product Grouping

### DEC-0012 — Same Product, Multiple Retailer Sources

**Decision:** Approved

When the same underlying product is available from multiple retailers, IRYA should group those retailer offers under the same product where reliable matching is possible.

This is fundamental to the comparison experience.

---

### DEC-0013 — Preserve All Relevant Retailer Sources

**Decision:** Approved

If a product is available through multiple supported retailers, IRYA should aim to show all relevant available sources rather than arbitrarily selecting one.

Example:

```text
Nandini Toned Milk 500 ml

Blinkit
Zepto
BigBasket
JioMart
Swiggy Instamart
```

Actual coverage depends on available and permitted data access.

---

### DEC-0014 — Conservative Product Matching

**Decision:** Approved

IRYA should prioritize correct product matching over aggressive grouping.

When matching confidence is insufficient:

> Keep products separate.

A missing comparison is preferable to a false comparison.

---

## 8. Retailer Information

### DEC-0015 — Retailer Offers Are Source-Specific

**Decision:** Approved

Each retailer offer may independently contain:

- Retailer
- MRP
- Selling Price
- Savings
- Delivery Time
- Availability
- Product Link
- Retrieval Time

Retailer-specific information must remain associated with the relevant retailer.

---

### DEC-0016 — Display Retailer MRP As Sourced

**Decision:** Approved

IRYA will not assume that identical products have identical displayed MRP across retailers.

If retailers display different MRP values, IRYA should preserve those source-specific values where legally and technically available.

IRYA should not silently create a normalized common MRP.

---

### DEC-0017 — Display Selling Price As Sourced

**Decision:** Approved

Selling Price should represent the retailer's displayed selling price for the relevant product and location at the time the information was obtained.

IRYA should not modify the value merely to make comparisons appear more consistent.

---

### DEC-0018 — Preserve Retailer-Displayed Savings

**Decision:** Approved

Where a retailer provides or displays Savings, IRYA should preserve that information as retailer-sourced.

IRYA should not imply that retailer-displayed savings were independently validated unless such validation actually occurred.

---

### DEC-0019 — Delivery Information Is Retailer-Specific

**Decision:** Approved

Delivery information should represent what the retailer provides for the selected location where available.

Examples:

```text
10 min
25 min
Today
Tomorrow
```

IRYA should not invent greater precision.

---

## 9. Location

### DEC-0020 — Comparison Is Location-Aware

**Decision:** Approved

Grocery comparison information must be associated with a customer delivery location.

Location may affect:

- Availability
- MRP
- Selling Price
- Savings
- Delivery Time
- Retailer serviceability

---

### DEC-0021 — Customer Can Change Location

**Decision:** Approved

Customers must be able to change their comparison location.

Changing location may invalidate previously displayed retailer information.

---

### DEC-0022 — PIN Code Is Acceptable for MVP Location Context

**Decision:** Approved

PIN Code may be used as a practical MVP mechanism for establishing customer delivery context.

The architecture should not assume PIN Code will necessarily remain the only future location mechanism.

---

## 10. Sorting

### DEC-0023 — Default Grocery Ordering Is Lowest Selling Price

**Decision:** Approved

The default Grocery comparison ordering prioritizes:

> **Lowest Selling Price**

For grouped products, the lowest available retailer Selling Price may be used to determine product ordering.

---

### DEC-0024 — Retailer Offers Are Price-Ordered

**Decision:** Approved

Within a grouped product, retailer offers should initially be displayed from lowest Selling Price to highest Selling Price where valid price information exists.

---

### DEC-0025 — Lowest Price Is Not a Recommendation

**Decision:** Approved

Price ordering does not mean IRYA is recommending the cheapest retailer.

It is an objective ordering rule.

The customer may choose another retailer because of:

- Brand preference
- Delivery speed
- Retailer preference
- Availability
- Other considerations

---

### DEC-0026 — Future Sorting May Be Added

**Decision:** Approved Direction

Future sorting may include:

- Lowest Price
- Fastest Delivery
- Brand
- Product Name

These options are not required to delay the Grocery MVP.

---

## 11. Recommendations

### DEC-0027 — No Product Recommendations in Grocery MVP

**Decision:** Approved

The Grocery MVP will not provide recommendation labels such as:

```text
Best
Recommended
IRYA Choice
Smart Choice
```

The MVP presents comparison information.

The customer decides.

---

### DEC-0028 — Information Before Intelligence

**Decision:** Approved

IRYA will initially prioritize accurate aggregation and presentation over AI-generated purchasing intelligence.

Features such as:

- AI recommendations
- Price predictions
- Smart substitutions
- Automated purchasing advice

are outside the initial Grocery MVP.

---

## 12. Retailer Identity

### DEC-0029 — Retailer Logos Are Useful

**Decision:** Approved

Retailer logos should be used where appropriate, permitted, and accessible because customers can recognize providers quickly.

Retailer identity must remain understandable if the logo is unavailable.

---

## 13. Retailer Navigation

### DEC-0030 — Retailer Offers Should Be Actionable

**Decision:** Approved

Where technically supported, retailer offers should allow the customer to continue to the relevant retailer.

Preferred destination:

```text
Exact Product Page
```

---

### DEC-0031 — Provider Owns the Transaction

**Decision:** Approved

IRYA Grocery does not perform checkout.

The customer completes the purchase with the selected retailer.

Conceptually:

```text
IRYA Comparison
      ↓
Customer Selection
      ↓
Retailer
      ↓
Purchase
```

---

### DEC-0032 — Deep-Link Fallback Is Permitted

**Decision:** Approved

Where an exact product deep link is unavailable, IRYA may use an appropriate fallback.

Conceptually:

```text
Exact Product
    ↓
Retailer Search
    ↓
Retailer Home
```

The fallback should not be represented as an exact product destination when it is not.

---

## 14. Customer Trust

### DEC-0033 — Do Not Invent Missing Data

**Decision:** Approved

If retailer information is unavailable, IRYA should not invent replacement values.

Prefer:

```text
Price unavailable
```

to an unsupported price estimate.

Prefer:

```text
Delivery unavailable
```

to an invented delivery time.

---

### DEC-0034 — Partial Results Are Better Than Total Failure

**Decision:** Approved

Where practical, failure of one retailer source should not prevent successful retailer information from being shown.

The customer should receive appropriate transparency when comparison coverage is incomplete.

---

### DEC-0035 — Source Fidelity Over Artificial Uniformity

**Decision:** Approved

IRYA should preserve meaningful provider differences even when doing so makes the data visually less uniform.

Comparison exists partly because providers differ.

---

## 15. Commercial Neutrality

### DEC-0036 — Organic Results Must Remain Neutral

**Decision:** Approved

Commercial relationships should not secretly alter organic comparison results.

---

### DEC-0037 — Sponsored Placement Must Be Identifiable

**Decision:** Approved Direction

If sponsored placement is introduced in the future, it must be clearly distinguishable from neutral organic comparison information.

---

## 16. Authentication

### DEC-0038 — Mandatory Account Is Not Required for Initial Comparison

**Decision:** Approved

The initial Grocery comparison journey should not require customer registration unless a necessary technical dependency makes it unavoidable.

The goal is to minimize friction before customers experience IRYA's core value.

---

## 17. MVP Transaction Boundary

### DEC-0039 — No IRYA Grocery Cart

**Decision:** Approved

The Grocery MVP will not maintain a cross-retailer shopping cart.

---

### DEC-0040 — No IRYA Payment Processing

**Decision:** Approved

The Grocery MVP will not process grocery payments.

---

### DEC-0041 — No IRYA Fulfillment

**Decision:** Approved

Retailers remain responsible for:

- Order acceptance
- Payment
- Inventory commitment
- Delivery
- Refunds
- Transaction support

unless a future explicitly approved business model changes this boundary.

---

## 18. Platform Architecture

### DEC-0042 — Domains Remain Isolated

**Decision:** Approved

Future domains such as Grocery and Ride should remain separate business modules.

Grocery should not contain Ride-specific business logic.

---

### DEC-0043 — Share Genuine Platform Capabilities

**Decision:** Approved

Capabilities such as:

- Location
- Navigation
- Networking
- Logging
- Analytics
- Theme

may be shared when genuinely reusable across modules.

---

### DEC-0044 — Do Not Prematurely Generalize

**Decision:** Approved

IRYA should not build generic abstractions solely because future modules might theoretically use them.

Reuse should emerge from genuine shared requirements.

---

## 19. Data Architecture

### DEC-0045 — Mock Data Is Temporary

**Decision:** Approved

Mock retailer data may be used to build and validate the Grocery product experience.

Mock data is not the production data strategy.

---

### DEC-0046 — Presentation Must Not Depend on Mock Data

**Decision:** Approved

The UI should depend on stable internal models or repository contracts so that mock data can later be replaced by real data without redesigning the customer experience.

---

### DEC-0047 — Real Provider Access Requires Separate Technical and Legal Validation

**Decision:** Approved

The desired customer experience does not automatically imply unrestricted access to retailer systems.

Real retailer integration must consider:

- Technical feasibility
- Provider policies
- Contracts
- Intellectual property
- Privacy
- Applicable law

---

## 20. Future Ride Module

### DEC-0048 — Ride Is a Future IRYA Module

**Decision:** Approved Direction

IRYA Ride is a future comparison module.

The intended customer problem is:

```text
Point A
   ↓
Point B
   ↓
Compare Ride Providers
   ↓
Fare + ETA + Ride Type
   ↓
Customer Chooses
```

---

### DEC-0049 — Ride Will Not Delay Grocery MVP

**Decision:** Approved

No Ride implementation work should distract from Grocery MVP completion and validation.

Architecture may preserve future compatibility without implementing Ride functionality today.

---

## 21. Documentation and Governance

### DEC-0050 — Significant Product Decisions Are Documented

**Decision:** Approved

Significant product decisions should be reflected in:

```text
04_DECISIONS.md
```

with their history and reasoning preserved in:

```text
05_DECISION_LOG.md
```

---

### DEC-0051 — Documentation Evolves With the Product

**Decision:** Approved

Documentation should be updated as significant product behaviour, architecture, or strategy changes.

Documentation should not knowingly remain inconsistent with implementation.

---

### DEC-0052 — Governance Must Remain Proportional

**Decision:** Approved

Documentation and decision governance exist to improve clarity and reduce rework.

Small implementation changes should not trigger unnecessary administrative work.

IRYA should maintain discipline without creating bureaucracy.

---

## 22. Current MVP Boundary

The currently approved Grocery MVP includes:

- Location context
- Generic grocery search
- Product results
- Multiple brands
- Product grouping
- Multiple retailer offers
- Retailer logo / identity
- MRP
- Selling Price
- Savings
- Delivery Time
- Availability
- Lowest-price ordering
- Retailer continuation
- Loading states
- Empty states
- Error handling
- Basic freshness support

---

## 23. Current MVP Exclusions

The currently approved Grocery MVP excludes:

- Checkout
- Payments
- Multi-retailer cart
- Fulfillment
- AI recommendations
- "Best" retailer recommendations
- Reviews
- Ratings
- Loyalty
- Wishlist
- Price alerts
- Advanced personalization
- Ride
- Food Delivery
- Pharmacy
- Hotels
- Flights

An excluded feature requires an explicit scope decision before entering MVP implementation.

---

## 24. Decision Interpretation

When implementation questions arise, decisions should be interpreted according to their intent rather than mechanically.

For example:

```text
Lowest Selling Price First
```

does not mean products with missing prices should crash the sorting logic.

Similarly:

```text
Show All Retailer Sources
```

does not mean IRYA should display sources it cannot lawfully, reliably, or technically access.

Product intent and practical constraints must be considered together.

---

## 25. Decision Change Process

A significant existing decision may change.

When that happens:

1. Identify the existing Decision ID.
2. Document why reconsideration is necessary.
3. Record alternatives considered.
4. Approve the new decision.
5. Update this document.
6. Preserve the historical decision in the Decision Log.
7. Review affected requirements and architecture.
8. Update implementation where necessary.

Changing a decision is acceptable.

Changing it without preserving the reason creates organizational memory loss.

---

## 26. Final Decision Principle

The decisions in this document should collectively support one customer promise:

> **IRYA helps customers see their available options clearly and decide for themselves.**

When a proposed product decision conflicts with that promise, it deserves careful review.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-001 — Founder's Note
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-006 — Product Manifesto
- 05_DECISION_LOG.md
- 09_ROADMAP.md
- 12_UI_UX_GUIDELINES.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Consolidated approved IRYA product, Grocery MVP, comparison, neutrality, retailer-data, architecture, platform, and governance decisions into the initial decision baseline |