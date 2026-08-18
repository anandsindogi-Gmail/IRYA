# IRYA Architecture Vision

| Field | Value |
|---|---|
| Document ID | DOC-003 |
| Category | Architecture |
| Version | 1.0 |
| Status | Active |
| Owner | Product & Engineering |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | Before Real Retailer Integration |

---

## 1. Purpose

This document defines the long-term architectural direction of IRYA.

It describes the structural principles that should guide development as IRYA grows from its first Grocery comparison experience into a broader comparison platform.

This document defines architectural intent.

It does not define detailed implementation technology, infrastructure, database design, API contracts, or deployment configuration.

Those belong in the Technical Architecture and API Specification documents.

---

## 2. Architecture Vision

IRYA is not architected as a single-purpose Grocery application.

IRYA is architected as a:

> **Comparison Platform supporting independent comparison domains through shared platform capabilities.**

Grocery is the first domain.

Potential future domains include:

```text
IRYA
│
├── Grocery
├── Ride
├── Food Delivery
├── Pharmacy
├── Hotels
├── Flights
└── Future Comparison Domains
```

These domains should coexist within one coherent IRYA customer experience rather than requiring independent IRYA applications wherever practical.

---

## 3. Architectural Objective

The architecture should make it possible to:

- Build Grocery effectively today
- Add retailers without redesigning Grocery
- Replace retailer integrations without redesigning the customer experience
- Add future comparison domains without rewriting the platform
- Share common capabilities across domains
- Keep domain-specific logic isolated
- Test components independently
- Change implementation technology when justified
- Scale gradually as customer usage grows

The architecture must support growth without attempting to build all future functionality during the MVP.

---

## 4. Governing Architecture Principle

> **Build for today's requirements. Design for tomorrow's expansion.**

IRYA should avoid two extremes.

### Under-Architecture

Building Grocery in a way that makes future modules unnecessarily difficult.

### Over-Architecture

Building complex infrastructure today for hypothetical requirements that may never exist.

The preferred approach is modular simplicity.

---

## 5. Conceptual Platform Structure

At a high level:

```text
                    IRYA PLATFORM

                          │
            ┌─────────────┴─────────────┐
            │                           │
            │     Shared Platform       │
            │       Capabilities        │
            │                           │
            └─────────────┬─────────────┘
                          │
      ┌───────────────────┼───────────────────┐
      │                   │                   │
   Grocery              Ride               Future
   Module               Module             Modules
      │                   │                   │
      └───────────────────┼───────────────────┘
                          │
                    Provider Layer
```

The shared platform provides capabilities that multiple domains can reuse.

Each domain owns its own business behaviour.

---

## 6. Shared Platform Capabilities

Capabilities that may be shared across multiple comparison domains include:

- Application navigation
- Customer location
- Networking
- Configuration
- Logging
- Error handling
- Analytics
- Caching infrastructure
- Theme
- Shared UI components
- Common utilities
- Security mechanisms

A capability should become shared because multiple domains genuinely need it.

It should not be placed in the platform merely because it might theoretically be reusable someday.

---

## 7. Domain Modules

Each comparison domain should remain conceptually independent.

Examples:

```text
Grocery
Ride
Food
Pharmacy
Hotels
Flights
```

A domain owns the business concepts specific to that comparison problem.

For example, Grocery may understand:

- Product
- Brand
- Quantity
- MRP
- Selling Price
- Savings
- Retailer
- Delivery Time

Ride may eventually understand:

- Pickup
- Destination
- Provider
- Vehicle Type
- Fare
- ETA
- Pickup Time

Grocery should not need to understand ride fares.

Ride should not need to understand grocery MRP.

---

## 8. Domain Isolation

Domain-specific behaviour belongs inside the relevant domain.

A module may contain its own:

- Models
- Services
- Repositories
- Screens
- Widgets
- Business rules
- Provider connectors

Where practical, changes to one domain should not require changes to unrelated domains.

