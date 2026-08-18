# IRYA UI / UX Guidelines

| Field | Value |
|---|---|
| Document ID | DOC-012 |
| Category | Engineering / Product Design |
| Version | 1.0 |
| Status | Active |
| Owner | Product & Design |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | After Grocery Prototype Usability Testing |

---

## 1. Purpose

This document defines the current UI and UX principles for IRYA.

It exists to ensure that customer-facing design remains consistent with IRYA's product philosophy:

> **Show useful comparison information clearly and allow the customer to decide.**

These guidelines apply primarily to IRYA Grocery MVP.

Future modules may establish additional domain-specific design rules while preserving the broader IRYA principles.

---

# PART I — EXPERIENCE PRINCIPLES

## 2. Customer Need Comes First

IRYA should begin with what the customer wants.

For Grocery:

```text
Milk
Rice
Atta
Eggs
Bread
Oil
```

The customer should not first be required to choose:

```text
Retailer
Brand
Category hierarchy
```

when a simple search can express the need.

---

## 3. Comparison Is the Product

IRYA's core customer value is comparison.

Therefore, comparison information should not be unnecessarily hidden behind additional screens or taps.

Preferred:

```text
Search
   ↓
Products + Retailer Offers
   ↓
Customer Chooses
```

Avoid unnecessary journeys such as:

```text
Search
   ↓
Product List
   ↓
Tap Product
   ↓
Comparison Screen
   ↓
Customer Chooses
```

unless usability testing demonstrates that a separate detail screen provides meaningful value.

---

## 4. Information Before Recommendation

IRYA should initially show customers the information required to make a decision.

The Grocery MVP should not tell customers:

```text
Best
Recommended
IRYA Choice
Smart Buy
```

Different customers may prioritize:

- Lowest price
- Fastest delivery
- Preferred brand
- Preferred retailer

The interface should make those dimensions visible.

---

## 5. Reduce Effort, Not Choice

Good simplification removes unnecessary work.

It should not remove meaningful alternatives.

If the same product is available from several supported retailers, IRYA should aim to show those sources rather than hiding them merely to make the screen shorter.

---

# PART II — PRIMARY GROCERY JOURNEY

## 6. Preferred Journey

The primary Grocery journey is:

```text
Open IRYA
    ↓
Confirm / View Location
    ↓
Search
    ↓
See Matching Products
    ↓
Compare Retailer Offers
    ↓
Choose Retailer
    ↓
Continue to Retailer
```

The journey should require as few unnecessary decisions as practical.

---

## 7. Home / Search Screen

The primary Grocery screen should contain:

1. IRYA identity
2. Current delivery location
3. Ability to change location
4. Search input
5. Search results
6. Retailer comparison information

The search screen should become useful immediately after the customer enters a query.

---

# PART III — LOCATION

## 8. Location Must Be Visible

Because Grocery results depend on location, the current comparison location should remain clearly visible.

Example:

```text
Deliver to

Indiranagar, Bengaluru

Change
```

The customer should not have to guess which location the displayed prices and delivery times belong to.

---

## 9. Changing Location

The customer should have an obvious way to change location.

The control should be visible without dominating the screen.

Changing location may require search results to refresh.

---

# PART IV — SEARCH

## 10. Search Placeholder

The search field should encourage generic customer intent.

Preferred direction:

```text
Search groceries...
```

or:

```text
Search milk, rice, atta...
```

Avoid wording that implies the customer must know a specific branded product.

---

## 11. Search Input

Search should support:

```text
Milk
```

as well as:

```text
Nandini Milk
```

The UI must not assume brand selection is mandatory.

---

## 12. Search Behaviour

During the prototype, results may update directly as the customer types.

When network-backed search is introduced, appropriate debouncing and loading behaviour should prevent distracting result changes.

---

## 13. Empty Search

The behaviour for an empty search should be intentional.

Possible future approaches include:

- No results until search begins
- Recent searches
- Common Grocery searches
- Frequently searched categories

