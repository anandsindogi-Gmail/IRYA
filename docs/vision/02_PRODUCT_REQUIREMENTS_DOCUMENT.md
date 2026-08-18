# IRYA Grocery — Product Requirements Document

| Field | Value |

|---|---|

| Document ID | DOC-002 |

| Category | Product |

| Version | 2.0 |

| Status | Active |

| Owner | Product |

| Created | 03-Aug-2026 |

| Last Updated | 18-Aug-2026 |

| Next Review | Before MVP Beta |

---

## 1. Purpose

This Product Requirements Document defines the requirements for the first customer-facing implementation of IRYA:

****IRYA Grocery MVP.****

The purpose of the MVP is to validate whether customers find value in searching for a grocery need once and comparing relevant, publicly available information from multiple retailers in one place.

IRYA is an independent comparison and decision-support platform.

IRYA does not sell the product itself.
IRYA does not control the customer's basket.
IRYA does not place the customer's order.
IRYA does not require customers to create retailer accounts or connect retailer applications.

The core experience is deliberately simple:

> **Location → Product → Compare → Decide → Retailer**

This document defines:

- Customer problem

- Target customer

- MVP scope

- Customer journey

- Search behaviour

- Product grouping

- Retailer offer presentation

- Location requirements

- Sorting behaviour

- Retailer navigation

- Functional requirements

- Non-functional requirements

- Acceptance criteria

- Explicit exclusions

- MVP success criteria

This document intentionally focuses on product behaviour rather than implementation technology.

---

## 2. Product Context

IRYA is intended to become a comparison platform for everyday decisions.

Grocery is the first comparison domain.

The Grocery MVP must prove the core hypothesis:

> Customers benefit from seeing comparable grocery information from multiple retailers without repeatedly searching each retailer application individually.

Future domains such as Ride, Food Delivery, Pharmacy, Hotels, and Flights are outside the scope of this PRD.

They influence architectural direction but must not increase the scope of the Grocery MVP.

---

## 3. Customer Problem

Online grocery customers frequently use multiple retailer applications.

A customer looking for Milk may currently:

1\. Open Blinkit.

2\. Search for Milk.

3\. Review products, prices, offers, and delivery estimates.

4\. Open Zepto.

5\. Search for Milk again.

6\. Repeat the comparison.

7\. Open another retailer.

8\. Repeat again.

9\. Decide where to purchase.

The customer is performing the aggregation manually.

This creates unnecessary effort.

IRYA aims to reduce that effort.

---

## 4. Product Goal

The primary Grocery MVP goal is:

> Allow a customer to search once and view useful comparison information across multiple grocery retailers for the customer's selected delivery location.

IRYA should help answer:

- What products match my need?

- Which retailers currently show those products?

- What MRP is each retailer displaying?

- What selling price is each retailer displaying?

- What savings is each retailer displaying?

- What delivery estimate is each retailer displaying?

- Which option is currently cheapest?

- Which retailer do I want to continue with?

IRYA provides the information.

The customer decides.

---

## 5. Target Customer

The primary MVP customer is an Indian online grocery shopper who uses or considers multiple grocery applications.

Relevant customer characteristics may include:

- Price conscious

- Frequently purchases everyday groceries

- Uses quick-commerce or online grocery services

- Compares retailers before purchasing

- Values convenience

- May prioritize price, brand, quantity, availability, or delivery speed differently depending on the purchase

The MVP must not assume that every customer has the same priority.

---

## 6. Core Product Principles

The Grocery MVP must follow these principles.

### 6.1 Need-First Search

Customers should be able to search using generic grocery needs.

Examples:

- Milk

- Wheat

- Rice

- Rice Flour

- Atta

- Eggs

- Bread

- Cooking Oil

The customer should not be required to know a brand before searching.

---

### 6.2 Customer Choice

IRYA should not decide which retailer the customer should use.

IRYA presents relevant information.

The customer decides.

---

### 6.3 Source Fidelity

Retailer-specific information should be displayed as received from the relevant source where technically and legally permitted.

IRYA should not silently replace retailer-provided values with assumed common values.

### 6.3.1 Sponsored Content Independence

