# IRYA Product Roadmap

| Field | Value |
|---|---|
| Document ID | DOC-009 |
| Category | Planning |
| Version | 1.0 |
| Status | Active |
| Owner | Product & Engineering |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | At Completion of Each Milestone |

---

## 1. Purpose

This document defines the planned sequence for developing and validating IRYA.

It answers:

> **What should we build next, and what must we learn before moving further?**

The roadmap is milestone-based.

Dates should be introduced only when the dependencies and implementation effort are sufficiently understood to make them credible.

---

## 2. Roadmap Philosophy

IRYA should progress through evidence rather than ambition alone.

The sequence is:

```text
Define
  ↓
Prototype
  ↓
Validate Product Experience
  ↓
Establish Real Data Access
  ↓
Integrate
  ↓
Test
  ↓
Launch
  ↓
Learn
  ↓
Improve
  ↓
Expand
```

Each stage should reduce uncertainty before the next major investment.

---

## 3. Current Strategic Priority

The current priority is:

> **Complete and validate IRYA Grocery before beginning another comparison domain.**

IRYA Ride remains part of the platform vision.

It is not part of the current implementation roadmap.

---

# PHASE 0 — FOUNDATION

## 4. Objective

Establish the product, architecture, documentation, and development foundation required to build Grocery coherently.

---

## 5. Phase 0 Scope

Foundation work includes:

- Product vision
- Founder's Note
- Product Manifesto
- Grocery PRD
- Architecture Vision
- Product Decisions
- Decision Log
- Documentation Standards
- Documentation templates
- Repository organization
- Initial Flutter application
- Location context
- Mock product models
- Mock retailer data
- Initial search experience

---

## 6. Phase 0 Status

**Status: In Progress**

Major product direction is established.

The current focus is completing documentation foundations and then returning quickly to Grocery implementation.

---

## 7. Phase 0 Exit Criteria

Phase 0 is complete when:

- Core vision documents exist
- Grocery MVP scope is defined
- Architecture direction is defined
- Major existing decisions are documented
- Roadmap exists
- Technical documentation structure exists
- Current development status is documented
- Grocery prototype can continue without major product ambiguity

---

# PHASE 1 — GROCERY EXPERIENCE PROTOTYPE

## 8. Objective

Build the complete Grocery comparison experience using controlled mock data.

The purpose is to validate product behaviour before introducing real retailer integration complexity.

---

## 9. Core Customer Journey

The prototype must support:

```text
Open IRYA
    ↓
Confirm Location
    ↓
Search Grocery
    ↓
Search "Milk"
    ↓
See Matching Products
    ↓
See Retailer Offers
    ↓
Compare
    ↓
Select Retailer
```

The final provider continuation may initially use mock or test links.

---

## 10. Grocery Search

Implement need-first Grocery search.

Examples:

```text
Milk
Rice
Atta
Eggs
Bread
Oil
Rice Flour
```

Search should support:

- Generic terms
- Brand-specific terms
- Multiple matching products
- Multiple brands

---

## 11. Product Result Design

Each product result should display a compact identity.

Example:

```text
Nandini Toned Milk 500 ml
```

Avoid unnecessary repetition of:

- Brand
- Quantity
- Product name

within retailer rows.

---

## 12. Retailer Comparison

Each grouped product should support multiple retailer offers.

Conceptually:

```text
Nandini Toned Milk 500 ml

Retailer      MRP     Price     Save     Delivery

Blinkit       ₹30     ₹26       ₹4       10 min
Zepto         ₹30     ₹27       ₹3       12 min
JioMart       ₹35     ₹25       ₹10      30 min
BigBasket     ₹30     ₹28       ₹2       Today
```

The exact mobile design may differ from a literal table.

The information hierarchy should remain comparable.

---

## 13. Retailer Offer Model

Prototype retailer offers should support:

- Retailer
- Retailer logo
- MRP
- Selling Price
- Savings
- Delivery Time
- Availability
- Product link
- Retrieval timestamp

