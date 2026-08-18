# IRYA Technical Architecture

| Field | Value |
|---|---|
| Document ID | DOC-010 |
| Category | Engineering |
| Version | 1.0 |
| Status | Active |
| Owner | Engineering |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | Before Real Retailer Integration |

---

## 1. Purpose

This document defines the technical architecture for IRYA.

It translates the Architecture Vision into an implementable engineering structure.

The architecture must support two realities:

1. IRYA Grocery must remain simple enough to build and validate quickly.
2. IRYA may later support additional comparison domains such as Ride without requiring the application to be rebuilt from scratch.

This document describes:

- Application architecture
- Module boundaries
- Data flow
- Domain models
- Repository pattern
- Mock-data architecture
- Future backend architecture
- Provider connectors
- Search orchestration
- Product matching
- Caching
- Error handling
- Security
- Observability
- Testing
- Evolution from prototype to production

---

# PART I — ARCHITECTURAL APPROACH

## 2. Architecture Objective

IRYA should use:

> **A modular application architecture with replaceable data sources and clearly separated comparison domains.**

The architecture should remain understandable.

IRYA should not introduce infrastructure or abstraction without a current or reasonably foreseeable requirement.

---

## 3. Current Technology

The current customer application is being developed using:

```text
Flutter
Dart
```

Flutter is currently appropriate because IRYA is intended primarily as a mobile application and may need to support multiple mobile platforms.

This is an implementation choice.

It is not a permanent product constraint.

---

## 4. Current Development Stage

IRYA is currently in:

```text
Prototype / MVP Development
```

Current retailer information is mock data.

Therefore, the immediate architecture does not require the complete production backend.

The application should nevertheless be structured so that mock data can later be replaced without rebuilding the customer experience.

---

## 5. Architecture Evolution

The intended evolution is:

```text
STAGE 1

Flutter App
    ↓
Mock Repository
    ↓
Mock Retailer Data
```

then:

```text
STAGE 2

Flutter App
    ↓
Repository
    ↓
IRYA Backend API
    ↓
Provider Connectors
    ↓
Retailer Sources
```

The Flutter UI should not need major redesign during this transition.

---

# PART II — APPLICATION STRUCTURE

## 6. Application Layers

The application should conceptually separate:

```text
Presentation
     ↓
Domain / Application Logic
     ↓
Repository
     ↓
Data Source
```

Each layer has a different responsibility.

---

## 7. Presentation Layer

The Presentation layer contains customer-facing Flutter components.

Examples:

- Screens
- Widgets
- Search fields
- Product cards
- Retailer comparison rows
- Loading states
- Error states

Presentation should focus primarily on:

> What should the customer see?

It should avoid owning complex retailer or comparison logic.

---

## 8. Domain Layer

The Domain layer represents IRYA's business concepts and rules.

For Grocery, examples include:

```text
GroceryProduct
RetailerOffer
Retailer
LocationContext
SearchResult
```

Domain logic may include:

- Product grouping
- Price ordering
- Availability interpretation
- Search behaviour
- Product matching rules

Domain concepts should not depend directly on Flutter widgets.

---

## 9. Repository Layer

The Repository layer provides data to the domain/application.

The UI should ask for Grocery information without needing to know whether it came from:

- Mock data
- Backend
- Cache
- Retailer integration
- Database

Conceptually:

```text
UI
 ↓
Grocery Repository
 ↓
Data Source
```

---

## 10. Data Source Layer

A Data Source is responsible for obtaining information.

During prototype development:

```text
Mock Data Source
```

Later:

```text
IRYA API Data Source
```

The implementation changes.

The customer-facing contract should remain stable wherever practical.

---

# PART III — MODULE STRUCTURE

## 11. Domain Modules

IRYA should eventually support domain-oriented modules.

Conceptually:

```text
IRYA
│
├── Platform
│
├── Grocery
│
├── Ride
└── Future Modules
```

Each module owns its business-specific behaviour.

---

## 12. Grocery Module

The Grocery module owns concepts such as:

- Grocery search
- Grocery products
- Retailer offers
- Grocery comparison
- Product matching
- Grocery-specific sorting
- Grocery result presentation

---

## 13. Future Ride Module

A future Ride module may own:

- Pickup
- Destination
- Fare
- ETA
- Vehicle category
- Ride provider offers
- Ride comparison