IRYA may carry sponsored advertising and promotional content. Sponsored content must be clearly labelled and visually distinguishable from organic comparison results.

Sponsors must not influence organic search results, product matching, organic ranking, lowest-price calculation, availability, retailer inclusion/exclusion, factual price data, or the identity of the cheapest available offer.

> **What is cheap is cheap, wherever it is and whatever the commercial relationship.**

Advertising revenue must never compromise comparison integrity.

---

### 6.4 Multiple Sources

If the same product is available through multiple retailers, the comparison experience should preserve those available sources.

Example:

```text

Nandini Toned Milk 500 ml

Blinkit

Zepto

BigBasket

JioMart

Swiggy Instamart

```

The existence of multiple retailer offers is central to the value of IRYA.

---

### 6.5 Minimal Repetition

Information common to a grouped product should not be unnecessarily repeated on every retailer row.

For example:

```text

Nandini Toned Milk 500 ml

```

should appear once as the product identity.

Retailer-specific information appears below it.

---

## 7. Primary Customer Journey

The MVP customer journey is:

```text

Open IRYA

    ↓

Select / Confirm Delivery Location

    ↓

Enter Grocery Search

    ↓

Search for Need

    ↓

View Matching Products

    ↓

Compare Retailer Offers

    ↓

Select Retailer

    ↓

Continue to Retailer App / Website

```

The comparison result itself should contain enough information for the customer to make a retailer decision.

A separate product comparison screen should not be required merely to compare retailer offers.

---

## 8. Location and PIN Code

Grocery information can vary by location.

Examples include:

- Availability

- Selling Price

- MRP

- Offers

- Delivery Time

- Retailer serviceability

Therefore, comparison results must be associated with the customer's selected delivery location.

For the MVP, the location experience may use:

- PIN Code

- City

- Locality

The exact technical method may evolve.

The customer must be able to understand which location the results apply to.

---

## 9. Location Change

The customer must be able to change the delivery location.

Changing the location may change:

- Products

- Retailers

- Availability

- Price

- MRP

- Savings

- Delivery Time

After a location change, previously displayed retailer information should not be assumed to remain valid.

---

## 10. Search Behaviour

The Grocery search must support generic search terms.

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

Search should also support more specific queries when the customer chooses to provide them.

Examples:

```text

Nandini Milk

Amul Milk

Basmati Rice

Aashirvaad Atta

```

Generic search is the primary behaviour.

Brand-specific search is supported but not required.

---

## 11. Search Entry Point

The Grocery module should provide a clear search entry point.

Suggested customer-facing language:

```text

Search groceries...

```

or:

```text

What do you need?

```

The search experience should be easy to discover and require minimal interaction before typing.

---

## 12. Search Results

A search for a generic need such as:

```text

Milk

```

may return multiple products.

Example:

```text

Nandini Toned Milk 500 ml

Amul Taaza Milk 500 ml

Heritage Toned Milk 500 ml

Nandini Full Cream Milk 500 ml

```

IRYA should not force the customer to select a brand before seeing comparison information.

---

## 13. Product Identity

Each product result should identify the product clearly.

Where available, product identity may contain:

- Product Name

- Brand

- Quantity / Pack Size

- Product Image

For the MVP, the preferred customer-facing product title is a compact combination such as:

```text

Nandini Toned Milk 500 ml

```

Quantity should normally appear as part of the product identity rather than occupying a separate comparison row.

---

## 14. Product Grouping

Retailer offers representing the same underlying product should be grouped together where reliable matching is possible.

Example:

```text

Nandini Toned Milk 500 ml

Retailer A offer

Retailer B offer

Retailer C offer

Retailer D offer

```

The customer should not have to manually discover that identical products listed by different retailers are the same product.

Product matching logic is an engineering concern and will be defined separately.

The product experience, however, should aim for a single grouped representation where matching confidence is sufficient.

---

## 15. Retailer Offer

A retailer offer represents one retailer's current information for a product and location.

Where available, each retailer offer should support:

- Retailer Name

- Retailer Logo

- MRP

- Selling Price

- Displayed Savings

- Delivery Time

- Availability

- Product Link

