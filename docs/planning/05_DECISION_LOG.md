# IRYA Decision Log

| Field | Value |
|---|---|
| Document ID | DOC-005 |
| Category | Planning |
| Version | 1.0 |
| Status | Active |
| Owner | Product & Engineering |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | Before MVP Beta |

---

## 1. Purpose

This document preserves the reasoning behind significant IRYA product and architecture decisions.

It answers:

> **Why did we decide this?**

The current approved decision state is maintained in:

```text
04_DECISIONS.md
```

This Decision Log preserves:

- Context
- Problem
- Alternatives considered
- Reasoning
- Final decision
- Consequences
- Related decision IDs
- Future reconsideration triggers

The purpose is organizational memory.

Future team members should be able to understand why IRYA behaves the way it does without depending on verbal history.

---

## 2. How to Use This Log

Each significant decision record uses an identifier:

```text
DL-0001
DL-0002
DL-0003
```

These are Decision Log Record IDs.

Individual approved product decisions continue to use:

```text
DEC-0001
DEC-0002
```

One Decision Log record may explain several related approved decisions.

Example:

```text
DL-0003

Related Decisions:
DEC-0004
DEC-0005
DEC-0006
```

This avoids creating multiple repetitive historical entries for decisions that originated from the same discussion.

---

## 3. Decision Status

Decision Log records may use:

| Status | Meaning |
|---|---|
| Active | Decision remains applicable |
| Superseded | A later decision replaced it |
| Reconsidering | Decision is currently under review |
| Rejected | Option was considered but not adopted |

Historical records should not be deleted merely because a decision changes.

---

# Decision Records

---

## DL-0001 — IRYA Will Be a Comparison Platform

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Product Strategy |
| Related Decisions | DEC-0001, DEC-0002, DEC-0003 |
| Owner | Product |

### Context

IRYA began with Grocery comparison.

During product discussions, it became clear that the underlying customer problem was not uniquely a Grocery problem.

Customers repeatedly perform similar comparison work across multiple service categories.

Examples include:

- Grocery
- Ride
- Food Delivery
- Pharmacy
- Hotels
- Flights

The common problem is:

> Customers repeatedly visit multiple provider applications to gather information before making one decision.

### Options Considered

#### Option A — Build IRYA Only as a Grocery Application

Advantages:

- Narrower scope
- Simpler initial architecture
- Easier product positioning during MVP

Disadvantages:

- Architecture may become unnecessarily Grocery-specific
- Future comparison domains may require separate applications or significant redesign

#### Option B — Build Multiple Independent IRYA Applications

Example:

```text
IRYA Grocery
IRYA Ride
IRYA Food
```

Advantages:

- Strong domain separation
- Each application can evolve independently

Disadvantages:

- Customers install multiple IRYA applications
- Shared capabilities may be duplicated
- Brand and customer relationship become fragmented

#### Option C — One Comparison Platform With Independent Modules

Example:

```text
IRYA
│
├── Grocery
├── Ride
├── Food
├── Pharmacy
└── Future Modules
```

Advantages:

- One customer relationship
- Shared platform capabilities
- Independent business domains
- Easier future expansion
- Reduced customer installation friction

### Decision

Adopt Option C.

IRYA will be architected as a comparison platform.

Grocery remains the first implementation and validation domain.

### Reasoning

The underlying customer problem is broader than Grocery, but building every domain immediately would create unnecessary scope.

Therefore:

> Think platform. Build Grocery first.

### Consequences

Positive:

- Future modules have an architectural home.
- Shared platform capabilities can emerge over time.
- Grocery does not define the entire company.

Risk:

- Platform thinking could create premature abstraction.

Mitigation:

- Do not build future modules until justified.
- Do not generalize functionality merely because another module may someday need it.

### Reconsider If

- Grocery validation demonstrates that the comparison concept does not extend meaningfully beyond Grocery.
- Future domains require fundamentally incompatible customer experiences.
- A multi-application strategy becomes clearly superior for technical or commercial reasons.

---

## DL-0002 — Grocery Will Be the First Validation Domain

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Product Scope |
| Related Decisions | DEC-0003, DEC-0048, DEC-0049 |
| Owner | Product |