Ride logic must not be embedded into Grocery simply because both are comparison products.

---

## 14. Shared Platform Capabilities

Capabilities may be shared when genuinely domain-independent.

Potential examples:

```text
Location
Navigation
Networking
Configuration
Analytics
Logging
Theme
Error Handling
```

Shared capability does not mean all code should become shared.

---

# PART IV — PROPOSED FLUTTER STRUCTURE

## 15. Directional Source Structure

As IRYA grows, the preferred structure is conceptually:

```text
lib/
│
├── app/
│   ├── app.dart
│   └── routes.dart
│
├── platform/
│   ├── location/
│   ├── network/
│   ├── analytics/
│   ├── logging/
│   └── configuration/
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
    │   ├── repositories/
    │   ├── data/
    │   ├── services/
    │   ├── screens/
    │   └── widgets/
    │
    └── ride/
```

This is a target direction.

It is not an instruction to immediately reorganize working code merely to match the diagram.

---

## 16. Current Repository Compatibility

The existing application currently contains structures such as:

```text
lib/core/
lib/features/
```

This is acceptable during MVP development.

Architecture should evolve when restructuring creates practical value.

Avoid large folder migrations while important product behaviour is still being validated unless the current structure creates a real development problem.

---

# PART V — GROCERY DOMAIN MODEL

## 17. Grocery Product

A Grocery Product represents the customer-facing product identity.

Conceptually:

```text
GroceryProduct
```

may contain:

```text
id
name
brand
quantity
unit
image
category
offers
```

Example:

```text
Nandini Toned Milk 500 ml
```

---

## 18. Retailer Offer

A Retailer Offer represents one retailer's information for one product in one location.

Conceptually:

```text
RetailerOffer
```

may contain:

```text
retailer
mrp
sellingPrice
displayedSavings
deliveryTime
availability
productUrl
retrievedAt
```

Example:

```text
Retailer: Blinkit
MRP: ₹30
Selling Price: ₹26
Savings: ₹4
Delivery: 10 min
```

---

## 19. Retailer

Retailer identity should be modeled separately from an individual offer where useful.

Conceptually:

```text
Retailer
```

may contain:

```text
id
name
logo
```

Potential future fields may include:

```text
deepLinkScheme
webBaseUrl
enabled
```

Provider credentials must never be stored in this model.

---

## 20. Location Context

Location should be represented as application context rather than scattered strings throughout the code.

Conceptually:

```text
LocationContext
```

may contain:

```text
pincode
locality
city
latitude
longitude
```

Not every field is required during the MVP.

---

## 21. Money Representation

Production monetary values should not rely on floating-point arithmetic where exact currency comparison matters.

Preferred conceptual representation:

```text
minor currency unit
```

Example:

```text
₹26.50
```

may internally be represented as:

```text
2650 paise
```

or through an appropriate Money value object.

This prevents common floating-point calculation errors.

---

# PART VI — GROCERY SEARCH FLOW

## 22. Search Flow

Conceptually:

```text
Customer types "Milk"
        ↓
Search Controller / State
        ↓
Grocery Repository
        ↓
Data Source
        ↓
Product Results
        ↓
Grouping
        ↓
Sorting
        ↓
UI
```

During prototype development, the Data Source is mock data.

Later, it becomes the IRYA backend.

---

## 23. Search State

The Grocery search experience should be capable of representing states such as:

```text
Initial
Loading
Success
Empty
Partial
Error
```

These states should be explicit rather than inferred indirectly from arbitrary widget conditions.

---

## 24. Search Debouncing

When real backend search is introduced, IRYA should avoid sending a network request for every keystroke.

Conceptually:

```text
M
Mi
Mil
Milk
```

should not necessarily generate four external searches.

A short search debounce may be introduced.

Exact timing should be determined during implementation and usability testing.

---

# PART VII — SORTING

## 25. Retailer Offer Sorting

For the Grocery MVP:

```text
RetailerOffer
```

should be sortable by:

```text
Selling Price
```

ascending.

Offers with missing price require explicit handling rather than arbitrary numeric substitution.

---

## 26. Product Sorting

Grouped products may be sorted using:

```text
Lowest Available Retailer Selling Price
```

Example:

```text
Product A → cheapest offer ₹25
Product B → cheapest offer ₹28
Product C → cheapest offer ₹31
```

Result:

```text
Product A
Product B
Product C
```

---

## 27. Sorting Is Not Recommendation

Sorting logic should remain separate from recommendation logic.

The Grocery MVP has:

```text
Sorting
```

but not:

```text
Recommendation Engine
```

---

# PART VIII — MOCK DATA ARCHITECTURE

## 28. Purpose of Mock Data

Mock data exists to validate:

- Customer journey
- UI
- Search
- Product grouping
- Sorting
- Retailer comparison
- Error states

Mock data should deliberately include realistic variation.

---

## 29. Mock Scenarios

Mock Grocery data should include examples where:

- One product exists at several retailers
- Retailers show different MRP
- Retailers show different prices
- Delivery times differ
- One retailer has no product
- One retailer has missing delivery information
- One retailer is unavailable
- Product quantities differ
- Similar product names should not be grouped

This helps expose design and logic problems before real integrations.

---

## 30. Mock Repository

The prototype should preferably access mock data through a repository or service contract.

Avoid allowing screens to directly own large static retailer datasets.

Conceptually:

```text
Search Screen
     ↓
Grocery Repository
     ↓
Mock Grocery Repository
     ↓
Mock Data
```

Later:

```text
Search Screen
     ↓
Grocery Repository
     ↓
API Grocery Repository
     ↓
IRYA Backend
```

---

# PART IX — PRODUCTION BACKEND DIRECTION

## 31. Why a Backend Is Expected

Production provider aggregation should generally occur through an IRYA-controlled backend rather than directly from the mobile application.

Reasons include:

- Credential protection
- Provider isolation
- Data normalization
- Product matching
- Caching
- Rate limiting
- Monitoring
- Configuration
- Security
- Reduced mobile complexity

---

## 32. Conceptual Production Architecture

```text
                   CUSTOMER

                      │
                      ▼

                Flutter App

                      │
                      ▼

                  IRYA API

                      │
                      ▼

               Grocery Service

                      │
          ┌───────────┼───────────┐
          │           │           │
          ▼           ▼           ▼

      Connector A Connector B Connector C

          │           │           │
          ▼           ▼           ▼

      Retailer A  Retailer B  Retailer C
```

---

# PART X — PROVIDER CONNECTORS

## 33. Connector Purpose

Each provider integration should be isolated behind a provider connector.

The connector translates provider-specific behaviour into IRYA's internal representation.

---

## 34. Connector Contract

Conceptually, a Grocery provider connector may support operations such as:

```text
searchProducts
getProductDetails
getAvailability
getDeliveryEstimate
getProductDestination
```

The actual interface depends on provider capabilities.

Not every retailer will necessarily support identical operations.

---

## 35. Provider-Specific Models

Raw provider data should remain inside the relevant connector where practical.

Example:

```text
Retailer A JSON
      ↓
Retailer A Connector
      ↓
IRYA RetailerOffer
```

The rest of Grocery should not need to understand Retailer A's JSON structure.

---

## 36. Provider Failure

A provider connector must be capable of failing independently.

Example:

```text
Blinkit       Success
Zepto         Success
Retailer C    Timeout
BigBasket     Success
```

The Grocery service should be capable of returning successful results while recording the failed provider.

---

# PART XI — SEARCH ORCHESTRATION

## 37. Multi-Provider Search

Production Grocery search may conceptually operate as:

```text
Search Request
     ↓
Grocery Search Orchestrator
     ↓
 ┌───────┬───────┬───────┬───────┐
 ▼       ▼       ▼       ▼
A       B       C       D
 │       │       │       │
 └───────┴───────┴───────┴───────┘
             ↓
        Normalize
             ↓
          Match
             ↓
          Group
             ↓
           Sort
             ↓
         Response
```

Provider calls should be capable of running concurrently where appropriate.

---

## 38. Timeouts

A slow provider should not indefinitely block the complete comparison.

Each connector should eventually have an appropriate timeout policy.

Timeout values should be based on observed provider behaviour rather than invented prematurely.

---

# PART XII — NORMALIZATION

## 39. Purpose

Providers may use different representations for:

- Product names
- Quantity
- Currency
- Availability
- Delivery estimates
- URLs

Normalization converts these into consistent IRYA structures.