- Retrieval Timestamp

Not every retailer may provide every field.

IRYA must handle missing information gracefully.

---

## 16. MRP

MRP is retailer-specific display information.

IRYA must not assume that the same product will display the same MRP across all retailers.

Example:

| Retailer | Displayed MRP |

|---|---:|

| Retailer A | ₹30 |

| Retailer B | ₹32 |

| Retailer C | ₹35 |

If these are the values displayed by the respective sources, IRYA may show them as such.

IRYA should not silently normalize them to a single MRP.

---

## 17. Selling Price

Selling Price represents the price displayed by the retailer for the relevant product and location at the time the information was obtained.

Selling Price is one of the primary comparison fields.

The UI should make Selling Price easy to scan.

---

## 17.1 Public Pricing and Membership Pricing

IRYA compares **publicly available prices** for the MVP.

The customer should see the price that a generally eligible customer can see without requiring a retailer membership, subscription, loyalty status, wallet balance, coupon, payment instrument, or other individualized benefit.

The MVP does not attempt to normalize or compare:

- Membership-only prices
- Subscription-only prices
- Loyalty prices
- Wallet offers
- Coupon-code prices
- Credit-card offers
- Personalized prices

Example:

```text
Retailer public price: ₹119
Retailer membership price: ₹99

IRYA displays: ₹119
```

If a retailer exposes only a member-only price and no reliable public price, IRYA should not present the member-only price as the ordinary public price.

---

## 18. Savings

Where the retailer provides or displays a savings value, IRYA should preserve that retailer-provided information.

Example:

```text

MRP       ₹35

Price     ₹28

Savings   ₹7

```

For the MVP, IRYA should not imply that a savings claim has been independently validated unless such validation actually exists.

If IRYA later calculates savings itself, calculated savings must be distinguishable from retailer-displayed savings.

---

## 19. Delivery Time

Delivery Time should represent the retailer's displayed delivery estimate for the selected location where available.

Examples:

```text

10 min

22 min

Today

Tomorrow

```

IRYA should not convert these into a false level of precision.

If a retailer says:

```text

Today

```

IRYA should not invent:

```text

4 hours

```

unless that value comes from a reliable source or an explicitly defined IRYA calculation.

---

## 20. Availability

A retailer offer must distinguish product availability from customer preference.

At the comparison level, a retailer may be:

```text
Available
Not Available
Not Serviceable
Excluded By User
Unknown
```

**Not Available** means the retailer serves the selected PIN but the product is not currently available there.

**Not Serviceable** means the retailer does not serve the selected PIN.

**Excluded By User** means the retailer is available/serviceable but the customer has deliberately chosen not to include it in comparison.

These states are materially different and must not be conflated.

The customer must be able to select which serviceable retailers participate in comparison. If five retailers are available and the customer chooses four, the fifth must be represented as **Excluded By User**, not **Not Available**.

IRYA must not silently re-add an excluded retailer because its price is lower.

Unavailable products should not be presented in a way that makes the customer believe they can immediately purchase them.

The exact technical model will be defined in the Data Dictionary.

---

## 21. Retrieval Time

Retailer information may change frequently.

The system should therefore be capable of associating retailer information with a retrieval timestamp.

Example:

```text

Updated 3 min ago

```

The MVP UI does not necessarily need to display the timestamp prominently in every row.

However, the data model and architecture should support freshness information.

---

## 22. Comparison Presentation

The comparison experience should prioritize information density without unnecessary visual clutter.

A conceptual result may resemble:

```text

Nandini Toned Milk 500 ml

App          MRP      Price      Save      Delivery

Blinkit      ₹30      ₹26        ₹4        10 min

Zepto        ₹30      ₹27        ₹3        12 min

JioMart      ₹35      ₹25        ₹10       30 min

BigBasket    ₹30      ₹28        ₹2        Today

```

This is a conceptual information model, not a final UI specification.

Detailed visual design belongs in:

```text

12\_UI\_UX\_GUIDELINES.md

```

---

## 23. Retailer Logo

Where permitted and available, retailer identity should be visually easy to recognize.

Retailer logos may be used alongside or instead of repeated retailer names depending on accessibility and UI requirements.