This reduces coupling and makes future expansion safer.

---

## 9. Shared Does Not Mean Global

Not everything reusable belongs in a global shared layer.

A component should be shared when:

- Multiple domains genuinely require it
- Its behaviour is domain-independent
- Sharing reduces duplication without creating coupling

A Grocery-specific comparison table should remain in Grocery even if another future module might someday need something visually similar.

Premature sharing can create unnecessary abstraction.

---

## 10. Comparison Pattern

Although individual domains differ, they may follow a common conceptual pattern:

```text
Customer Intent
      ↓
Context
      ↓
Search / Request
      ↓
Provider Sources
      ↓
Data Retrieval
      ↓
Normalization
      ↓
Entity Matching
      ↓
Comparison
      ↓
Presentation
      ↓
Customer Selection
      ↓
Provider Destination
```

Not every future domain must implement this pipeline identically.

It represents a reusable architectural concept rather than a mandatory technical framework.

---

## 11. Grocery Conceptual Flow

For Grocery:

```text
Customer
    ↓
Delivery Location
    ↓
Search "Milk"
    ↓
Grocery Search
    ↓
Retailer Sources
    ↓
Retailer Product Data
    ↓
Normalization
    ↓
Product Matching
    ↓
Grouped Products
    ↓
Retailer Offers
    ↓
Price-Ordered Comparison
    ↓
Customer Selects Retailer
    ↓
Retailer App / Website
```

IRYA assists with comparison.

The retailer remains responsible for the transaction.

---

## 12. Grocery Domain Responsibilities

The Grocery domain is responsible for:

- Grocery search behaviour
- Grocery product representation
- Brand and quantity representation
- Retailer offer representation
- Grocery product matching
- Grocery comparison behaviour
- Grocery sorting
- Grocery-specific presentation
- Retailer continuation behaviour

It should not contain unrelated future Ride logic.

---

## 13. Provider Connectors

External providers should be treated as replaceable integrations rather than architectural foundations.

Conceptually:

```text
Grocery Domain
     │
     ├── Retailer Connector A
     ├── Retailer Connector B
     ├── Retailer Connector C
     └── Retailer Connector N
```

The Grocery experience should not need major redesign merely because:

- A retailer changes its interface
- A retailer integration is removed
- A retailer is added
- One retailer becomes temporarily unavailable

Provider-specific complexity should be isolated wherever practical.

---

## 14. Connector Responsibility

A provider connector may be responsible for translating provider-specific behaviour into IRYA's internal representation.

Conceptually:

```text
Provider-Specific Data
        ↓
Provider Connector
        ↓
IRYA Internal Representation
```

This protects the rest of the system from unnecessary provider-specific details.

Exact connector implementation will be defined in Technical Architecture.

---

## 15. Provider Independence

IRYA should avoid making any single provider a structural dependency of the platform.

If one retailer becomes unavailable, other retailer comparisons should continue where practical.

Similarly, future Ride comparison should not depend architecturally on one ride provider.

The comparison platform should survive changes in provider participation.

---

## 16. Internal Data Representation

IRYA should use internal domain models rather than allowing raw provider structures to flow directly throughout the application.

For Grocery, conceptual models may include:

```text
GroceryProduct

RetailerOffer

Retailer

LocationContext

SearchResult
```

Provider-specific data is translated into these internal concepts.

This creates consistency across retailer sources.

---

## 17. Source Fidelity

Normalization must not destroy meaningful differences between providers.

For example, if retailers display different:

- MRP
- Selling Price
- Savings
- Delivery Time

those values should remain associated with their respective retailer offers.

Normalization means creating a consistent structure.

It does not mean forcing different source values to become identical.

---

## 18. Product Matching

Product matching is a critical Grocery capability.

Retailers may represent the same product differently.

Example:

```text
Nandini Toned Milk 500 ml
```

and:

```text
Nandini Toned Milk 500ML Pouch
```

may represent the same underlying product.

IRYA may need to evaluate attributes such as:

- Brand
- Product Name
- Variant
- Quantity
- Unit
- Pack Count
- Category
- Product identifiers where available

Matching must prioritize correctness over aggressive grouping.

> When matching confidence is insufficient, keep products separate.

False comparison is more damaging than incomplete comparison.

---

## 19. Comparison Engine

The comparison capability should operate on normalized internal data.

Conceptually:

```text
Normalized Offers
       ↓
Product Grouping
       ↓
Comparison Logic
       ↓
Ordered Results
```

For the Grocery MVP, an important comparison behaviour is:

```text
Lowest Selling Price
```

The comparison layer should not silently introduce recommendation logic that is not defined by Product.

---

## 20. Search Architecture

Search should represent customer intent rather than provider-specific navigation.

The customer searches IRYA.

IRYA determines which relevant domain and provider sources participate.

For Grocery:

```text
"Milk"
   ↓
Grocery Search
   ↓
Multiple Retailer Sources
```

The customer should not have to execute separate searches for every retailer.

---

## 21. Location Architecture

Location is a shared platform concern because multiple future modules may require it.

Examples:

### Grocery

Delivery location affects:

- Availability
- Price
- Delivery Time

### Ride

Location affects:

- Pickup
- Destination
- Provider availability
- Fare
- ETA

The platform should therefore support a reusable location context while allowing each domain to interpret that context according to its needs.

---

## 22. Navigation Architecture

IRYA should support navigation between independent modules without tightly coupling them.

Conceptually:

```text
IRYA Shell
   │
   ├── Grocery
   ├── Ride
   ├── Food
   └── Future
```

The exact customer navigation model may eventually use:

- Tabs
- Home modules
- Search-driven navigation
- Another validated interaction pattern

Architecture should support multiple modules without prematurely fixing the final UX.

---

## 23. Single Application Direction

The preferred long-term direction is one IRYA application containing multiple comparison capabilities.

This provides potential benefits such as:

- One installation
- Shared customer context
- Shared location
- Consistent experience
- Common brand
- Lower customer friction

This remains a product and architecture direction rather than a requirement to implement future modules during Grocery MVP development.

---

## 24. Presentation Separation

Business logic should not be unnecessarily embedded directly inside UI widgets.

Conceptually:

```text
UI
 ↓
Application / Domain Logic
 ↓
Repository / Service
 ↓
Data Source
```

This makes behaviour easier to:

- Test
- Change
- Reuse
- Understand

Exact Flutter state-management patterns will be defined separately.

---

## 25. Data Source Separation

The application should not assume that data will always come from one source type.

During development, data may come from:

```text
Mock Data
```

Later:

```text
Backend APIs
```

Potentially:

```text
Provider Integrations
Cache
Database
Partner Feeds
```

Domain behaviour should not need complete redesign when the source changes.

---

## 26. Mock-to-Real Data Transition

The Grocery MVP currently uses mock information to validate product behaviour and UI.

The architecture should make the transition:

```text
Mock Repository
      ↓
Real Repository
```

without requiring the presentation layer to be rewritten.

Mock data is a development mechanism.

It is not part of the long-term data architecture.

---

## 27. Backend Direction

Long-term provider aggregation should not depend on embedding sensitive provider integration logic directly inside the customer application.

Conceptually:

```text
Flutter Application
        ↓
IRYA Backend / API Layer
        ↓
Provider Integration Layer
        ↓
External Providers
```

The backend may provide:

- Aggregation
- Normalization
- Product matching
- Caching
- Security
- Rate control
- Provider isolation
- Observability

Exact implementation belongs in Technical Architecture.

---

## 28. Security Boundary

Sensitive credentials and protected provider-access mechanisms must remain outside the customer application where appropriate.

The mobile application should not contain secrets that allow unauthorized access to backend or provider systems.

Security architecture will be defined separately.

---

## 29. Caching Direction

Comparison information may benefit from caching because:

- External sources may be slow
- Provider access may be rate limited
- Repeated searches may occur
- Aggregation may be expensive

However, Grocery information can change quickly.

Therefore caching must account for:

- Freshness
- Expiration
- Location
- Product
- Retailer
- Retrieval time

Caching must never silently convert stale information into apparently live information.

---

## 30. Failure Isolation

A provider integration should fail independently where practical.

Conceptually:

```text
Retailer A   ✓
Retailer B   ✓
Retailer C   ✕
Retailer D   ✓
```

should be capable of producing:

```text
Results from A, B and D

C unavailable / omitted with appropriate transparency
```

rather than:

```text
Entire comparison failed
```

This principle improves resilience.

---

## 31. Observability

As real integrations are introduced, IRYA should be able to understand system behaviour.

Future observability should include appropriate:

- Logs
- Error tracking
- Integration health
- Latency
- Cache behaviour
- Search success
- Provider failures

Observability should be designed to support diagnosis without exposing sensitive customer information.

---

## 32. Analytics Separation

Product analytics should help answer questions such as:

- What do customers search for?
- Which comparisons are useful?
- Where do customers abandon?
- Which retailer offers receive continuation clicks?
- Which searches return no results?

Analytics should remain conceptually separate from core business logic.

The product should continue to function if analytics collection fails.

---

## 33. Configuration

Provider availability and platform behaviour may eventually require configuration.

Examples:

- Enabled retailers
- Supported cities
- Supported modules
- Feature flags
- Cache policy
- Integration endpoints

Configuration should not require unnecessary application releases for every operational change where a safer configurable mechanism is appropriate.

---

## 34. Scalability

IRYA should scale incrementally.

Scalability includes more than traffic.

The architecture should consider growth in:

- Customers
- Searches
- Retailers
- Products
- Locations
- Comparison domains
- Engineering team size

The design should remain understandable as the system grows.

---

## 35. Maintainability

Maintainability is a first-class architectural requirement.

Prefer:

- Clear interfaces
- Small responsibilities
- Domain isolation
- Explicit models
- Testable logic
- Replaceable integrations

Avoid unnecessary cleverness.

A future engineer should be able to understand why a component exists and what it owns.

---

## 36. Testability

Important domain behaviour should be testable without requiring the full user interface or live external providers.

Examples include:

- Product matching
- Price ordering
- Offer grouping
- Availability handling
- Normalization
- Location-specific behaviour

Provider connectors should be testable independently where practical.

---

## 37. Architecture Dependency Direction

Dependencies should generally move inward toward stable domain contracts rather than outward toward volatile providers.

Conceptually:

```text
UI
 ↓
Domain
 ↓
Repository Contract
 ↑
Provider Implementation
```

The domain should define what it needs.

Provider implementations should satisfy those needs.

The domain should not be redesigned around every provider's raw data format.

---

## 38. Proposed Long-Term Source Structure

The exact Flutter structure may evolve, but the architectural direction is conceptually:

```text
lib/
│
├── platform/
│   ├── location/
│   ├── navigation/
│   ├── network/
│   ├── analytics/
│   ├── configuration/
│   └── logging/
│
├── shared/
│   ├── theme/
│   ├── widgets/
│   └── utilities/
│
└── modules/
    │
    ├── grocery/
    │   ├── models/
    │   ├── data/
    │   ├── services/
    │   ├── screens/
    │   └── widgets/
    │
    ├── ride/
    │
    └── future/
```

This is directional rather than an instruction to reorganize the current codebase immediately.

Migration should occur only when it creates practical value.

---

## 39. Architecture Evolution

Architecture should evolve through deliberate decisions.

A significant architecture change should answer:

- What problem are we solving?
- Why does the current architecture no longer satisfy it?
- What alternatives were considered?
- What complexity does the new approach introduce?
- What migration is required?
- What future constraint does it remove?

Significant decisions should be recorded in the Decision Log.

---

## 40. Technology Independence

This Architecture Vision intentionally avoids making the platform dependent on specific technologies.