---

## 40. Normalization Does Not Mean Changing Source Meaning

Example:

Retailer A:

```text
MRP ₹30
```

Retailer B:

```text
MRP ₹35
```

Normalization should produce:

```text
RetailerOffer A → MRP ₹30
RetailerOffer B → MRP ₹35
```

not:

```text
Both → MRP ₹30
```

Source fidelity remains intact.

---

# PART XIII — PRODUCT MATCHING

## 41. Matching Objective

The matching system determines whether retailer listings represent the same underlying product.

---

## 42. Matching Inputs

Potential matching attributes include:

```text
Brand
Product Name
Variant
Quantity
Unit
Pack Count
Category
EAN / GTIN / UPC
Provider Product ID
```

Not every attribute will always be available.

---

## 43. Matching Strategy

The initial production strategy should favour deterministic and explainable matching where possible.

More sophisticated matching may be introduced later if necessary.

Possible evolution:

```text
Exact Identifier Match
        ↓
Normalized Attribute Match
        ↓
Confidence-Based Match
```

---

## 44. Matching Safety Rule

The governing rule is:

> **When matching confidence is insufficient, keep products separate.**

Do not optimize for maximum grouping at the expense of correctness.

---

# PART XIV — CACHING AND FRESHNESS

## 45. Why Cache

Provider data may be:

- Slow
- Rate limited
- Expensive to retrieve
- Repeatedly requested

Caching can improve performance and resilience.

---

## 46. Why Cache Carefully

Grocery information may change rapidly.

Examples:

- Price
- Availability
- Delivery estimate
- Promotion

Therefore cached information must have freshness context.

---

## 47. Cache Key

A Grocery cache may eventually consider dimensions such as:

```text
Query
Location
Retailer
Product
```

Exact design belongs to implementation.

---

## 48. Retrieval Timestamp

Retailer offers should support:

```text
retrievedAt
```

This allows the system to understand how old the information is.

---

## 49. Stale Data

If stale data is ever displayed, the system should be capable of communicating that it is not current.

Stale information should not silently masquerade as live information.

---

# PART XV — DEEP LINKING

## 50. Preferred Navigation

When the customer chooses a retailer:

```text
IRYA
 ↓
Exact Retailer Product
```

is preferred.

---

## 51. Destination Model

A retailer offer should support an actionable destination where available.

Potential destination types include:

```text
App Deep Link
Universal Link
Web URL
Retailer Search
Retailer Home
```

---

## 52. Fallback

Conceptually:

```text
Exact Product Link
       ↓ fails
Retailer Search
       ↓ unavailable
Retailer Home
```

Fallback behaviour should remain transparent.

---

# PART XVI — ERROR HANDLING

## 53. Error Categories

The system should distinguish useful error categories.

Examples:

```text
Network Error
Provider Timeout
Provider Unavailable
Invalid Response
No Results
Location Unsupported
Unknown Error
```

These categories may map to simpler customer-facing messages.

---

## 54. Customer Messages

Technical implementation details should not be exposed unnecessarily.

Avoid:

```text
HTTP 502 upstream provider failure
```

Prefer:

```text
Some retailer information is currently unavailable.
```

Technical details belong in logs.

---

## 55. Partial Success

The architecture should explicitly support:

```text
Partial Success
```

This is important for comparison products.

A response containing three functioning providers may still provide substantial customer value even if a fourth fails.

---

# PART XVII — SECURITY

## 56. Secrets

Never place production secrets directly in Flutter source code.

Examples include:

- Provider API secrets
- Private keys
- Database credentials
- Backend administrative credentials

The customer application must be treated as an untrusted environment.

---

## 57. Backend Authentication

The future IRYA API should use appropriate authentication and authorization mechanisms where required.

Exact mechanisms should be selected during production architecture design.

---

## 58. Transport Security

Production network communication should use secure transport.

Sensitive data should not be transmitted through unencrypted channels.

---

## 59. Input Validation

Search, location, provider data, and external responses should be validated appropriately.

External provider data must not automatically be assumed trustworthy simply because it came from an integration.

---

# PART XVIII — PRIVACY

## 60. Data Minimization

IRYA should collect only customer information required for the intended experience.

For example, location information should be collected at the precision required for the relevant comparison capability.