Retailer identity must remain understandable even if an image fails to load.

---

## 24. Default Product Ordering

The default Grocery search-result ordering is:

> ****Lowest available Selling Price first.****

For each grouped product, determine the lowest available retailer Selling Price.

Products are then ordered from lowest to highest based on that value.

Example:

```text

Product A

Lowest available price: ₹22

Product B

Lowest available price: ₹24

Product C

Lowest available price: ₹27

```

This ordering reflects the importance of price for the initial target customer.

---

## 25. Retailer Row Ordering

Within a grouped product, retailer offers should initially be ordered by:

> ****Selling Price — lowest to highest.****

This allows the customer to identify the cheapest retailer offer quickly.

Future product testing may justify alternative or customer-selectable ordering.

---

## 26. Future Sorting Options

The architecture should allow future sorting such as:

- Lowest Price

- Fastest Delivery

- Brand A–Z

- Product Name A–Z

For the MVP, only the sorting behaviour explicitly approved for implementation is required.

Future sorting options must not delay the core MVP.

---

## 27. No Recommendation Label

The MVP should not label a retailer as:

```text

Best

Recommended

IRYA Choice

Smart Choice

```

merely because it has the lowest price or fastest delivery.

Different customers value different attributes.

IRYA presents facts.

The customer decides.

---

## 28. Retailer Navigation

A retailer offer should be actionable where technically possible.

Selecting the retailer offer should continue the customer journey to the relevant provider.

Preferred destination:

```text

Exact retailer product page

```

Potential mechanisms include:

- App deep link

- Universal link

- Web product URL

The exact mechanism depends on retailer capabilities.

---

## 29. Deep-Link Fallback

If the exact retailer product page cannot be opened, IRYA may use a defined fallback where appropriate.

Potential fallback hierarchy:

```text

Exact Product

    ↓

Retailer Search Result

    ↓

Retailer Home

```

Fallback behaviour must not mislead the customer into believing the exact product was opened when it was not.

---

## 30. Checkout

Checkout is outside the Grocery MVP.

IRYA does not:

- Maintain a grocery cart across retailers

- Accept payment

- Place the retailer order

- Fulfill grocery delivery

The transaction remains with the retailer.

---

## 31. Authentication

Mandatory customer accounts are **not required** for the initial Grocery comparison journey.

A customer must be able to:

- Enter PIN Code
- Search
- Compare
- Exclude retailers
- Select an offer
- Continue to the retailer

without creating an IRYA account.

The comparison result must not change merely because the customer is logged in or logged out.

Authentication may be requested only when the customer chooses a feature that requires persistent personal data, such as Favourites.

### 31.1 Favourites

A customer may save a product to Favourites. Favourites require login because they represent persistent personal data.

The login prompt must not block ordinary search and comparison.

Future Favourite capabilities may include:

- Personal favourite product list
- Repeated search of saved products
- Best-price notifications
- Historical lowest-price notifications
- User-selected 15-day or 30-day monitoring windows
- User-defined price thresholds

Example:

```text
Favourite: Amul Ghee 500 ml
Monitor: Lowest public price
Period: Last 30 days
Notify when: Best qualifying price appears
```

These monitoring capabilities are future functionality unless separately approved for MVP.

---

## 32. Home Experience

The Home experience should act as an entry point into comparison.

It may contain:

- Current delivery location

- Grocery search entry

- Common grocery categories or searches

The Home screen should not become a duplicate of the full search-result experience.

---

## 33. Search Screen

The Search experience owns:

- Search input

- Search state

- Search results

- Grouped products

- Retailer comparison information

The comparison should occur within the search journey rather than requiring unnecessary navigation to a separate comparison screen.

---

## 34. Empty Search

Before the customer enters a query, the search experience may show:

- Recent searches

- Common grocery searches

- Categories

For the initial MVP, these are optional.

A simple empty search state is acceptable.

---

## 35. No Results

If no matching products are found, the customer should receive a clear message.

Example:

```text

No products found for "Rice Flour".

```

The experience should not show unrelated products merely to avoid an empty screen.

---

## 36. Loading State