This allows the UI to evolve against a realistic data model.

---

## 14. Default Ordering

Implement:

```text
Lowest Selling Price First
```

at the appropriate product and retailer-offer levels.

This is ordering, not recommendation.

---

## 15. Product Grouping

Prototype data should demonstrate:

- Same product available from several retailers
- Different products from the same brand
- Different brands
- Different quantities
- Missing retailer offers
- Different retailer MRP values

This ensures the UI is tested against realistic comparison scenarios.

---

## 16. UI States

Prototype should demonstrate:

- Empty search
- Search results
- No results
- Loading
- Partial results
- Missing price
- Missing delivery information
- Unavailable product
- Retailer source failure

---

## 17. Phase 1 Exit Criteria

Phase 1 is complete when:

1. Generic Grocery search works.
2. Search results appear on the same comparison journey.
3. Multiple brands can appear.
4. Multiple retailer offers can appear under one product.
5. MRP is retailer-specific.
6. Selling Price is retailer-specific.
7. Savings are retailer-specific.
8. Delivery information is retailer-specific.
9. Lowest-price ordering works.
10. Location remains visible.
11. Missing information is handled.
12. Partial results can be represented.
13. Retailer offers are actionable in the prototype.
14. The complete experience works cleanly on a mobile device.

---

# PHASE 2 — PRODUCT EXPERIENCE VALIDATION

## 18. Objective

Validate that the Grocery comparison interface is understandable before investing heavily in real integrations.

---

## 19. Questions to Validate

Testing should answer:

- Do customers understand what IRYA does?
- Do customers naturally search generic grocery terms?
- Can customers distinguish products from retailer offers?
- Is the comparison easy to scan?
- Is the amount of information manageable?
- Do customers understand MRP versus Selling Price?
- Is Savings useful?
- Is Delivery Time useful?
- Does lowest-price-first feel natural?
- Can customers identify their preferred retailer quickly?
- Does the experience save perceived effort?

---

## 20. Prototype Testing

Initial testing may use:

- Founder testing
- Internal testing
- Friends and family
- Small controlled user groups

The objective is not statistical certainty.

The objective is to identify obvious usability problems before real-data engineering.

---

## 21. Phase 2 Exit Criteria

Proceed when:

- Core comparison is understandable
- Major UI confusion has been addressed
- Search behaviour is usable
- Retailer rows are readable
- Information density is acceptable
- Customer journey requires no unnecessary navigation
- No major product redesign appears necessary before integration

---

# PHASE 3 — RETAILER DATA FEASIBILITY

## 22. Objective

Determine how IRYA can legitimately and reliably obtain production-quality retailer information.

This is one of the most important roadmap phases.

---

## 23. Retailer Research

For each potential retailer, investigate:

- Official APIs
- Partner APIs
- Affiliate programs
- Commercial feeds
- Deep-link support
- Product identifiers
- Location requirements
- Pricing availability
- Delivery estimate availability
- Rate limits
- Authentication
- Terms of use
- Data-use restrictions
- Branding requirements
- Commercial requirements

---

## 24. Candidate Retailers

Potential providers may include:

- Blinkit
- Zepto
- BigBasket
- JioMart
- Swiggy Instamart
- Amazon grocery services
- Other relevant grocery providers

This list is exploratory.

It does not imply integration access or launch commitment.

---

## 25. Provider Feasibility Matrix

Create a matrix such as:

| Capability | Retailer A | Retailer B | Retailer C |
|---|---|---|---|
| Product Search | TBD | TBD | TBD |
| Price | TBD | TBD | TBD |
| MRP | TBD | TBD | TBD |
| Savings | TBD | TBD | TBD |
| Delivery ETA | TBD | TBD | TBD |
| Availability | TBD | TBD | TBD |
| Deep Link | TBD | TBD | TBD |
| Location Support | TBD | TBD | TBD |
| Permitted Access | TBD | TBD | TBD |

No assumptions should be presented as confirmed capabilities.

---

## 26. Legal and Commercial Review