For the current MVP, avoid adding discovery functionality unless it provides demonstrated value.

---

# PART V — PRODUCT INFORMATION HIERARCHY

## 14. Product First, Retailers Second

The visual hierarchy should communicate:

```text
PRODUCT
   ↓
RETAILER OPTIONS
```

not:

```text
UNRELATED RETAILER ROWS
```

The customer should immediately understand which retailer offers belong to which product.

---

## 15. Product Display Name

Preferred:

```text
Nandini Toned Milk 500 ml
```

This combines:

- Brand
- Product
- Quantity

into one compact readable identity.

---

## 16. Avoid Repeating Product Information

Do not repeat:

```text
Nandini Toned Milk 500 ml
```

for every retailer.

Instead:

```text
Nandini Toned Milk 500 ml

[Retailer Offer]
[Retailer Offer]
[Retailer Offer]
```

This saves vertical space and improves comparison.

---

## 17. Quantity Presentation

Preferred:

```text
500 ml
```

as part of the product identity.

Avoid unnecessary separate rows such as:

```text
Quantity
500 ml
```

unless a future design requires them.

---

## 18. Quantity Brackets

Preferred:

```text
Nandini Toned Milk 500 ml
```

Avoid:

```text
Nandini Toned Milk (500 ml)
```

The simpler presentation is currently preferred.

---

# PART VI — RETAILER OFFER DESIGN

## 19. Retailer Offer Information

A full Grocery retailer offer may display:

```text
Retailer
MRP
Selling Price
Savings
Delivery Time
```

Availability may also be represented where relevant.

---

## 20. Information Priority

The default visual priority should generally be:

```text
1. Selling Price
2. Retailer
3. Delivery Time
4. Savings
5. MRP
```

This does not mean other fields are unimportant.

It reflects the initial Grocery use case in which price is highly relevant.

---

## 21. Retailer Identity

Retailer identity should be easy to recognize.

Preferred combination:

```text
[Logo] Retailer Name
```

Where screen space becomes constrained, logo treatment may be optimized.

However, retailer name should remain available for accessibility and fallback.

---

## 22. Retailer Logos

Retailer logos are encouraged because they improve scanability.

Logo treatment should be:

- Consistent in size
- Visually balanced
- Non-distorted
- Secondary to comparison information

Do not allow dramatically different logo dimensions to destabilize the row layout.

---

# PART VII — PRICING

## 23. Selling Price Is Primary

Selling Price should receive the strongest price emphasis.

Example:

```text
₹26
```

It should be easier to notice than MRP.

---

## 24. MRP Is Secondary

MRP provides pricing context.

Example:

```text
MRP ₹30
```

It should normally receive less visual emphasis than Selling Price.

---

## 25. Retailer-Specific MRP

The interface must allow different retailers to show different MRP values for the same product.

Example:

```text
Blinkit
MRP ₹30
₹26

JioMart
MRP ₹35
₹25
```

Do not visually imply that all retailer MRP values should be identical.

---

## 26. Savings

Savings may be shown near price where it remains readable.

Example:

```text
₹26
Save ₹4
```

The design should not allow Savings to compete visually with Selling Price.

---

## 27. Do Not Manufacture Discounts

If Savings information is unavailable, do not create promotional-looking text merely to fill the layout.

A retailer row without Savings is valid.

---

# PART VIII — DELIVERY

## 28. Delivery Time Is Decision Information

Delivery should be visible enough for customers who prioritize speed.

Examples:

```text
10 min
25 min
Today
Tomorrow
```

---

## 29. Preserve Source Precision

If the source provides:

```text
Today
```

display:

```text
Today
```

Do not convert it into:

```text
3 hrs
```

unless such precision actually exists.

---

## 30. Missing Delivery

When delivery information is unavailable, the interface may display:

```text
Delivery unavailable
```

or another concise approved representation.

Do not display invented delivery estimates.

---

# PART IX — TABLE VERSUS CARD DESIGN