### Context

A future Ride comparison concept was identified involving providers such as:

- Uber
- Ola
- Rapido
- Namma Yatri
- Quick Ride

The Ride concept fits the broader IRYA comparison philosophy.

However, implementing Grocery and Ride simultaneously would significantly increase product and integration complexity.

### Options Considered

#### Option A — Build Grocery and Ride Together

Advantages:

- Demonstrates platform breadth early
- Tests architecture across multiple domains

Disadvantages:

- Splits product focus
- Introduces two different integration problems
- Delays Grocery validation
- Makes failure analysis harder

#### Option B — Complete Grocery Before Building Ride

Advantages:

- Clear MVP
- Faster learning
- Lower implementation complexity
- Grocery lessons can improve Ride

### Decision

Adopt Option B.

Grocery is the first validation domain.

Ride remains an explicitly recognized future module.

### Reasoning

The purpose of the MVP is learning.

Adding another comparison domain before proving the first would increase complexity without necessarily increasing learning quality.

### Consequences

- No Ride implementation during Grocery MVP.
- Architecture should avoid blocking Ride.
- Ride ideas should be preserved in planning documentation rather than implemented prematurely.

### Reconsider If

Grocery reaches sufficient product validation to justify expansion.

---

## DL-0003 — Grocery Search Will Be Need-First

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Search Experience |
| Related Decisions | DEC-0004, DEC-0005, DEC-0006 |
| Owner | Product |

### Context

An early implementation assumed products could be presented primarily as specific branded items.

Product discussion identified that grocery customers frequently begin with a generic need.

Examples:

```text
Milk
Wheat
Rice Flour
Eggs
Bread
Oil
```

A customer wanting Milk may not have decided:

- Which brand
- Which retailer
- Which specific product

before beginning the search.

### Options Considered

#### Option A — Brand-First Search

Example:

```text
Search Nandini Milk
```

Advantages:

- Easier product matching
- Smaller result set
- Simpler UI

Disadvantages:

- Assumes the customer already chose a brand
- Reduces discovery
- Does not reflect many everyday grocery searches

#### Option B — Retailer-First Search

Example:

```text
Choose Blinkit
Search Milk
```

Advantages:

- Similar to existing retailer applications

Disadvantages:

- Recreates the problem IRYA is intended to solve
- Customer must still think retailer-by-retailer

#### Option C — Need-First Search

Example:

```text
Milk
```

followed by relevant brands and retailer offers.

### Decision

Adopt Option C.

Generic grocery search is a core requirement.

Specific brand searches remain supported.

### Reasoning

IRYA should organize providers and products around customer intent rather than forcing customers to adopt retailer or brand structure before comparison.

### Consequences

Search must support:

- Generic queries
- Multiple brands
- Multiple products
- Multiple retailer offers

This makes product matching and result presentation more important.

### Reconsider If

Customer research demonstrates that generic search produces unacceptable ambiguity or that another search model produces materially better outcomes.

---

## DL-0004 — Retailer Comparison Will Appear in the Search Journey

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Customer Journey |
| Related Decisions | DEC-0007, DEC-0008 |
| Owner | Product |

### Context

The early prototype used:

```text
Search
    ↓
Product List
    ↓
Tap Product
    ↓
Comparison Screen
    ↓
Retailer Offers
```

This required the customer to select a product before seeing the information IRYA exists to provide.

### Options Considered

#### Option A — Separate Comparison Screen

Advantages:

- Simple screen responsibilities
- More space for retailer information

Disadvantages:

- Additional tap
- Slower comparison
- Customer cannot scan products and retailer offers together

#### Option B — Comparison Within Search Results

Advantages:

- Immediate value
- Fewer interactions
- Easier cross-product scanning
- Better aligned with one-search comparison

### Decision

Adopt Option B.

Retailer comparison information should be visible within the search journey.

### Reasoning

IRYA's primary value is comparison.

Comparison should therefore not be unnecessarily hidden behind another interaction.

### Consequences

Search results become more information-dense.

UI design must balance:

- Product identity
- Retailer information
- Pricing
- Delivery
- Mobile readability

### Reconsider If