Current implementation may use Flutter.

Future technical choices may include particular:

- Backend frameworks
- Databases
- Cloud providers
- API technologies
- Analytics platforms
- Caching systems

Those are implementation decisions.

The architecture principles should survive reasonable technology changes.

---

## 41. Grocery MVP Constraint

The architecture must not become an excuse to delay Grocery MVP validation.

We do not need to build:

- Ride infrastructure
- Hotel infrastructure
- Flight infrastructure
- Generic engines for every imaginable comparison domain

before Grocery works.

The Grocery MVP should use the smallest architecture that:

1. Meets current requirements.
2. Maintains clean domain boundaries.
3. Allows reasonable future extension.

---

## 42. Future Ride Compatibility

Ride is the most clearly identified future comparison domain.

Conceptually:

```text
Customer
    ↓
Pickup + Destination
    ↓
Ride Providers
    ↓
Fare / ETA / Vehicle Options
    ↓
Comparison
    ↓
Customer Selects Provider
    ↓
Provider App
```

Potential providers may include services such as Uber, Ola, Rapido, Namma Yatri, Quick Ride, and others.

Their inclusion here is illustrative and does not imply current integration access, partnership, or launch commitment.

Ride should become a separate module using shared platform capabilities rather than being embedded inside Grocery.

---

## 43. Architecture Principles

### Principle 1 — Customer Trust

Architectural decisions must support accurate and transparent customer information.

### Principle 2 — Domain Isolation

Business domains should remain independently understandable.

### Principle 3 — Provider Isolation

External provider changes should be contained wherever practical.

### Principle 4 — Shared Platform, Not Shared Business Logic

Platform capabilities may be shared.

Domain-specific business rules remain within their domain.

### Principle 5 — Source Fidelity

Normalization must preserve meaningful provider differences.

### Principle 6 — Graceful Failure

One provider failure should not unnecessarily destroy the complete comparison.

### Principle 7 — Replaceability

Volatile external integrations should be replaceable.

### Principle 8 — Testability

Important business behaviour should be testable independently.

### Principle 9 — Simplicity

Use the simplest architecture that meets current requirements without blocking foreseeable growth.

### Principle 10 — Extension Over Rewrite

Future modules should primarily extend the platform rather than force existing domains to be rewritten.

---

## 44. Architecture Decision Test

Before introducing a major architectural component, ask:

1. What current problem does this solve?
2. Does the MVP actually require it?
3. Does it reduce or increase coupling?
4. Can it be tested?
5. Can it be replaced?
6. Does it preserve domain boundaries?
7. Does it improve reliability, maintainability, security, or customer value?
8. Is there a simpler solution?

If the only justification is:

> "We might need it someday."

that is usually insufficient.

---

## 45. Architecture Success

The architecture is successful if IRYA can:

- Deliver Grocery without unnecessary complexity
- Add retailer sources without rewriting Grocery
- Change data sources without rewriting the UI
- Handle provider failures independently
- Add a future Ride module without embedding Ride logic inside Grocery
- Share genuine platform capabilities
- Maintain trustworthy source-specific information
- Remain understandable to future engineers

Architecture exists to enable the product.

It is not the product itself.

---

## 46. Final Architecture Principle

The long-term architectural objective can be summarized as:

> **One IRYA platform. Independent comparison domains. Shared platform capabilities. Replaceable providers. Customer trust throughout.**

Every significant architecture decision should move IRYA toward that objective without unnecessarily complicating today's product.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-001 — Founder's Note
- DOC-002 — Product Requirements Document
- 04_DECISIONS.md
- 06_PRODUCT_MANIFESTO.md
- 08_API_SPECIFICATION.md
- 10_TECHNICAL_ARCHITECTURE.md
- 11_DATA_DICTIONARY.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Defined IRYA's modular comparison-platform architecture, domain isolation, provider connectors, shared capabilities, Grocery data flow, resilience principles, and future-module direction |