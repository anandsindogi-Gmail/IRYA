# IRYA — Current Project Status

| Field | Value |
|---|---|
| Document ID | DOC-013 |
| Category | Project Status |
| Version | 1.0 |
| Status | Active |
| Owner | Product & Engineering |
| Last Updated | 03-Aug-2026 |
| Update Frequency | Whenever Development State Materially Changes |

---

## 1. Purpose

This document records the current implementation state of IRYA.

It answers four questions:

1. What has already been decided?
2. What currently exists in the application?
3. What is still mock or incomplete?
4. What should be built next?

This is an operational status document.

It should describe reality, not aspiration.

---

# CURRENT PRODUCT POSITION

## 2. Product

Current active product:

```text
IRYA Grocery
```

Current stage:

```text
Prototype / MVP Development
```

Current objective:

> Build and validate a useful same-page Grocery comparison experience before introducing production retailer integrations.

---

## 3. Future Platform Direction

IRYA is intended to support multiple comparison domains within one customer application.

Current conceptual direction:

```text
IRYA
│
├── Grocery
│
└── Future Domains
     └── Ride
```

IRYA Ride is documented as a future opportunity.

Ride implementation has **not** started.

The immediate priority remains Grocery.

---

# CURRENT CUSTOMER PROPOSITION

## 4. Grocery Experience

The intended Grocery journey is:

```text
Customer enters location
        ↓
Searches a generic need
        ↓
Example: Milk
        ↓
IRYA shows matching products
        ↓
Each product shows retailer offers
        ↓
Customer compares
        ↓
Customer chooses retailer
```

---

## 5. Core Product Principle

IRYA currently provides:

```text
Information
+
Comparison
+
Customer Choice
```

IRYA does not currently provide:

```text
Recommendations
```

The customer decides what matters most.

Possible decision factors include:

- Selling Price
- Brand
- Delivery Time
- Retailer preference

---

# CURRENT GROCERY REQUIREMENTS

## 6. Search

Search must support generic Grocery intent.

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

Brand selection must not be mandatory before comparison.

Brand-specific search may also be supported.

Example:

```text
Nandini Milk
```

---

## 7. Product Grouping

A customer-facing Product should contain retailer offers.

Conceptually:

```text
Nandini Toned Milk 500 ml
        │
        ├── Blinkit
        ├── Zepto
        ├── JioMart
        └── BigBasket
```

Product information should not be unnecessarily repeated for every retailer.

---

## 8. Product Display

Preferred compact product identity:

```text
Nandini Toned Milk 500 ml
```

Quantity should appear with the product.

Current preference:

```text
500 ml
```

not:

```text
(500 ml)
```

---

## 9. Retailer Offer Information

Each retailer offer should eventually display:

```text
Retailer Logo
Retailer Name
MRP
Selling Price
Savings
Delivery Time
Availability
Retailer Destination
```

where the information is available.

---

## 10. MRP

MRP is retailer-specific.

Example:

```text
Blinkit
MRP ₹30

JioMart
MRP ₹35
```

IRYA should display the value supplied by each retailer.

IRYA should not attempt to create one "correct" MRP for the product.

---

## 11. Selling Price

Selling Price is the retailer's displayed current selling price.

It is the primary price field for Grocery comparison.

---

## 12. Savings

Retailer-displayed Savings should be preserved where available.

IRYA should distinguish retailer-supplied Savings from any future IRYA-calculated value.

---

## 13. Delivery

Delivery information is retailer and location specific.

Examples:

```text
10 min
30 min
Today
Tomorrow
```

IRYA should display the precision available from the source.

It should not invent delivery estimates.

---

## 14. Default Ordering

Current Grocery MVP decision:

```text
Lowest Selling Price First
```

This is sorting.

It is not a recommendation.

---

# CURRENT FLUTTER IMPLEMENTATION

## 15. Technology

Current client technology:

```text
Flutter
Dart
```

---

## 16. Existing Application Flow

The current Flutter application already has an early flow involving:

```text
Location Context
      ↓
Home / Search
      ↓
Product Results
      ↓
Comparison
```

The exact implementation is still evolving toward the approved same-page comparison experience.

---

## 17. Existing Search Implementation

The current Home screen uses:

```dart
ProductSearchService
```

and maintains:

```dart
List<Product> _results
```

Search currently follows the pattern:

```dart
_results = _searchService.search(value);
```

This is prototype logic.

---