## 31. Comparison Should Behave Like a Table

The customer's mental task is tabular:

```text
Retailer | MRP | Price | Savings | Delivery
```

Therefore the interface should support easy horizontal comparison of equivalent information.

---

## 32. It Does Not Need to Look Like Excel

A literal desktop table may become difficult on a narrow mobile screen.

IRYA may use:

- Structured rows
- Compact cards
- Aligned columns
- Responsive layouts

provided the comparison relationship remains obvious.

---

## 33. Mobile Comparison Principle

The design should preserve:

```text
Scanability
```

over strict table geometry.

For example:

```text
┌────────────────────────────────────┐
│ Nandini Toned Milk 500 ml          │
├────────────────────────────────────┤
│ [Logo] Blinkit              ₹26    │
│        MRP ₹30 · Save ₹4 · 10 min  │
├────────────────────────────────────┤
│ [Logo] Zepto                ₹27    │
│        MRP ₹30 · Save ₹3 · 12 min  │
├────────────────────────────────────┤
│ [Logo] JioMart              ₹25    │
│        MRP ₹35 · Save ₹10 · 30 min │
└────────────────────────────────────┘
```

This behaves like a comparison table without requiring a desktop spreadsheet layout.

---

## 34. Avoid Horizontal Scrolling Where Practical

Core Grocery comparison should ideally remain understandable without requiring horizontal scrolling.

Important fields should fit naturally into mobile layouts.

If information becomes too dense, redesign hierarchy before defaulting to sideways scrolling.

---

# PART X — SORTING

## 35. Default Order

For the Grocery MVP:

```text
Lowest Selling Price First
```

Retailer offers should therefore generally appear:

```text
₹25
₹26
₹27
₹28
```

where valid prices exist.

---

## 36. Missing Price

Offers with missing Selling Price should not be treated as:

```text
₹0
```

They should appear according to an explicit missing-price rule, normally after valid priced offers.

---

## 37. No "Winner" Styling

The cheapest retailer should not automatically receive:

```text
Best
Winner
Recommended
IRYA Pick
```

Price order already communicates the relevant fact.

---

## 38. Future Sort Controls

Future options may include:

```text
Lowest Price
Fastest Delivery
Brand
```

Do not add controls before they provide enough value to justify additional UI complexity.

---

# PART XI — RETAILER ACTION

## 39. Retailer Offer Should Be Actionable

Where supported, each retailer offer should allow the customer to continue to that retailer.

The interaction target should be large enough for comfortable mobile use.

---

## 40. Action Meaning

Tapping a retailer offer means:

> Continue with this retailer.

It does not mean:

> IRYA recommends this retailer.

---

## 41. Exact Product Destination

Preferred behaviour:

```text
Tap Retailer Offer
      ↓
Exact Product at Retailer
```

---

## 42. Fallback Destination

If an exact product destination is unavailable:

```text
Retailer Search
```

may be used.

If that is unavailable:

```text
Retailer Home
```

may be considered.

The UI should not promise an exact product destination when only a fallback exists.

---

## 43. Interaction Feedback

The customer should receive normal interaction feedback when tapping an actionable retailer row.

Avoid invisible or ambiguous tap areas.

---

# PART XII — LOADING

## 44. Search Loading

When results require asynchronous retrieval, the customer should understand that IRYA is working.

Avoid a blank screen that appears frozen.

---

## 45. Loading Should Not Dominate

Loading indicators should be proportionate to expected wait time.

Do not introduce elaborate loading experiences for very short operations.

---

## 46. Progressive Loading

Progressive provider results may be considered in production if provider response times differ materially.

However, continuously moving price rows may create confusion.

Progressive behaviour should be usability-tested before adoption.

---

# PART XIII — EMPTY STATES

## 47. No Search Results

Preferred direction:

```text
No products found for "Milk Powder XYZ"
```

where appropriate.

The customer should understand whether:

- Nothing matched
- Retailers are temporarily unavailable
- Location is unsupported

These are different situations.

