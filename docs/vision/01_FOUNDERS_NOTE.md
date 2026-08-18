# Founder's Note

| Field | Value |
|---|---|
| Document ID | DOC-001 |
| Category | Vision |
| Version | 1.0 |
| Status | Active |
| Owner | Founder |
| Created | 03-Aug-2026 |
| Last Updated | 03-Aug-2026 |
| Next Review | After MVP Validation |

---

## 1. Why IRYA Exists

IRYA began with a simple observation.

Every day, people switch between multiple applications simply to compare information before making an everyday decision.

When buying groceries, for example, a customer may:

1. Open one application.
2. Search for a product.
3. Check its price and delivery time.
4. Open another application.
5. Search for the same product again.
6. Repeat the process across several providers.
7. Mentally compare the results.
8. Finally decide where to buy.

The applications may be different, but the customer's task is the same:

**Find the available options, understand the differences, and make a decision.**

IRYA exists to reduce that effort.

---

## 2. The Core Idea

IRYA aims to provide one place where customers can compare relevant information from multiple providers.

Instead of repeatedly searching across different applications, the customer should be able to search once and see the available options together.

For Grocery, this means information such as:

- Product
- Brand
- Quantity
- Retailer
- MRP
- Selling Price
- Savings
- Availability
- Delivery Time

The customer remains responsible for deciding which option best meets their needs.

IRYA provides information.

IRYA does not make the decision for them.

---

## 3. Our Belief

Technology should reduce effort, not create additional effort.

Customers should not need to perform the same search repeatedly across several applications merely to understand their available choices.

IRYA should make comparison:

- Faster
- Simpler
- Clearer
- More transparent

The objective is not to persuade the customer toward a particular provider.

The objective is to help the customer see the information needed to decide.

---

## 4. Trust Before Everything

Trust is one of IRYA's most important assets.

Customers should be able to understand what information IRYA is displaying and where that information originated.

When IRYA displays provider-sourced information such as:

- MRP
- Selling Price
- Savings
- Availability
- Delivery Time

IRYA should represent that information faithfully and clearly identify the source where appropriate.

IRYA should not silently manipulate provider information to create an artificial advantage for one provider over another.

If IRYA later calculates, derives, ranks, or interprets information itself, that distinction should be transparent.

---

## 5. Neutrality

IRYA should remain neutral in the customer's decision.

Different customers have different priorities.

One customer may prioritize:

- Lowest price

Another may prioritize:

- Preferred brand

Another may prioritize:

- Fastest delivery

Another may prioritize:

- A particular retailer

IRYA should provide the information required for these decisions without pretending that one choice is universally best.

The customer decides what matters.

---

## 6. Grocery Is the Beginning

IRYA begins with Grocery because grocery purchasing is frequent and comparison can require significant repetitive effort.

However, the underlying problem is broader than grocery.

People perform similar comparison work when considering:

- Rides
- Food Delivery
- Medicines
- Hotels
- Flights
- Other everyday services

The long-term opportunity is therefore not simply to build a grocery comparison application.

It is to build a comparison platform.

---

## 7. One Platform, Multiple Comparison Domains

The long-term IRYA vision is a single customer experience capable of supporting multiple comparison domains.

Potential modules include:

```text
IRYA
│
├── Grocery
├── Ride
├── Food Delivery
├── Pharmacy
├── Hotels
└── Flights
```

Customers should not need separate IRYA applications for every comparison category.

Where technically and commercially appropriate, these capabilities should grow within one coherent platform.

Each module may have different data, integrations, and customer journeys while sharing common platform capabilities.

---

## 8. What IRYA Is

IRYA is intended to be:

- A comparison platform
- An information aggregation experience
- A customer decision-support tool
- A neutral presentation layer across providers

IRYA should reduce the effort required to understand available choices.

---

## 9. What IRYA Is Not

IRYA should not automatically become:

- A marketplace
- A grocery retailer
- A ride operator
- A food delivery company
- A pharmacy
- A hotel operator
- An airline
- A hidden recommendation engine

For the current product direction, the transaction remains with the underlying provider.

IRYA helps the customer compare.

The provider fulfills the transaction.

Any future change to this principle should be treated as a major product and business decision.

---

## 10. Customer Control

IRYA should preserve customer choice.

For Grocery, if the same Nandini milk product is available through multiple retailers, the customer should be able to see those available sources rather than IRYA arbitrarily selecting one.