## 18. Existing Product Interaction

The current Home screen contains:

```dart
_openComparison(Product product)
```

which navigates to:

```dart
ComparisonScreen
```

This represents the earlier separate-screen comparison design.

The approved product direction is now:

> **Show retailer comparison on the same search-result journey wherever practical.**

Therefore this navigation pattern is expected to change during the next implementation phase.

---

# CURRENT PROJECT STRUCTURE

## 19. Existing Structure

The Flutter project currently uses structures including:

```text
lib/
├── core/
└── features/
```

Existing feature areas include concepts such as:

```text
search
compare
```

This structure is acceptable for the current MVP.

---

## 20. Search Feature

The search feature structure has been introduced.

Relevant model work includes:

```text
lib/features/search/models/retailer_offer.dart
```

The search feature should now become the center of the Grocery comparison experience.

---

## 21. Architecture Migration

Do not perform a large folder restructuring simply to match the future target architecture.

Current code should evolve incrementally.

Refactor when it materially improves:

- Product implementation
- Maintainability
- Testability
- Module separation

---

# CURRENT DATA STATE

## 22. Retailer Data

Current retailer information is:

```text
MOCK DATA
```

It is not production retailer data.

---

## 23. Real Retailer Integration

Real integrations with providers such as:

```text
Blinkit
Zepto
BigBasket
JioMart
Swiggy Instamart
```

have not yet been implemented.

No assumption should be made that production access to any particular provider is currently available.

---

## 24. Provider Research

Production provider feasibility remains a future milestone.

Research must determine:

- Permitted access mechanism
- API availability
- Partner access
- Commercial terms
- Price availability
- MRP availability
- Delivery availability
- Location requirements
- Deep-link capability
- Rate limits
- Data-use restrictions

---

# CURRENT BACKEND STATE

## 25. Backend

Current status:

```text
NOT BUILT
```

This is intentional.

The Grocery prototype does not currently require a production backend.

---

## 26. Expected Future Direction

Production architecture is expected to evolve toward:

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

Backend implementation should begin after provider feasibility is sufficiently understood.

---

# CURRENT API STATE

## 27. IRYA API

Current status:

```text
SPECIFIED DIRECTIONALLY
NOT IMPLEMENTED
```

`08_API_SPECIFICATION.md` defines the expected conceptual contract.

It does not represent a deployed API.

---

## 28. Retailer APIs

Retailer APIs are:

```text
NOT YET CONFIRMED
```

Do not implement integrations against assumed or imaginary provider APIs.

---

# CURRENT DESIGN DIRECTION

## 29. Comparison Layout

The customer task is conceptually tabular:

```text
Retailer | MRP | Price | Savings | Delivery
```

However, the mobile implementation does not need to look like a desktop spreadsheet.

Preferred direction:

```text
Nandini Toned Milk 500 ml

[Logo] JioMart              ₹25
       MRP ₹35 · Save ₹10 · 30 min

[Logo] Blinkit              ₹26
       MRP ₹30 · Save ₹4 · 10 min

[Logo] Zepto                ₹27
       MRP ₹30 · Save ₹3 · 12 min
```

---

## 30. Design Priority

First achieve:

```text
Correct
Readable
Usable
```

Then refine:

```text
Spacing
Typography
Colour
Visual polish
Animation
```

---

# CURRENT DOCUMENTATION STATE

## 31. Documentation Foundation

Core documentation has now been established covering:

- Documentation standards
- Founder's perspective
- Product requirements
- Architecture vision
- Product decisions
- Decision history
- Product manifesto
- API direction
- Product roadmap
- Technical architecture
- Data vocabulary
- UI / UX guidelines

---

## 32. Documentation Purpose

The documentation exists to preserve:

```text
Why
What
How
Current State
```

so the product does not depend entirely on conversation history or individual memory.

---

# WHAT IS NOT BUILT

## 33. Explicitly Not Implemented Yet

The following are not production capabilities today:

```text
Real Retailer Data
Production Backend
Production IRYA API
Provider Connectors
Real-Time Price Aggregation
Real-Time Delivery Aggregation
Production Product Matching
Production Deep Linking
Customer Accounts
Payments
Checkout
Cart
AI Recommendations
Ride Comparison
```

---

# NEXT DEVELOPMENT MILESTONE

## 34. Objective

The next milestone is:

> **Build the approved Grocery same-page comparison experience using realistic mock retailer data.**

---

## 35. Next Implementation Sequence