---

## 48. Empty State Tone

Empty states should be concise and useful.

Avoid overly playful messages when the customer is simply trying to complete a grocery purchase.

---

# PART XIV — ERROR STATES

## 49. Partial Provider Failure

If some retailers fail but others succeed, show successful comparison information.

A concise message may indicate:

```text
Some retailer information is currently unavailable.
```

Do not replace useful results with a full-screen error unnecessarily.

---

## 50. Complete Failure

If comparison cannot be performed, explain what the customer can do next.

Potential actions:

```text
Retry
Change location
Change search
```

depending on the failure.

---

## 51. Technical Errors

Do not expose technical implementation details such as:

```text
SocketException
HTTP 500
JSON parse failure
```

to customers.

---

# PART XV — AVAILABILITY

## 52. Unavailable Product

An unavailable retailer offer should be visibly distinguishable from an available offer.

Avoid making unavailable rows appear equally actionable.

---

## 53. Unknown Availability

Unknown is not the same as unavailable.

If IRYA cannot determine availability, the UI should not falsely claim:

```text
Out of Stock
```

---

# PART XVI — FRESHNESS

## 54. Freshness Awareness

Because Grocery pricing and delivery can change quickly, the interface should eventually support freshness communication where necessary.

Potential representations may include:

```text
Updated just now
Updated 5 min ago
```

Exact presentation should be validated before production.

---

## 55. Avoid False Live Claims

Do not label information:

```text
Live
Real-time
```

unless the architecture genuinely supports that claim.

---

# PART XVII — VISUAL DENSITY

## 56. Useful Density Is Acceptable

IRYA is an information product.

A screen containing:

- Product
- Retailer
- MRP
- Selling Price
- Savings
- Delivery

will naturally contain more information than a simple shopping card.

That is acceptable.

The objective is:

> **Organized density, not artificial emptiness.**

---

## 57. Remove Repetition Before Removing Information

When the screen feels crowded, first remove:

- Repeated product names
- Repeated quantities
- Repeated labels
- Excessive spacing
- Decorative elements

before removing decision-relevant information.

---

## 58. Labels

Repeated labels such as:

```text
Selling Price:
Delivery Time:
Retailer:
```

may be unnecessary when layout and typography already establish meaning.

Use labels where ambiguity would otherwise exist.

---

# PART XVIII — TYPOGRAPHY

## 59. Hierarchy

Typography should communicate hierarchy.

Conceptually:

```text
Product Name       Strong
Selling Price      Strong
Retailer           Medium
Delivery           Medium
MRP                 Secondary
Savings             Secondary / Supporting
```

---

## 60. Readability

Text should remain readable on typical mobile screens.

Avoid using very small text merely to fit more comparison data.

If information cannot fit legibly, reconsider layout.

---

# PART XIX — COLOUR

## 61. Colour Has Meaning

Colour should be used intentionally.

Do not depend on colour alone to communicate important states.

Examples include:

- Savings
- Unavailable
- Error
- Selected state

Text, iconography, or layout should reinforce meaning.

---

## 62. Avoid Excessive Promotional Styling

IRYA is comparing retailer offers, not reproducing every retailer's promotional visual language.

The interface should remain visually neutral.

Retailer-sourced promotions may be represented, but IRYA should avoid becoming a wall of competing promotional colours.

---

# PART XX — ICONS

## 63. Icons Should Reduce Reading Effort

Useful icons may support concepts such as:

```text
Search
Location
Delivery
External navigation
```

Icons should not be added merely as decoration.

---

## 64. Icon Ambiguity

If an icon's meaning is not obvious, pair it with text or avoid it.

---

# PART XXI — ACCESSIBILITY

## 65. Tap Targets

Interactive retailer rows, location controls, and search controls should have comfortable mobile tap targets.

---

## 66. Text Scaling

Layouts should tolerate reasonable text scaling without becoming unusable.

---

## 67. Logo Accessibility

Retailer identity must not depend solely on recognizing a logo.