Before production integration, evaluate:

- Provider terms
- Data rights
- Trademark / logo usage
- Deep-link permissions
- Affiliate terms
- Commercial agreements
- Privacy
- Applicable regulation

Legal feasibility is part of product feasibility.

---

## 27. Phase 3 Exit Criteria

Phase 3 is complete when:

- At least one viable production data strategy exists
- Initial retailer candidates are understood
- Technical access mechanisms are known
- Legal constraints are understood sufficiently to proceed
- Deep-link feasibility is understood
- Major integration risks are documented
- Production architecture can be designed using evidence rather than assumptions

---

# PHASE 4 — PRODUCTION TECHNICAL ARCHITECTURE

## 28. Objective

Design the real system based on actual retailer integration requirements.

---

## 29. Architecture Topics

Define:

- IRYA backend boundary
- Mobile-to-backend API
- Provider connector interface
- Search orchestration
- Product normalization
- Product matching
- Location model
- Caching
- Data freshness
- Failure isolation
- Rate limiting
- Observability
- Security
- Configuration
- Deployment
- Analytics

---

## 30. Expected Direction

Conceptually:

```text
Flutter App
    ↓
IRYA API
    ↓
Grocery Service
    ↓
Provider Connectors
    ↓
Retailer Sources
```

Provider responses become normalized IRYA domain models before reaching customer-facing comparison logic.

---

## 31. Architecture Constraint

Do not design infrastructure for hypothetical scale without evidence.

Design for:

- Correctness
- Security
- Replaceability
- Maintainability
- Reasonable scalability

before extreme optimization.

---

## 32. Phase 4 Exit Criteria

Proceed when:

- Production architecture is documented
- API contract is defined
- Data Dictionary is updated
- Provider connector contract is defined
- Security boundary is understood
- Cache/freshness strategy is defined
- Failure handling is defined
- Deployment approach is understood

---

# PHASE 5 — REAL DATA INTEGRATION

## 33. Objective

Replace mock retailer information with production-capable data sources.

---

## 34. Integration Strategy

Integrate incrementally.

Prefer:

```text
Retailer 1
    ↓
Stabilize
    ↓
Retailer 2
    ↓
Stabilize
    ↓
Retailer 3
```

over integrating every retailer simultaneously.

This makes failures easier to diagnose.

---

## 35. Connector Requirements

Each production connector should address:

- Search
- Location
- Product data
- Price
- MRP
- Availability
- Delivery
- Product destination
- Errors
- Rate limits
- Timeouts
- Freshness

where supported by that provider.

---

## 36. Product Matching

Introduce real product normalization and matching.

Matching quality should be measured.

The guiding rule remains:

> When uncertain, keep products separate.

---

## 37. Real Data Validation

Verify:

- Prices correspond to source
- MRP corresponds to source
- Savings correspond to source
- Delivery information corresponds to source
- Location context is correct
- Products are grouped correctly
- Retailer links reach appropriate destinations

---

## 38. Phase 5 Exit Criteria

Proceed when:

- Minimum useful retailer coverage exists
- Core integrations are stable
- Product matching is sufficiently reliable
- Location-specific data works
- Deep links work at an acceptable level
- Failures are isolated
- Freshness can be understood
- Monitoring exists

---

# PHASE 6 — CLOSED BETA

## 39. Objective

Test IRYA Grocery with real users and real comparison information under controlled conditions.

---

## 40. Beta Audience

Start with a deliberately limited audience.

Potential constraints:

- One city
- Selected PIN codes
- Selected retailers
- Limited user cohort

Controlled scope makes operational problems easier to diagnose.

---

## 41. Beta Measurements

Track useful metrics such as:

- Searches
- Search success rate
- No-result rate
- Retailer offers per product
- Retailer click-through
- Search-to-provider time
- Provider failures
- Data freshness
- Product-match corrections
- Repeat usage

---

## 42. Qualitative Feedback

Ask customers:

- Did IRYA save time?
- Did you trust the prices?
- Was anything confusing?
- Did you still open retailer apps manually to compare?
- Was any important retailer missing?
- What information was unnecessary?
- What information was missing?
- Would you use IRYA again?

---

## 43. Phase 6 Exit Criteria

Move toward broader launch when:

- Customers understand the product
- Data quality is acceptable
- Trust issues are controlled
- Critical crashes are resolved
- Retailer continuation works reliably
- Product matching errors are within an acceptable range
- Repeat usage signals are encouraging
- No major legal or operational blockers remain

---

# PHASE 7 — GROCERY MVP LAUNCH

## 44. Objective

Release IRYA Grocery to the first supported public market.

---

## 45. Launch Scope

Launch scope should explicitly define:

- Supported geography
- Supported retailers
- Supported platforms
- Known limitations
- Customer support path
- Privacy documentation
- Terms
- Monitoring
- Incident process

---

## 46. Launch Principle

Do not market IRYA as covering:

```text
All Grocery Apps
```

unless that is genuinely true.

Prefer precise language such as:

```text
Compare supported grocery retailers
```

Transparency is more important than an inflated coverage claim.

---

# PHASE 8 — GROCERY LEARNING AND IMPROVEMENT

## 47. Objective

Use real customer behaviour to determine what Grocery should become.

---

## 48. Potential Improvements

Only after evidence may we consider features such as:

- Additional sorting
- Search history
- Saved locations
- Filters
- Faster repeat searches
- Better product matching
- More retailers
- More cities
- Price alerts
- Personal preferences

These are candidates.

They are not automatic commitments.

---

## 49. Recommendation Features

Recommendation intelligence should remain deferred unless customer evidence demonstrates genuine value.

Potential future capabilities might include:

- Cheapest option
- Fastest option
- Customer-defined priorities

However, any recommendation system must preserve transparency and customer control.

---

# PHASE 9 — BUSINESS MODEL VALIDATION

## 50. Objective

Determine how IRYA becomes economically sustainable without compromising customer trust.

---

## 51. Potential Models

Models to investigate may include:

- Affiliate revenue
- Referral fees
- Provider partnerships
- Clearly labelled sponsored placement
- Premium customer capabilities
- B2B data or insight products

These are hypotheses, not approved business models.

---

## 52. Commercial Constraint

Commercial incentives must not secretly alter neutral comparison results.

If a placement is sponsored:

> The customer should be able to recognize that it is sponsored.

---

# PHASE 10 — PLATFORM READINESS

## 53. Objective

Determine whether IRYA has proven enough of the comparison-platform thesis to justify another domain.

---

## 54. Platform Readiness Questions

Before beginning another major domain, ask:

- Is Grocery genuinely useful?
- Do customers return?
- Is the comparison model trusted?
- Is the platform architecture stable?
- Are shared capabilities actually reusable?
- Is the business model becoming viable?
- Can the organization support another domain?

---

# PHASE 11 — IRYA RIDE DISCOVERY

## 55. Objective

Investigate Ride comparison without committing immediately to implementation.

---

## 56. Ride Problem

Potential customer journey:

```text
Enter Pickup
     ↓
Enter Destination
     ↓
IRYA Queries Supported Ride Providers
     ↓
Compare Fare
     ↓
Compare ETA
     ↓
Compare Vehicle Type
     ↓
Customer Chooses
     ↓
Continue to Ride Provider
```

---

## 57. Potential Ride Providers

Potential providers may include:

- Uber
- Ola
- Rapido
- Namma Yatri
- Quick Ride
- Other relevant mobility providers

This list is exploratory.

It does not imply API availability, partnership, or integration rights.

---

## 58. Ride Feasibility Research

Before implementation, investigate:

- Fare APIs
- ETA APIs
- Location requirements
- Route inputs
- Vehicle categories
- Surge pricing
- Deep linking
- Authentication
- Provider terms
- Commercial access
- Rate limits
- Data freshness

Ride should undergo its own feasibility phase just as Grocery does.

---

# PHASE 12 — IRYA RIDE MVP