Usability testing demonstrates that the resulting search screen becomes too difficult to understand or navigate.

---

## DL-0005 — Group Retailer Offers Under the Same Product

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Product Representation |
| Related Decisions | DEC-0009, DEC-0010, DEC-0011, DEC-0012, DEC-0013 |
| Owner | Product |

### Context

A comparison design initially risked repeating product information for every retailer.

Example:

```text
Nandini Milk 500 ml — Blinkit
Nandini Milk 500 ml — Zepto
Nandini Milk 500 ml — BigBasket
Nandini Milk 500 ml — JioMart
```

This creates unnecessary repetition.

### Options Considered

#### Option A — One Row Per Retailer Listing

Advantages:

- Simple data representation
- Easy implementation

Disadvantages:

- Repeated brand and quantity
- Harder to visually compare retailer offers
- Wastes mobile screen space

#### Option B — Product Once, Retailer Offers Below

Example:

```text
Nandini Toned Milk 500 ml

Blinkit
Zepto
BigBasket
JioMart
```

Advantages:

- Less repetition
- Better information hierarchy
- Easier comparison
- More efficient use of mobile space

### Decision

Adopt Option B.

Product-level information appears once.

Retailer-specific information appears below the product.

### Additional Presentation Decision

Quantity should be included naturally in the product identity.

Preferred:

```text
Nandini Toned Milk 500 ml
```

rather than:

```text
Nandini Toned Milk
Quantity: 500 ml
```

or:

```text
Nandini Toned Milk (500 ml)
```

### Consequences

The data model must distinguish:

```text
Product
```

from:

```text
RetailerOffer
```

A single product may contain multiple retailer offers.

---

## DL-0006 — Product Matching Will Be Conservative

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Product Matching |
| Related Decisions | DEC-0012, DEC-0014 |
| Owner | Product & Engineering |

### Context

Different retailers may describe the same grocery product differently.

Example:

```text
Nandini Toned Milk 500 ml
```

and:

```text
Nandini Toned Milk 500ML Pouch
```

may be identical.

However:

```text
Nandini Toned Milk 500 ml
```

and:

```text
Nandini Full Cream Milk 500 ml
```

are not.

Incorrect grouping would produce misleading price comparisons.

### Options Considered

#### Option A — Aggressive Matching

Attempt to group products whenever names appear similar.

Advantages:

- More comparisons
- Cleaner result presentation

Disadvantages:

- Higher false-match risk
- Incorrect comparisons can damage customer trust

#### Option B — Conservative Matching

Group only when confidence is sufficiently high.

Advantages:

- Higher comparison integrity
- Lower risk of misleading customers

Disadvantages:

- Some equivalent products may appear separately

### Decision

Adopt Option B.

> When uncertain, keep products separate.

### Reasoning

A missed comparison is inconvenient.

A false comparison is misleading.

For IRYA, trust is more important than maximizing grouping rate.

### Consequences

Product matching quality becomes a critical technical capability.

Future matching may use:

- Brand
- Product name
- Variant
- Quantity
- Unit
- Pack count
- Category
- Provider identifiers
- Standard identifiers where available

---

## DL-0007 — Retailer-Specific MRP Will Be Preserved

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Pricing |
| Related Decisions | DEC-0015, DEC-0016, DEC-0035 |
| Owner | Product |

### Context

It was observed that the same product may display different MRP values across retailer applications.

A retailer may display a higher MRP and therefore appear to show greater savings.

IRYA could theoretically attempt to determine a single "correct" MRP.

### Options Considered

#### Option A — Normalize MRP

Display one MRP across all retailers.

Advantages:

- Cleaner comparison
- Easier savings calculation

Disadvantages:

- IRYA would be modifying source information
- Determining authoritative MRP may be difficult
- Customer would no longer see what each retailer actually displays

#### Option B — Preserve Each Retailer's Displayed MRP

Advantages:

- Source fidelity
- Transparent comparison
- IRYA does not become the pricing authority

Disadvantages:

- Customers may see inconsistent MRP values
- Comparison table becomes less visually uniform

### Decision

Adopt Option B.

Each retailer's displayed MRP remains associated with that retailer.

### Reasoning