Retailer name should remain accessible.

---

## 68. Colour Accessibility

Important meaning should not rely only on colour differences.

---

# PART XXII — RESPONSIVENESS

## 69. Mobile First

The Grocery MVP should be designed mobile-first.

This reflects the expected primary usage context.

---

## 70. Different Screen Sizes

Layouts should remain usable across supported mobile screen widths.

Avoid fixed dimensions that only work on the development device.

---

## 71. Future Larger Screens

Tablet or web layouts may later take advantage of more literal tabular comparison.

Do not compromise the mobile experience merely to anticipate desktop.

---

# PART XXIII — NAVIGATION

## 72. Keep Navigation Shallow

For the core Grocery journey, avoid unnecessary navigation depth.

The customer should be able to:

```text
Search
Compare
Choose
```

without repeatedly moving between screens.

---

## 73. Back Behaviour

Back navigation should behave predictably.

The customer should not unexpectedly lose:

- Search query
- Location
- Search results

where preserving them is practical.

---

# PART XXIV — CUSTOMER CONTROL

## 74. No Forced Choice

IRYA should not require the customer to select:

```text
Cheapest
Fastest
Best Brand
```

before showing results.

Show useful information first.

Allow the customer to decide.

---

## 75. Filters Are Secondary

Filters may become useful when result volume increases.

Do not add extensive filter interfaces before search-result complexity justifies them.

---

# PART XXV — TRUST IN THE INTERFACE

## 76. Distinguish Fact From Judgment

Acceptable:

```text
Lowest Price
```

when objectively determined.

Avoid:

```text
Best Deal
```

unless its meaning is explicitly defined and justified.

---

## 77. Sponsored Content

If sponsored placement is introduced later, it must be visibly identifiable.

Sponsored information should not masquerade as ordinary comparison ranking.

---

## 78. Source Differences

Do not hide retailer differences merely because they look inconsistent.

Example:

```text
Blinkit MRP ₹30
JioMart MRP ₹35
```

The difference itself may be useful information.

---

# PART XXVI — GROCERY RESULT REFERENCE DESIGN

## 79. Reference Structure

The current preferred conceptual structure is:

```text
Search: Milk

────────────────────────────────────

Nandini Toned Milk 500 ml

[Logo] JioMart
MRP ₹35     ₹25     Save ₹10     30 min

[Logo] Blinkit
MRP ₹30     ₹26     Save ₹4      10 min

[Logo] Zepto
MRP ₹30     ₹27     Save ₹3      12 min

[Logo] BigBasket
MRP ₹30     ₹28     Save ₹2      Today

────────────────────────────────────

Amul Taaza Milk 500 ml

[Logo] Blinkit
MRP ₹30     ₹27     Save ₹3      11 min

[Logo] Zepto
MRP ₹30     ₹28     Save ₹2      9 min

────────────────────────────────────
```

This is a structural reference.

It is not a pixel-perfect UI specification.

---

## 80. Important Characteristics

The reference design demonstrates:

- Generic search
- Multiple brands
- Product information displayed once
- Quantity included with product
- Multiple retailer sources
- Retailer-specific MRP
- Selling Price
- Savings
- Delivery
- Lowest-price ordering
- Same-page comparison

These characteristics are more important than the exact visual styling.

---

# PART XXVII — WHAT NOT TO DO

## 81. Do Not Require Brand Selection First

Avoid:

```text
Search Milk
   ↓
Choose Brand
   ↓
Compare
```

when comparison can be shown directly.

---

## 82. Do Not Repeat Product Identity Per Retailer

Avoid:

```text
Nandini Milk 500 ml — Blinkit
Nandini Milk 500 ml — Zepto
Nandini Milk 500 ml — JioMart
```

---

## 83. Do Not Hide Useful Retailer Sources

Avoid showing only one retailer merely because it makes the screen simpler.

---

## 84. Do Not Normalize Retailer MRP Visually

Do not present one shared MRP when retailer sources display different MRP values.