When comparison information is being retrieved, the UI should indicate that work is in progress.

The customer should not mistake an incomplete result for a complete comparison.

Detailed loading patterns belong in the UI/UX Guidelines.

---

## 37. Error State

If retailer information cannot be retrieved, IRYA should fail transparently.

Examples:

```text

Unable to load results.

```

or:

```text

Price currently unavailable.

```

IRYA should not replace missing live information with invented values.

---

## 38. Partial Results

One retailer failing should not necessarily prevent other retailer results from being displayed.

Example:

If four retailers return successfully and one retailer is temporarily unavailable, IRYA should be capable of showing the four successful sources while clearly handling the unavailable source.

The customer should not be led to believe the comparison is complete when relevant sources are known to be unavailable.

---

## 39. Data Freshness

Prices and delivery estimates can change quickly.

The MVP architecture should therefore support:

- Retrieval timestamp

- Refresh

- Cache expiration

- Stale-data handling

Exact refresh intervals will be determined by technical feasibility, provider constraints, cost, and source agreements.

The PRD does not mandate an arbitrary refresh frequency.

---

## 40. Retailer Coverage

The long-term Grocery objective is broad retailer coverage.

Potential retailers may include providers such as:

- Blinkit

- Zepto

- BigBasket

- JioMart

- Swiggy Instamart

- Amazon grocery services

- Other relevant providers

This list is illustrative.

A retailer appearing in this document does not imply that an integration, commercial relationship, technical access method, or launch commitment currently exists.

Actual MVP retailer coverage depends on technical and legal feasibility.

---

## 41. Source Access

The product requirement describes the desired customer experience.

It does not prescribe unauthorized access to provider systems.

Retailer data acquisition must comply with applicable:

- Technical constraints

- Contractual terms

- Platform policies

- Intellectual property requirements

- Privacy requirements

- Applicable law

Source strategy will be addressed separately in engineering, partnership, and legal documentation.

---

## 42. Functional Requirements

### FR-001 — Location

The customer shall be able to establish a delivery location.

### FR-002 — Location Display

The application shall display the location currently being used for comparison.

### FR-003 — Location Change

The customer shall be able to change the comparison location.

### FR-004 — Grocery Search

The customer shall be able to search using generic grocery terms.

### FR-005 — Product Results

The application shall display matching grocery products.

### FR-006 — Product Identity

Each product shall display sufficient identity information to distinguish it from other products.

### FR-007 — Product Grouping

Offers representing the same product should be grouped when reliable product matching is available.

### FR-008 — Multiple Retailers

A grouped product shall support offers from multiple retailers.

### FR-009 — Retailer Identity

Each offer shall identify its retailer.

### FR-010 — MRP

Each offer shall support retailer-specific MRP where available.

### FR-011 — Selling Price

Each offer shall support retailer-specific Selling Price where available.

### FR-012 — Savings

Each offer shall support retailer-displayed Savings where available.

### FR-013 — Delivery

Each offer shall support retailer delivery information where available.

### FR-014 — Availability

Each offer shall support an availability state.

### FR-015 — Sorting

Search results shall support the approved default lowest-price ordering.

### FR-016 — Retailer Navigation

The customer shall be able to continue from an actionable retailer offer to the retailer destination where supported.

### FR-017 — Empty Results

The application shall clearly communicate when no products match the search.

### FR-018 — Errors

The application shall communicate retrieval failures without inventing replacement data.

### FR-019 — Partial Results

The system should support displaying successful retailer results even when another retailer source fails.

### FR-020 — Freshness

Retailer information shall support a retrieval timestamp.

---

## 43. Non-Functional Requirements

### NFR-001 — Usability

A first-time customer should be able to understand the primary Grocery comparison journey without training.

### NFR-002 — Mobile First

The primary experience shall be designed for mobile devices.

### NFR-003 — Performance

Search and comparison should feel responsive under normal operating conditions.

Specific performance targets will be established after the real data architecture is defined.

### NFR-004 — Reliability

Failure of an individual retailer integration should be isolated where practical.

### NFR-005 — Maintainability

Retailer integrations should be modular so that one provider can be modified without unnecessary changes to unrelated providers.