## 59. Entry Condition

Ride implementation should begin only after explicit approval following Grocery validation and Ride feasibility research.

---

## 60. Architecture Direction

Ride should become:

```text
IRYA Platform
      │
      ├── Grocery Module
      │
      └── Ride Module
```

not:

```text
Grocery Application
      ↓
Ride Code Added Inside Grocery
```

Shared capabilities should be reused where they genuinely apply.

---

# FUTURE DOMAINS

## 61. Potential Expansion

After Grocery and potentially Ride, future comparison opportunities may include:

- Food Delivery
- Pharmacy
- Hotels
- Flights
- Other everyday comparison problems

Each domain must independently justify itself.

Platform capability alone is not sufficient reason to build a domain.

---

# ROADMAP GUARDRAILS

## 62. Guardrail 1 — Grocery First

Do not begin implementation of future comparison modules before Grocery reaches the appropriate validation milestone.

---

## 63. Guardrail 2 — Real Data Before Scale

Do not scale customer acquisition before retailer data reliability is demonstrated.

---

## 64. Guardrail 3 — Trust Before Growth

Do not trade data integrity for faster expansion.

---

## 65. Guardrail 4 — Evidence Before Features

Do not add major functionality merely because competitors have it.

---

## 66. Guardrail 5 — Architecture Enables, It Does Not Delay

Do not use future platform architecture as justification for delaying the current Grocery customer experience.

---

## 67. Guardrail 6 — Integration Rights Matter

Do not treat technically obtainable information as automatically permissible production data.

---

## 68. Guardrail 7 — One Milestone at a Time

At every stage, the team should be able to answer:

```text
What are we proving now?
```

If the answer is unclear, scope is probably becoming too broad.

---

# CURRENT POSITION

## 69. Where IRYA Is Today

Current position:

```text
Phase 0
Foundation

        ↓

Phase 1
Grocery Experience Prototype
```

The immediate product objective is to finish the Grocery comparison experience using mock retailer data.

---

## 70. Immediate Development Priorities

Once foundational documentation is complete, development should return to:

1. Grocery search-result architecture.
2. `RetailerOffer` model.
3. Realistic mock retailer offers.
4. Grouped product results.
5. Same-page retailer comparison.
6. MRP display.
7. Selling Price display.
8. Savings display.
9. Delivery Time display.
10. Lowest-price ordering.
11. Retailer logos.
12. Actionable retailer rows / test links.
13. Loading, empty, and error states.
14. Mobile UI refinement.

---

## 71. What We Are Deliberately Not Doing Yet

We are not currently building:

- Production retailer integrations
- Checkout
- Payments
- AI recommendations
- Grocery cart
- Customer loyalty
- Ride functionality
- Food comparison
- Pharmacy comparison
- Hotels
- Flights

These remain outside the immediate implementation scope.

---

# ROADMAP SUCCESS

## 72. Grocery Success

Grocery succeeds when customers can:

```text
Search Once
    ↓
See Useful Options
    ↓
Understand Differences
    ↓
Choose a Retailer
    ↓
Continue to Purchase
```

and perceive that IRYA saved meaningful effort.

---

## 73. Platform Success

IRYA becomes a successful comparison platform when the same underlying promise can eventually apply across multiple domains:

> **Tell IRYA what you need. See your available options. Decide for yourself.**

---

## 74. Final Roadmap Principle

The roadmap is not a promise that every listed phase or future domain will be built.

It is the current sequence of learning.

As evidence changes, the roadmap should change.

The discipline is not following an old roadmap blindly.

The discipline is documenting why the roadmap changed.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-001 — Founder's Note
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-004 — Product Decisions
- DOC-005 — Decision Log
- DOC-006 — Product Manifesto
- 08_API_SPECIFICATION.md
- 10_TECHNICAL_ARCHITECTURE.md
- CURRENT_STATUS.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established IRYA's milestone-based roadmap from Grocery prototype through data feasibility, production integration, beta, launch, learning, platform validation, and future Ride discovery |