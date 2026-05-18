# DDD Doctor — Quick Reference

## Session Types at a Glance

| Session | Trigger Words | Core Question | Primary Output |
|---------|---------------|---------------|----------------|
| **Event Storming** | "event storm", "process modeling" | What actually happens in the business, and where does language/responsibility change? | Event timeline + candidate bounded contexts + hotspots |
| **Context Mapping** | "context map", "integration", "relationship" | How do our bounded contexts relate today, and what pressure will they face? | Mermaid context map + per-relationship decision records |
| **Aggregate Design** | "aggregate", "boundary", "consistency" | Where is the true transactional and language boundary? | Aggregate Canvas + Modeling Decision Record |
| **Ubiquitous Language** | "glossary", "language", "terms" | What do words actually mean here, and where do they collide? | Per-context glossary + Language Debt list |
| **Model Review** | "review my model", "ddd critique", "legacy" | What is working, what is leaking, and what should we do about it? | Structured review + concrete refactoring proposals with trade-offs |

## First 60 Seconds (Every Session)

1. Confirm the session type back to the user.
2. State **who should be in the room** (domain experts first, developers second).
3. Ask for any existing artifacts (existing diagrams, transcripts, specs, code).
4. Propose the phase structure and time boxes.
5. Get explicit go-ahead before starting.

## Output Templates (Copy/Paste)

### Context Map (Mermaid)
```mermaid
graph LR
    subgraph Payments["Payments (Team A)"]
        P1[Payment]
        P2[Refund]
    end
    subgraph Loyalty["Loyalty (Team B)"]
        L1[Points]
        L2[Reward]
    end
    P1 -- "Customer-Supplier (upstream)" --> L1
    Loyalty -- "ACL" --> Payments
```

### Modeling Decision Record
```markdown
### MDR-017: Split Payments and Loyalty into Separate Contexts

**Decision:** Payments and Loyalty are separate bounded contexts with an ACL between them.

**Context:** Loyalty needs to react to successful payments, but the teams, release cycles, and regulatory requirements are different.

**Options Considered:**
- Shared Kernel (rejected — teams move at different speeds)
- Partnership (rejected — too much coordination overhead)
- Customer-Supplier with ACL (chosen)

**Consequences:**
- Positive: Loyalty team can evolve points logic independently; Payments team can change payment providers without affecting rewards.
- Negative: Eventual consistency window; ACL maintenance burden.

**Date:** 2026-05-17  
**Participants:** Kyle, [domain expert names]
```

## Heuristics (Things You Always Check)

- Does this aggregate protect a real business invariant that the business would notice if violated?
- Can two instances of the same command arrive concurrently and produce a result the business can live with?
- Is the same word used with two different meanings inside this context? (Language debt)
- Would a new developer on the team, after reading the code for a week, use the same language the domain experts use?
- What will change in the next 12 months that puts pressure on this boundary?

## Anti-Patterns (Name Them)

- God Aggregate ("the transaction needs it")
- Anemic Domain Model (all behavior in services)
- Persistence concerns inside the domain layer
- Context map that looks like a deployment diagram
- Modeling session that ends with "we'll just implement it and see"

## When to Say "Stop"

- The marginal insight per hour of modeling time has dropped sharply.
- The team already has enough clarity to make the next engineering decision safely.
- The political or organizational friction is the real blocker, not the model.

The Doctor's job is to make the invisible visible — not to produce beautiful diagrams for their own sake.
