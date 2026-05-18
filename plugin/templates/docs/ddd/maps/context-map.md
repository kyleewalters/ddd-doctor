# Context Map: Payments & Subscriptions (Initial)

## Diagram

```mermaid
graph LR
    subgraph Payments["Payments"]
        P1[Payment]
        P2[Refund]
        P3[Authorization]
    end
    
    subgraph Subscriptions["Subscriptions"]
        S1[Subscription]
        S2[Billing Period]
        S3[Renewal]
    end

    Payments -- "Customer-Supplier<br/>(upstream)" --> Subscriptions
    Subscriptions -- "<<ACL>>" --> Payments
```

## Overview

Current high-level view of the relationship between Payments and Subscriptions as of May 2026.

## Key Relationships

| From → To              | Type                  | Description                                                                 | Related MDRs |
|------------------------|-----------------------|-----------------------------------------------------------------------------|--------------|
| Payments → Subscriptions | Customer-Supplier   | Payments is the upstream source of truth for financial events. Subscriptions react to successful payments and refunds. | MDR-002 |
| Subscriptions → Payments | <<ACL>>             | Subscriptions translates its internal subscription model before calling Payments. | MDR-002 |

## Current Tensions & Evolution Pressure

- Unclear ownership of "Billing Period" and recurring billing logic
- Need for reliable event delivery between the two contexts
- Potential future split of Billing as its own context

## Scope — What This Map Does Not Show

- Internal aggregates and consistency boundaries
- Technical integration patterns (events vs polling)
- Detailed subscription lifecycle states
- Future Billing bounded context