---

## 85. Do Not Invent Missing Values

Avoid:

```text
Estimated ₹25
Estimated 10 min
```

unless IRYA explicitly introduces and labels a legitimate estimation capability.

---

## 86. Do Not Overload the MVP

Avoid adding unrelated interface elements such as:

- Ratings
- Reviews
- Loyalty points
- Social features
- AI recommendations
- Gamification
- Advertising modules

unless they become explicitly approved requirements.

---

# PART XXVIII — DESIGN VALIDATION

## 87. Test With Realistic Data

UI testing should use realistic comparison scenarios.

Do not test only:

```text
One Product
One Retailer
One Price
```

because this hides the actual design challenge.

---

## 88. Minimum Useful Design Scenario

At least one prototype scenario should include:

```text
Generic Search: Milk

3+ Products

4+ Retailer Offers for One Product

Different MRP

Different Selling Prices

Different Savings

Different Delivery Times

One Missing Value

One Unavailable Offer
```

---

## 89. Questions During Usability Testing

Observe whether customers can answer quickly:

- Which product is this?
- What quantity is this?
- Which retailer is cheapest?
- Which retailer is fastest?
- What is the MRP shown by this retailer?
- How much is the retailer showing as savings?
- How do I buy from this retailer?
- Which location are these results for?

If customers struggle, the information hierarchy needs improvement.

---

# PART XXIX — FUTURE IRYA MODULES

## 90. Shared Experience Principle

Future modules should preserve the IRYA pattern:

```text
Customer Need
     ↓
Multiple Providers
     ↓
Comparable Information
     ↓
Customer Choice
```

---

## 91. Ride Example

A future Ride result might conceptually display:

```text
Uber
₹240
4 min away

Rapido
₹195
6 min away

Ola
₹225
5 min away

Namma Yatri
₹205
7 min away
```

The exact design should be created during Ride discovery.

Do not force Grocery UI components directly onto Ride.

---

## 92. Consistent IRYA Identity

Future modules should feel like parts of the same IRYA application through shared:

- Navigation principles
- Typography
- Theme
- Interaction quality
- Trust principles

while allowing domain-specific comparison layouts.

---

# PART XXX — CURRENT IMPLEMENTATION PRIORITY

## 93. Next Grocery UI Work

The immediate UI implementation should focus on:

```text
Generic Search
      ↓
Product Group
      ↓
Retailer Rows
      ↓
MRP
      ↓
Selling Price
      ↓
Savings
      ↓
Delivery
      ↓
Lowest Price Ordering
      ↓
Retailer Action
```

---

## 94. Prototype Before Polish

First make the comparison:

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
Animations
Visual polish
```

Do not spend excessive time polishing a layout whose information architecture is still changing.

---

# PART XXXI — DESIGN SUCCESS

## 95. Grocery UI Success

The Grocery interface succeeds when a customer searching:

```text
Milk
```

can quickly understand:

```text
What products are available?

Which brands are available?

Which retailers have each product?

What MRP is each retailer showing?

What is each retailer charging?

What savings is each retailer showing?

How soon can each retailer deliver?

Which retailer do I want to use?
```

without repeatedly opening multiple retailer applications.

---

## 96. Final UI Principle

When making a design decision, ask:

> **Does this help the customer compare faster without hiding information they need to decide?**

If yes, it probably belongs in IRYA.

If it merely makes the screen look cleaner while making the comparison weaker, reconsider it.

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-002 — Product Requirements Document
- DOC-004 — Product Decisions
- DOC-005 — Decision Log
- DOC-006 — Product Manifesto
- DOC-009 — Product Roadmap
- DOC-010 — Technical Architecture
- DOC-011 — Data Dictionary
- CURRENT_STATUS.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established initial IRYA Grocery UI/UX principles covering need-first search, same-page comparison, grouped retailer offers, pricing hierarchy, retailer-specific MRP, savings, delivery, logos, mobile information density, customer control, trust, accessibility, and design validation |