IRYA's role is initially to show what providers are presenting, not to silently rewrite provider pricing information.

### Consequences

The UI must support retailer-specific:

- MRP
- Selling Price
- Savings

even for the same grouped product.

---

## DL-0008 — Selling Price, Savings, and Delivery Will Remain Source-Specific

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Retailer Information |
| Related Decisions | DEC-0017, DEC-0018, DEC-0019 |
| Owner | Product |

### Context

Retailer applications display different information depending on:

- Product
- Location
- Time
- Inventory
- Promotion
- Delivery capacity

IRYA could calculate or standardize some of these values.

### Decision

For the Grocery MVP, preserve retailer-sourced information where available.

This includes:

- Selling Price
- Retailer-displayed Savings
- Delivery Time
- Availability

### Reasoning

The initial product should focus on:

> Fetch, organize, compare, and display.

not:

> Reinterpret provider pricing.

### Consequences

IRYA must distinguish source-provided information from any future IRYA-generated calculations.

---

## DL-0009 — Grocery Comparison Will Be Location-Aware

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Location |
| Related Decisions | DEC-0020, DEC-0021, DEC-0022 |
| Owner | Product & Engineering |

### Context

Grocery information varies geographically.

The same retailer may show different:

- Products
- Availability
- Prices
- Delivery estimates

for different locations.

### Options Considered

#### Option A — Ignore Location During MVP

Advantages:

- Much simpler implementation

Disadvantages:

- Comparison information may be meaningless
- Retailer serviceability cannot be represented accurately

#### Option B — Establish Location Context

Use location information such as PIN Code, locality, and city.

### Decision

Adopt Option B.

Grocery comparison must be location-aware.

PIN Code is acceptable as an initial location mechanism.

### Consequences

Location becomes part of the search and data-retrieval context.

Changing location may require refreshing all comparison information.

---

## DL-0010 — Lowest Selling Price Will Be the Default Ordering

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Sorting |
| Related Decisions | DEC-0023, DEC-0024, DEC-0025, DEC-0026 |
| Owner | Product |

### Context

Customers may prioritize different attributes.

Potential default ordering options included:

- Brand
- Fastest delivery
- Lowest price
- Retailer
- Product name

The initial target market is expected to contain many price-conscious grocery customers.

### Options Considered

#### Option A — Brand First

Advantages:

- Familiar product browsing
- Useful for brand-loyal customers

Disadvantages:

- Does not prioritize comparison value for price-conscious customers

#### Option B — Fastest Delivery First

Advantages:

- Strong quick-commerce use case

Disadvantages:

- Delivery urgency varies by purchase

#### Option C — Lowest Selling Price First

Advantages:

- Easy to understand
- Objective
- Highly relevant for price-conscious customers

### Decision

Adopt Option C.

Default ordering is Lowest Selling Price.

### Important Qualification

Lowest price is an ordering rule.

It is not an IRYA recommendation.

### Future Direction

Customers may later be allowed to sort by:

- Fastest Delivery
- Brand
- Product Name

### Reconsider If

Customer behaviour demonstrates another default is materially more useful.

---

## DL-0011 — IRYA Will Not Recommend a Retailer in the Grocery MVP

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Recommendations |
| Related Decisions | DEC-0027, DEC-0028 |
| Owner | Product |

### Context

Comparison products often introduce labels such as:

```text
Best
Recommended
Smart Choice
```

This can simplify decision-making.

However, IRYA customers may have different priorities.

### Options Considered

#### Option A — Recommend a Retailer

Potential logic:

- Cheapest
- Fastest
- Combined score

Advantages:

- Simpler customer decision
- Potentially higher engagement

Disadvantages:

- IRYA begins influencing rather than informing
- Recommendation criteria may not match customer priorities
- Creates trust and commercial-bias concerns

#### Option B — Present Information Without Recommendation

### Decision

Adopt Option B for Grocery MVP.

### Reasoning

IRYA's initial differentiation should be trustworthy comparison.

Recommendation intelligence can be reconsidered later if customers genuinely need it and the methodology can be made transparent.

### Consequences

Do not use labels such as:

```text
IRYA Choice
Best Buy
Recommended
```

