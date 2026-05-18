---
id: MDR-002
date: 2026-05-17
status: Accepted
participants:
  - Kyle
tags:
  - bounded-contexts
---

# Split Payments and Subscriptions into Separate Contexts

**Decision:** Payments and Subscriptions will be modeled as two distinct bounded contexts with a Customer-Supplier relationship (Payments is upstream).

## Context

During initial Event Storming, it became clear that the language and ownership of subscription lifecycle events are different from core payment processing.

## Options Considered

| Option | Description | Outcome |
|--------|-------------|---------|
| Keep as one context | Simpler model | Rejected — language drift and team ownership issues |
| Full separation with ACL | Maximum independence | Rejected — overkill for current coupling |
| Customer-Supplier (Payments upstream) (Chosen) | Clean dependency direction | Accepted |

## Rationale

Payments should be the source of truth for financial events. Subscriptions can react to those events without needing to own payment logic.

## Consequences

**Positive:**
- Clear ownership boundaries
- Easier to evolve subscription logic independently

**Negative / Risks:**
- Eventual consistency between payment success and subscription state
- Need for reliable event delivery or polling

**Follow-up actions:**
- Define the minimal set of events that should cross the boundary
- Decide on retry / idempotency strategy