Proceed in this order:

```text
1. Confirm RetailerOffer model
        ↓
2. Create realistic mock retailer offers
        ↓
3. Associate offers with Products
        ↓
4. Update generic Grocery search
        ↓
5. Group retailer offers by Product
        ↓
6. Display comparison on search page
        ↓
7. Display retailer logos
        ↓
8. Display retailer-specific MRP
        ↓
9. Display Selling Price
        ↓
10. Display Savings
        ↓
11. Display Delivery Time
        ↓
12. Sort by Lowest Selling Price
        ↓
13. Make retailer rows actionable
        ↓
14. Add empty/loading/error states
        ↓
15. Test on emulator/device
        ↓
16. Refine UI
```

---

# NEXT CODING TASK

## 36. Immediate Task

The immediate coding task is to review and align:

```text
lib/features/search/models/retailer_offer.dart
```

with the agreed Grocery model.

The prototype `RetailerOffer` should support the information required by the current UI.

Conceptually:

```text
Retailer
Retailer Logo
MRP
Selling Price
Savings
Delivery Time
Availability
Product URL
```

---

## 37. Following Task

After `RetailerOffer` is confirmed:

> Build realistic mock offers for several products and retailers.

At least one test product should exist across four or more retailers.

Example:

```text
Nandini Toned Milk 500 ml

JioMart
Blinkit
Zepto
BigBasket
```

with deliberately different:

```text
MRP
Selling Price
Savings
Delivery Time
```

---

# TEST SCENARIO

## 38. Primary Prototype Test

The primary Grocery prototype test should be:

```text
Search:
Milk
```

The result should contain multiple products and brands.

At least one product should contain four or more retailer offers.

---

## 39. Required Variation

Mock data should deliberately contain:

- Different brands
- Different quantities
- Different retailer MRP
- Different Selling Prices
- Different Savings
- Different Delivery Times
- Missing retailer
- Missing delivery information
- Unavailable offer

This ensures the interface is tested against real comparison complexity.

---

# SUCCESS CRITERIA FOR NEXT MILESTONE

## 40. Grocery Comparison Prototype

The milestone is complete when a customer can:

```text
Search "Milk"
       ↓
See Multiple Products
       ↓
See Multiple Retailers Per Product
       ↓
Compare MRP
       ↓
Compare Selling Price
       ↓
Compare Savings
       ↓
Compare Delivery
       ↓
Choose a Retailer
```

on a clean mobile experience.

---

## 41. Product Owner Validation

Before moving to production-data feasibility, the prototype should answer:

- Is generic search intuitive?
- Is the product grouping obvious?
- Is retailer comparison easy to scan?
- Is Selling Price prominent enough?
- Is MRP useful without creating confusion?
- Are Savings readable without dominating?
- Is Delivery easy to compare?
- Is the screen too crowded?
- Does lowest-price-first feel natural?
- Can the customer choose quickly?

---

# CURRENT PRIORITY

## 42. Priority Rule

Until the Grocery prototype reaches the intended comparison experience:

```text
Grocery
>
Ride
>
Other Domains
```

Future ideas should be documented without interrupting the current Grocery milestone.

---

# PROJECT HANDOVER

## 43. If Work Resumes From This Document

Start here:

```text
Open Flutter Project
        ↓
Run Current Application
        ↓
Verify Existing Search Works
        ↓
Open retailer_offer.dart
        ↓
Align RetailerOffer Model
        ↓
Create Mock Offers
        ↓
Update Search Result UI
```

Do not begin with backend implementation.

Do not begin Ride implementation.

Do not restructure the entire repository.

Continue the Grocery prototype.

---

## 44. Final Status

IRYA currently has:

```text
Clear Product Direction
+
Documented Architecture
+
Defined Grocery Data Model
+
Defined Comparison UX
+
Working Flutter Foundation
+
Mock Data Capability
```

The next requirement is not more architecture.

The next requirement is:

> **Build the Grocery comparison experience.**

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-001 — Founder's Note
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-004 — Product Decisions
- DOC-005 — Decision Log
- DOC-006 — Product Manifesto
- DOC-008 — API Specification
- DOC-009 — Product Roadmap
- DOC-010 — Technical Architecture
- DOC-011 — Data Dictionary
- DOC-012 — UI / UX Guidelines

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established current IRYA Grocery implementation state, mock-data status, architectural position, outstanding capabilities, next development milestone and immediate coding task |