in the initial Grocery product.

---

## DL-0012 — Retailer Offers Will Link Back to Providers

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Customer Continuation |
| Related Decisions | DEC-0030, DEC-0031, DEC-0032 |
| Owner | Product & Engineering |

### Context

After comparison, the customer needs to act on the selected retailer offer.

IRYA could either:

- Own checkout
- Redirect the customer to the retailer

### Options Considered

#### Option A — IRYA Checkout

Advantages:

- Complete customer journey
- Potential future monetization opportunities

Disadvantages:

- Payments
- Cart complexity
- Inventory synchronization
- Order management
- Refunds
- Fulfillment responsibilities
- Significantly larger regulatory and operational scope

#### Option B — Continue to Retailer

Preferred destination:

```text
Exact Product Page
```

Fallback where appropriate:

```text
Retailer Search
```

then:

```text
Retailer Home
```

### Decision

Adopt Option B.

IRYA compares.

The retailer transacts.

### Consequences

Retailer deep-linking becomes an important product and engineering capability.

IRYA avoids becoming a marketplace during MVP.

---

## DL-0013 — Retailer Logos Will Be Used Where Appropriate

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | UI / Retailer Identity |
| Related Decisions | DEC-0029 |
| Owner | Product |

### Context

Retailer names repeat frequently in comparison results.

Recognizable retailer logos can reduce reading effort and improve scanability.

### Decision

Use retailer logos where:

- Permitted
- Available
- Visually appropriate

Retailer identity must remain accessible if the logo fails to load.

### Consequences

The UI should not rely solely on image recognition.

Accessibility and fallback text remain necessary.

---

## DL-0014 — Missing Information Will Not Be Invented

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Trust |
| Related Decisions | DEC-0033, DEC-0034, DEC-0035 |
| Owner | Product & Engineering |

### Context

External provider information may sometimes be incomplete or unavailable.

A comparison interface can appear cleaner if missing values are estimated or hidden.

However, doing so risks presenting unsupported information as fact.

### Decision

IRYA should communicate missing or unavailable information honestly.

Examples:

```text
Price unavailable
Delivery unavailable
```

One provider failure should not necessarily prevent successful results from other providers.

### Reasoning

Trust is more valuable than visual completeness.

### Consequences

The data model and UI must support:

- Missing values
- Unknown availability
- Partial results
- Provider failure
- Freshness information

---

## DL-0015 — Mandatory Authentication Will Not Block Initial Comparison

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Onboarding |
| Related Decisions | DEC-0038 |
| Owner | Product |

### Context

Customer accounts could support:

- Saved locations
- History
- Preferences
- Alerts

However, requiring registration before comparison introduces friction before the customer experiences IRYA's value.

### Decision

Do not require authentication for the initial comparison journey unless a necessary technical dependency requires it.

### Consequences

Initial onboarding should remain lightweight.

Account functionality can be introduced when customer value justifies it.

---

## DL-0016 — IRYA Will Not Own Grocery Checkout in the MVP

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Transaction Boundary |
| Related Decisions | DEC-0039, DEC-0040, DEC-0041 |
| Owner | Product & Business |

### Context

Once customers compare retailer offers, IRYA could potentially aggregate items into a cart and process the purchase.

This would materially change the product.

### Decision

Grocery MVP excludes:

- IRYA cart
- IRYA payment processing
- IRYA order fulfillment

Retailers retain responsibility for the transaction.

### Reasoning

IRYA's first hypothesis is comparison value.

Checkout introduces an entirely different operational and technical problem before the comparison hypothesis has been validated.

### Consequences

IRYA remains an information and continuation platform during MVP.

---

## DL-0017 — External Providers Will Be Isolated Behind Connectors

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Architecture |
| Related Decisions | DEC-0042, DEC-0043, DEC-0044 |
| Owner | Engineering |

### Context

Different providers may expose information in different formats and through different integration mechanisms.

Embedding provider-specific behaviour throughout the application would create tight coupling.

### Options Considered

#### Option A — Provider Logic Throughout the Application

Advantages:

- Faster for very small prototypes

Disadvantages:

- Difficult to maintain
- Provider changes affect unrelated code
- Harder to test
- Poor scalability