Similarly, a customer searching for Milk should not be forced into a brand-first journey.

The customer may care about:

- Price
- Brand
- Quantity
- Retailer
- Delivery speed

IRYA's job is to make those choices visible.

---

## 11. Source Fidelity

IRYA should distinguish clearly between information originating from providers and information produced by IRYA.

For example, if one retailer displays a different MRP from another retailer, IRYA should not silently replace both values with a single assumed MRP.

The purpose of comparison is to show the customer what the providers are presenting.

Where legally and technically permitted, IRYA should preserve source fidelity while making comparison easier.

---

## 12. Simplicity

Every screen should answer a useful customer question.

Examples:

**Where am I buying for?**

→ Location

**What do I need?**

→ Search

**What options are available?**

→ Comparison

**Where do I want to buy it?**

→ Provider selection

Features that do not improve the customer's ability to complete these tasks should be questioned before being added.

---

## 13. Build Platforms, Not Complexity

IRYA should be architected so that successful concepts can be extended without repeatedly rebuilding the entire application.

This does not mean building every future capability today.

It means making today's decisions without unnecessarily preventing tomorrow's growth.

The engineering principle is:

> Build for today's requirements. Design for tomorrow's expansion.

---

## 14. Technology Is a Means

Programming languages will change.

Frameworks will change.

Cloud platforms will change.

Provider integrations will change.

The customer problem is more durable.

Technology should therefore serve the product rather than define the product.

IRYA should adopt technology because it improves:

- Customer experience
- Reliability
- Maintainability
- Security
- Scalability
- Development effectiveness

Technical novelty alone is not a reason to introduce complexity.

---

## 15. How We Build

Before building a feature:

Understand the customer problem.

Before adding complexity:

Understand why it is necessary.

Before optimizing:

Confirm that we are solving the correct problem.

Before expanding into another domain:

Prove that the existing experience creates genuine customer value.

We should prefer learning from real customer behaviour over assumptions.

---

## 16. How We Make Decisions

IRYA should make decisions using:

- Customer value
- Evidence
- Simplicity
- Transparency
- Technical feasibility
- Business sustainability
- Long-term trust

Ideas should be challenged on their merits.

Changing our minds when evidence changes is a strength, not a weakness.

Important decisions should be documented so future team members understand not only what was decided, but why.

---

## 17. How We Think About Growth

Growth should not come at the expense of trust.

IRYA may eventually develop commercial relationships with providers.

If that happens, commercial relationships should not be allowed to masquerade as neutral comparison results.

Sponsored or commercially influenced placement, if ever introduced, should be clearly distinguishable from organic comparison information.

The customer should understand when commercial influence exists.

---

## 18. Our Responsibility

Comparison platforms influence decisions simply by deciding what information to show and how to order it.

That creates responsibility.

IRYA should therefore continuously ask:

- Are we showing information accurately?
- Are we treating providers fairly?
- Are we making commercial influence visible?
- Are we protecting customer interests?
- Are we making the comparison easier to understand?
- Are we earning rather than assuming trust?

---

## 19. The Long-Term Ambition

IRYA's long-term ambition is:

> **To become India's most trusted comparison platform for everyday decisions.**

The path begins with Grocery.

The ambition extends beyond it.

Success should not be measured merely by the number of modules or features IRYA launches.

Success means customers repeatedly choose IRYA because it saves them effort and gives them information they trust.

---

## 20. A Founder's Commitment

We will make mistakes.

We will learn.

We will test assumptions.

We will listen to customers.

We will improve the product.

We will change direction when evidence justifies it.

But some principles should remain difficult to compromise:

- Customer trust
- Transparency
- Neutrality
- Simplicity
- Customer control

IRYA should earn its place in a customer's daily life by being genuinely useful.

Not by making decisions for them.

By making their decisions easier.

---

> **Trust is earned one comparison at a time.**

---

## Related Documents

- DOC-000 — Documentation Standards
- DOC-002 — Product Requirements Document
- DOC-003 — Architecture Vision
- 06_PRODUCT_MANIFESTO.md
- 04_DECISIONS.md

---

## Change History

| Version | Date | Description |
|---|---|---|
| 1.0 | 03-Aug-2026 | Established the Founder's Note covering IRYA's origin, customer promise, neutrality, platform ambition, and founding principles |