Do not collect additional customer information merely because it might become useful someday.

---

## 61. Logging Privacy

Logs should avoid unnecessarily storing:

- Personal information
- Precise location
- Authentication tokens
- Secrets

Production logging should support diagnosis without becoming an uncontrolled customer-data store.

---

# PART XIX — OBSERVABILITY

## 62. Production Observability

Production architecture should eventually support:

- Application errors
- Backend errors
- Provider failures
- Provider latency
- Search latency
- No-result rate
- Cache hit rate
- Product matching issues
- Deep-link failures

---

## 63. Provider Health

Provider integrations should eventually expose operational health.

Conceptually:

```text
Blinkit Connector       Healthy
Zepto Connector         Healthy
Retailer C Connector    Degraded
BigBasket Connector     Healthy
```

This is operational information, not necessarily customer-facing information.

---

# PART XX — ANALYTICS

## 64. Product Analytics

Useful events may eventually include:

```text
search_started
search_completed
search_no_results
product_viewed
retailer_offer_clicked
location_changed
provider_partial_failure
```

Event naming should be standardized before production analytics implementation.

---

## 65. Analytics Failure

Analytics must not be a critical dependency for comparison.

If analytics fails:

```text
IRYA should continue working.
```

---

# PART XXI — STATE MANAGEMENT

## 66. Current Approach

During early prototype development, simple Flutter state management may be sufficient.

Examples may include:

```text
StatefulWidget
setState
```

There is no requirement to introduce a state-management framework merely because the application may grow later.

---

## 67. Future State Management

As application complexity increases, a more structured approach may become useful.

A state-management solution should be selected when there is a concrete need involving:

- Shared state
- Complex asynchronous flows
- Testability
- State persistence
- Module interaction

The framework should be selected based on requirements at that time.

---

# PART XXII — TESTING

## 68. Testing Strategy

IRYA should eventually use several levels of testing.

```text
Unit Tests
Widget Tests
Integration Tests
Connector Tests
End-to-End Tests
```

Not every prototype feature requires every test type immediately.

Testing investment should increase as functionality becomes production-critical.

---

## 69. High-Value Unit Tests

Important early tests include:

- Lowest-price sorting
- Missing-price handling
- Product grouping
- Product matching
- Availability interpretation
- Savings representation

---

## 70. Connector Tests

Each production provider connector should be testable independently.

Provider-specific failures should be reproducible without requiring the complete customer application.

---

## 71. Contract Testing

Where feasible, connector and API contracts should be tested so provider changes are detected before silently corrupting comparison data.

---

# PART XXIII — PERFORMANCE

## 72. Performance Principle

Comparison should feel fast enough for everyday use.

However, performance targets should be based on actual architecture and customer expectations.

Do not create arbitrary millisecond targets before real integration behaviour is understood.

---

## 73. Progressive Results

Future production architecture may consider progressive result display if provider latency differs significantly.

Example:

```text
Retailer A result arrives
        ↓
Display
        ↓
Retailer B arrives
        ↓
Update
```

This is a future option.

It should not be implemented unless it improves the customer experience without creating confusing result movement.

---

# PART XXIV — CONFIGURATION

## 74. Runtime Configuration

Production IRYA may require configurable values such as:

- Enabled retailers
- Supported locations
- Feature flags
- API endpoints
- Cache settings
- Module availability

Configuration should be separated from hard-coded business behaviour where operational flexibility is valuable.

---

## 75. Feature Flags

Feature flags may eventually support controlled rollout.

Example:

```text
Grocery → Enabled
Ride → Disabled
New Retailer → Beta Users Only
```

Feature flags should be introduced only when there is a real rollout requirement.

---

# PART XXV — FUTURE MODULE EXPANSION

## 76. Adding Ride

A future Ride module should use shared platform capabilities but own Ride-specific logic.

Conceptually:

```text
lib/modules/ride/
│
├── models/
├── repositories/
├── services/
├── screens/
└── widgets/
```

---

## 77. Shared Location

Grocery may interpret location as:

```text
Delivery Location
```

Ride may interpret location as:

```text
Pickup
Destination
```

The platform can share location capability without forcing both domains into the same business model.

---

## 78. Shared Provider Pattern

The provider-connector pattern may also apply to Ride.

Conceptually:

```text
Ride Domain
    ↓
Ride Provider Connectors
    ↓
Supported Ride Providers
```

The Grocery connector implementation should not be reused blindly.

Only the architectural pattern is shared.

---

# PART XXVI — DEPLOYMENT DIRECTION

## 79. Prototype Deployment

During prototype development, deployment requirements should remain minimal.

The objective is rapid product validation.

---

## 80. Production Deployment

Before production launch, define:

- Development environment
- Test environment
- Production environment
- Backend deployment
- Secrets management
- Monitoring
- Rollback
- Release process

Specific cloud technology should be selected when backend requirements are sufficiently known.

---

# PART XXVII — TECHNICAL DEBT

## 81. Technical Debt Principle

Some shortcuts are acceptable during prototype development.

Unknown shortcuts are dangerous.

When intentionally taking a shortcut:

1. Understand why.
2. Understand the consequence.
3. Record significant debt.
4. Resolve it before it threatens reliability or development speed.

---

## 82. Avoid Premature Refactoring

Do not repeatedly restructure working code merely to achieve theoretical architectural purity.

Refactor when:

- Current code prevents required behaviour
- Testing becomes difficult
- Duplication becomes significant
- Provider replacement becomes difficult
- Module boundaries become unclear

Architecture serves delivery.

---

# PART XXVIII — CURRENT IMPLEMENTATION PRIORITY

## 83. Immediate Technical Work

The next technical implementation should remain inside the Flutter Grocery prototype.

Priority sequence:

```text
RetailerOffer Model
        ↓
Realistic Mock Offers
        ↓
Product + Offers Structure
        ↓
Generic Search
        ↓
Same-Page Comparison
        ↓
Lowest-Price Sorting
        ↓
Retailer Logos
        ↓
Retailer Action
        ↓
UI States
```

---

## 84. What We Should Not Build Yet

Do not currently build:

- Production backend
- Database cluster
- Microservices
- Kubernetes
- Event streaming
- AI recommendation engine
- Ride backend
- Multi-region infrastructure
- Complex distributed caching

None of these are currently required to validate Grocery.

---

# PART XXIX — ARCHITECTURAL DECISION TRIGGERS

## 85. Introduce Backend When

A backend becomes necessary when real provider aggregation requires capabilities such as:

- Protected credentials
- Server-side provider access
- Normalization
- Matching
- Caching
- Rate limiting
- Monitoring

---

## 86. Introduce Database When

Persistent storage should be introduced when there is a defined need such as:

- Product catalog persistence
- Provider mapping
- Customer accounts
- Search history
- Analytics processing
- Configuration
- Matching metadata

Do not introduce a database simply because production applications usually have one.

---

## 87. Introduce Advanced State Management When

Introduce structured state management when Flutter application complexity makes `setState` materially difficult to maintain or test.

---

## 88. Introduce Additional Services When

Split backend components only when:

- Independent scaling is required
- Independent deployment provides real value
- Reliability boundaries require separation
- Team ownership requires separation

Do not begin with microservices by default.

---

# PART XXX — ARCHITECTURE SUCCESS CRITERIA

## 89. Grocery Architecture Is Successful When

The architecture allows us to:

- Search generic Grocery needs
- Represent multiple products
- Group retailer offers
- Preserve retailer-specific data
- Sort reliably
- Handle missing data
- Replace mock data with real data
- Isolate provider failures
- Test important business logic
- Maintain understandable code

---

## 90. Platform Architecture Is Successful When

A future module such as Ride can be introduced primarily by adding:

```text
New Domain Module
+
New Provider Connectors
```

rather than rewriting Grocery.

---

## 91. Final Technical Principle

IRYA's technical architecture should remain:

> **Simple enough to build today, structured enough to extend tomorrow, and trustworthy enough to support real customer decisions.**

Technology is successful when customers do not need to think about it.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-004 — Product Decisions
- DOC-005 — Decision Log
- DOC-009 — Product Roadmap
- 08_API_SPECIFICATION.md
- 11_DATA_DICTIONARY.md
- 12_UI_UX_GUIDELINES.md
- CURRENT_STATUS.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established the initial technical architecture covering Flutter layering, Grocery domain models, repositories, mock-to-production transition, backend direction, provider connectors, normalization, matching, caching, resilience, security, testing, and future module expansion |