#### Option B — Provider Connector Boundary

Conceptually:

```text
Provider
   ↓
Connector
   ↓
IRYA Internal Model
```

### Decision

Adopt Option B as the architectural direction.

### Consequences

Provider-specific logic should be isolated where practical.

Internal domain behaviour should operate on IRYA models rather than raw provider structures.

---

## DL-0018 — Mock Data Will Be Replaceable

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Data Architecture |
| Related Decisions | DEC-0045, DEC-0046 |
| Owner | Engineering |

### Context

The Grocery UI is currently being built using mock retailer information.

This is useful for validating:

- Search
- Product grouping
- Comparison layout
- Sorting
- Customer journey

However, tightly coupling UI widgets directly to mock data would create rework when real integrations arrive.

### Decision

Mock data is temporary.

Presentation should depend on internal models and repository/service boundaries that can later receive real data.

### Consequences

The intended transition is:

```text
Mock Data
    ↓
Repository Contract
    ↓
UI
```

later becoming:

```text
Real Provider Data
    ↓
Repository Implementation
    ↓
Same Domain / UI Contract
```

---

## DL-0019 — Real Retailer Data Access Requires Explicit Validation

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Integration / Legal |
| Related Decisions | DEC-0047 |
| Owner | Product, Engineering & Business |

### Context

The desired IRYA experience requires current retailer information.

However, a product requirement does not automatically provide technical or legal permission to obtain data from every retailer.

Potential access mechanisms may include:

- Official APIs
- Partner feeds
- Affiliate systems
- Commercial integrations
- Other permitted technical mechanisms

### Decision

Do not assume unrestricted provider access.

Each production integration must be evaluated for:

- Technical feasibility
- Terms and policies
- Commercial arrangements
- Intellectual property
- Privacy
- Applicable law

### Consequences

Mock data can validate UX.

Production launch requires a separate retailer-access strategy.

This issue is a major dependency for the real-data phase.

---

## DL-0020 — Documentation Will Be Part of Product Development

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Governance |
| Related Decisions | DEC-0050, DEC-0051, DEC-0052 |
| Owner | Product & Engineering |

### Context

As IRYA expanded from a Grocery prototype toward a broader platform vision, important decisions began accumulating.

Relying on conversation history alone would eventually cause:

- Lost reasoning
- Repeated debates
- Contradictory implementation
- Difficult onboarding
- Architecture drift

### Options Considered

#### Option A — Document Later

Advantages:

- Maximum immediate coding time

Disadvantages:

- Decisions may be forgotten
- Documentation becomes reconstruction rather than record

#### Option B — Maintain Lightweight Living Documentation

### Decision

Adopt Option B.

Documentation is part of product development.

### Important Qualification

Documentation governance must remain proportional.

A minor text change should not require updating numerous documents.

### Consequences

IRYA maintains:

- Documentation Standards
- Founder's Note
- Product Requirements
- Architecture Vision
- Product Decisions
- Decision Log
- Roadmap
- Technical documentation
- Current Status

as appropriate to the stage of the product.

---

## DL-0021 — Customer Trust Takes Priority Over Artificial Completeness

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Product Philosophy |
| Related Decisions | DEC-0014, DEC-0033, DEC-0034, DEC-0035, DEC-0036, DEC-0037 |
| Owner | Product |

### Context

Several product decisions raised the same underlying trade-off:

- Group uncertain products or leave them separate?
- Normalize retailer MRP or preserve differences?
- Estimate missing information or show it as unavailable?
- Hide provider failures or communicate partial coverage?
- Allow commercial influence to look organic or label it?

### Decision

When choosing between a cleaner-looking comparison and a more truthful comparison:

> Prefer the truthful comparison.

### Reasoning

IRYA's long-term value depends on customer trust.

A comparison platform that appears comprehensive but contains misleading information is more dangerous than one that clearly communicates limitations.

### Consequences

This principle should influence:

- Product matching
- Pricing display
- Savings display
- Delivery estimates
- Availability
- Provider coverage
- Sponsored placement
- Data freshness

---