### NFR-006 — Scalability

The architecture should support additional retailers and future comparison modules without requiring a complete application rewrite.

### NFR-007 — Transparency

The system should distinguish provider-sourced information from IRYA-generated information where the distinction matters.

### NFR-008 — Security

Credentials, API secrets, private keys, and protected provider access mechanisms must not be embedded insecurely in the customer application.

### NFR-009 — Privacy

The system should collect only customer data necessary for the intended product experience and should handle such data according to applicable privacy requirements.

### NFR-010 — Accessibility

Core comparison information should not depend exclusively on colour, logos, or other visual cues.

---

## 44. MVP Scope — Included

The Grocery MVP includes:

- Delivery location context

- Generic grocery search

- Matching product results

- Product identity

- Product grouping

- Multiple retailer offers

- Retailer identity

- MRP where available

- Selling Price where available

- Savings where available

- Delivery information where available

- Availability

- Default lowest-price ordering

- Retailer continuation/deep linking where supported

- Empty states

- Loading states

- Error handling

- Basic data freshness support
- Clearly labelled sponsored content that does not affect organic results

---

## 45. MVP Scope — Excluded

The following are outside the initial Grocery MVP unless separately approved:

- IRYA checkout

- Payments

- Multi-retailer shopping cart

- Order fulfillment

- Loyalty program

- Customer reviews

- Product ratings

- AI purchasing recommendations

- "IRYA Choice" recommendations

- Price prediction

- Automated substitution recommendations

- Price alerts

- Wishlist

- Advanced personalization

- Sponsored organic-result manipulation

- Grocery subscription

- Ride comparison

- Food comparison

- Pharmacy comparison

- Hotel comparison

- Flight comparison

Excluding these features protects MVP focus.

---

## 46. MVP Acceptance Criteria

The Grocery MVP is ready for controlled customer testing when:

1\. A customer can establish a comparison location.

2\. A customer can search for a generic grocery need such as Milk.

3\. Multiple matching products can be displayed.

4\. A product can contain offers from multiple retailers.

5\. Retailer-specific pricing can be displayed.

6\. Retailer-specific MRP can be displayed where available.

7\. Retailer savings can be displayed where available.

8\. Delivery information can be displayed where available.

9\. Products can be ordered using the approved lowest-price logic.

10\. Retailer offers can be scanned easily on a mobile screen.

11\. A customer can select a retailer offer.

12\. IRYA can continue the customer to the retailer where technically supported.

13\. No-result behaviour is clear.

14\. Loading behaviour is clear.

15\. Source failures do not cause invented information to appear.

16\. Location context remains visible and understandable.

17\. The complete journey can be performed without requiring the customer to manually open multiple retailer applications merely to perform the comparison.

---

## 47. MVP Validation Questions

The MVP should help answer:

### Customer Value

Do customers find one-search comparison useful?

### Frequency

Would customers use IRYA repeatedly for everyday grocery purchases?

### Price

Does lowest-price-first ordering align with customer behaviour?

### Information

Are MRP, Selling Price, Savings, and Delivery Time sufficient for an initial purchasing decision?

### Coverage

How many retailer sources are required before customers perceive the comparison as useful?

### Trust

Do customers understand and trust the information displayed?

### Continuation

Do customers successfully continue from IRYA to the selected retailer?

---

## 48. Initial Success Indicators

The first validation phase should prioritize learning rather than vanity metrics.

Useful indicators may include:

- Search completion rate

- Comparison-result engagement

- Retailer click-through rate

- Repeat usage

- Search-to-retailer continuation time

- Number of retailer offers available per searched product

- Data freshness

- Retailer integration success rate

- Customer-reported trust

- Customer-reported time saved

Numeric targets should be established after baseline testing rather than invented before meaningful usage data exists.

---

## 49. Product Risks

Key product risks include:

### Incomplete Retailer Coverage

Customers may not find IRYA useful if important retailers are missing.

### Data Freshness

Outdated prices may damage trust.

### Product Matching

Incorrectly grouping different products may create misleading comparisons.

### Location Accuracy

Retailer information may be wrong if location context is incorrect.

### Deep-Link Reliability

