# IRYA Decisions Log

This document records key product and architecture decisions.

## ADR-001: PIN Code is the Primary Business Key

**Status:** Accepted

**Decision** The delivery PIN code is the single source of truth for all
shopping operations.

**Reason** Retailer availability, pricing, inventory and delivery depend
on the delivery PIN.

------------------------------------------------------------------------

## ADR-002: Area Name is Read-Only

**Status:** Accepted

**Decision** Area, city and state are derived from the PIN and shown
only for user confidence.

**Reason** Business logic must never rely on locality names.

------------------------------------------------------------------------

## ADR-003: Show Only Available Retailers

**Status:** Accepted

**Decision** Display only retailers that serve the selected PIN.

**Reason** Keeps the interface clean and avoids unnecessary
disappointment.

------------------------------------------------------------------------

## ADR-004: Rank by Best Value

**Status:** Accepted

**Decision** Compare offers using price, delivery time and availability
rather than lowest price alone.

------------------------------------------------------------------------

## ADR-005: Retailer Adapter Pattern

**Status:** Accepted

**Decision** Every retailer integration must implement a common adapter
interface.