## DL-0022 — Future Commercial Influence Must Be Transparent

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Business / Product |
| Related Decisions | DEC-0036, DEC-0037 |
| Owner | Product & Business |

### Context

IRYA may eventually develop commercial relationships with retailers or providers.

Possible future models could include:

- Referral commissions
- Affiliate revenue
- Sponsored placement
- Provider partnerships

Commercial relationships create a risk that customers may no longer understand whether result ordering is neutral.

### Decision

Organic comparison should remain neutral.

If sponsored placement is introduced, it must be clearly identifiable.

### Consequences

Revenue strategy should be designed around customer trust rather than hidden influence.

Detailed commercial models belong in Business documentation.

---

## DL-0023 — Architecture Will Support Future Modules Without Building Them Now

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Architecture |
| Related Decisions | DEC-0001, DEC-0002, DEC-0042, DEC-0043, DEC-0044, DEC-0048, DEC-0049 |
| Owner | Product & Engineering |

### Context

Once Ride was identified as a likely future comparison module, there was a risk of either:

- Ignoring future expansion completely, or
- Overbuilding a generic platform before Grocery works

### Decision

Adopt a middle path.

Architecture should preserve:

- Domain isolation
- Shared platform capabilities
- Replaceable provider integrations

without implementing future domains prematurely.

### Governing Principle

> Build Grocery for today without blocking IRYA Platform tomorrow.

### Consequences

Future compatibility is an architectural constraint.

Future functionality is not an MVP requirement.

---

## DL-0024 — Repository and Documentation Structure Will Be Stable

| Field | Value |
|---|---|
| Date | 03-Aug-2026 |
| Status | Active |
| Area | Engineering Operations |
| Related Decisions | DEC-0050, DEC-0051, DEC-0052 |
| Owner | Product & Engineering |

### Context

During Sprint 0, the repository documentation structure evolved several times as:

- Vision documents
- Planning documents
- Engineering documents
- Standards
- Templates
- Business documents

were identified.

Continually reorganizing the repository would eventually become counterproductive.

### Decision

The current documentation structure should now be treated as stable.

New top-level folders or document categories should require a meaningful reason.

### Reasoning

Repository organization exists to support work.

Once the structure is understandable, continued structural optimization provides diminishing returns.

### Consequences

Focus now moves from:

```text
Creating Structure
```

to:

```text
Using Structure
```

and then:

```text
Building Product
```

---

# Decision Summary

The initial IRYA decision baseline can be summarized as:

```text
IRYA is a comparison platform.

Grocery is first.

Search begins with customer need.

Generic search is essential.

Comparison appears directly in the search journey.

Products group multiple retailer offers.

Retailer-specific information remains retailer-specific.

Product matching is conservative.

Location matters.

Lowest Selling Price is the default ordering.

Lowest price is not a recommendation.

IRYA does not recommend retailers in the Grocery MVP.

Customers continue to retailers for transactions.

IRYA does not own Grocery checkout in the MVP.

Missing information is not invented.

Provider failures should be isolated.

Mock data is temporary.

Provider integrations must be replaceable.

Real retailer access requires technical and legal validation.

Future modules must not delay Grocery.

Commercial influence must be transparent.

Documentation preserves organizational memory.

Customer trust takes priority over artificial completeness.
```

---

## Adding Future Decisions

When a significant new decision is made:

1. Determine whether an existing decision is being changed or a new decision is being introduced.
2. Assign the appropriate `DEC-NNNN` identifier in `04_DECISIONS.md`.
3. Create a `DL-NNNN` record here when the reasoning deserves preservation.
4. Record context.
5. Record meaningful alternatives.
6. Record the final decision.
7. Record reasoning.
8. Record consequences.
9. Record reconsideration triggers where useful.
10. Update affected documentation.

Do not create Decision Log records for trivial implementation choices unless they have meaningful long-term consequences.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-001 — Founder's Note
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- DOC-004 — Product Decisions
- DOC-006 — Product Manifesto
- 09_ROADMAP.md
- CURRENT_STATUS.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established the initial IRYA decision history covering platform strategy, Grocery scope, search, product grouping, retailer pricing, location, sorting, recommendations, provider continuation, trust, architecture, real-data access, and documentation governance |