Retailer links may change or behave differently across devices.

### Information Density

Too much information may make mobile comparison difficult.

### Source Availability

Provider access may be technically, commercially, or legally constrained.

These risks should be tracked during MVP development.

---

## 50. Product Matching Risk

Product matching deserves particular attention.

Examples such as:

```text

Nandini Toned Milk 500 ml

```

and:

```text

Nandini Toned Milk 500ML Pouch

```

may represent the same underlying product.

However:

```text

Nandini Toned Milk 500 ml

```

and:

```text

Nandini Full Cream Milk 500 ml

```

do not.

Incorrect matching can produce false price comparisons.

Therefore:

> When matching confidence is insufficient, IRYA should prefer separate products over a misleading comparison.

Detailed matching architecture belongs in the Technical Architecture document.

---

## 51. Trust Requirement

Customer trust is a product requirement, not merely a branding objective.

The Grocery MVP should avoid:

- Invented prices

- Invented delivery estimates

- Hidden retailer exclusions presented as complete coverage

- Misleading savings calculations

- Unclear sponsored influence

- False precision

- Incorrect product grouping

If IRYA does not know something, the preferred behaviour is to communicate uncertainty rather than fabricate certainty.

---

## 52. Future Platform Compatibility

Although this PRD applies only to Grocery, the implementation should avoid unnecessary assumptions that make future modules impossible.

For example, the platform may eventually support:

```text

Grocery Search

Ride Search

Food Search

Pharmacy Search

Hotel Search

Flight Search

```

However, future-module capability must not cause unnecessary complexity in the Grocery MVP.

The governing principle remains:

> Build Grocery for today without blocking IRYA Platform tomorrow.

---

## 53. Definition of Ready for Grocery MVP Features

Before significant Grocery functionality is implemented, confirm where applicable:

- Customer behaviour is understood

- Requirement exists in this PRD

- Acceptance criteria are clear

- Relevant product decision is recorded

- UI behaviour is understood

- Required data fields are understood

- Architectural impact has been considered

- External dependency risk is known

This process should remain proportional to the size of the feature.

---

## 54. Definition of Done for Grocery MVP Features

A significant Grocery feature is complete when, where applicable:

- Required behaviour works

- Relevant tests pass

- Error states are handled

- Loading states are handled

- Product behaviour matches this PRD

- Documentation reflects the implementation

- Relevant decision records are current

- Current Status is updated

- Customer-facing changes are reflected in Release Notes when appropriate

---

## 55. MVP Definition of Done

IRYA Grocery MVP is complete when a customer can perform the following journey reliably:

```text

Open IRYA

    ↓

Confirm Location

    ↓

Search "Milk"

    ↓

See Matching Milk Products

    ↓

See Multiple Retailer Offers

    ↓

Compare MRP

    ↓

Compare Selling Price

    ↓

Compare Savings

    ↓

Compare Delivery

    ↓

Choose Retailer

    ↓

Continue to Retailer

```

without IRYA making the purchasing decision on the customer's behalf.

---

## 56. Final Product Principle

The Grocery MVP should be judged by one central question:

> ****Does IRYA make it meaningfully easier for a customer to understand their grocery options before deciding where to buy?****

If the answer is yes, the MVP is solving the intended problem.

Everything else is secondary.

---

## Related Documents

- DOC-000 — Documentation Standards

- DOC-001 — Founder's Note

- DOC-003 — Architecture Vision

- 04\_DECISIONS.md

- 06\_PRODUCT\_MANIFESTO.md

- 11\_DATA\_DICTIONARY.md

- 12\_UI\_UX\_GUIDELINES.md

---

## Change History

| Version | Date | Description |

|---|---|---|

| 1.0 | 03-Aug-2026 | Defined IRYA Grocery MVP customer problem, scope, search behaviour, product grouping, retailer comparison, source fidelity, functional requirements, acceptance criteria, risks, and validation objectives |
| 2.0 | 18-Aug-2026 | Consolidated current founder decisions on PIN-code location, retailer exclusion, generic and brand-specific search, public pricing, no-login core journey, favourites, sponsored-content independence, exact retailer navigation, and simple comparison experience |
