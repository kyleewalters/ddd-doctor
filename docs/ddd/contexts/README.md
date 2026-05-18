# Contexts & Glossaries

This folder contains per-bounded-context information, primarily **glossaries** that capture the Ubiquitous Language used within each context.

## Purpose

A glossary defines the specific meaning of terms *inside one bounded context*. The same word can (and often does) mean different things in different contexts. Keeping glossaries context-specific is a core DDD practice.

## Location & Structure

Each bounded context has its own folder:

```
docs/ddd/contexts/
├── payments/
│   └── glossary.md
├── loyalty/
│   └── glossary.md
├── fraud-detection/
│   └── glossary.md
└── ...
```

### File Naming

- Always use `glossary.md` inside the context folder.
- Do **not** create a single global glossary at the top level.

## Glossary Format

We use a simple, lightweight markdown table with the following columns:

| Term              | Definition                                                                 | Examples                                      | Notes / Rationale                          |
|-------------------|----------------------------------------------------------------------------|-----------------------------------------------|--------------------------------------------|
| Term Name         | A clear, single-sentence definition of what the term means *in this context*. | Real-world examples of correct usage          | Important business rules, edge cases, links to MDRs, and "This is *not*..." when relevant |

### Guidelines

- **Keep entries lightweight** by default. Only add detail when it clarifies complexity or important nuance.
- **"This is *not*..."** should be included in the Notes column only when it adds real value (not required for every term).
- **Examples** should show correct usage within the context. Non-examples can go in Notes if helpful.
- Link to relevant Modeling Decision Records (MDRs) in the Notes column when a term is tied to a key decision.
- Definitions should focus on the **business meaning**, not technical implementation.

### Example

```markdown
# Payments Glossary

| Term              | Definition                                                                 | Examples                                      | Notes / Rationale                                      |
|-------------------|----------------------------------------------------------------------------|-----------------------------------------------|--------------------------------------------------------|
| Payment           | A successfully captured transfer of funds from a customer to the merchant. | - Order paid by credit card<br>- Subscription renewal via Apple Pay | Triggers `PaymentCaptured` domain event. See MDR-014. |
| Authorization     | A temporary hold placed on funds that has not yet been captured.           | - Pre-authorization for a hotel booking       | Not considered a Payment until captured.               |
| Refund            | A reversal of a previously captured Payment.                               | - Customer returns a defective product        | Does not automatically reverse loyalty points.         |
| Payment Method    | The channel or instrument used by a customer to initiate a payment.        | - Credit Card<br>- Apple Pay<br>- Bank Transfer | Distinct from a saved Payment Instrument.              |
```

## Principles

- One glossary per bounded context.
- No global or cross-context glossary.
- The glossary is a living artifact — update it as language and understanding evolve.
- Glossaries support both humans and agents working with the model.

## Relationship to Other Artifacts

- **Context Maps** (`../maps/`): Glossaries help clarify terms shown on maps.
- **Modeling Decision Records** (`../decisions/`): Link from glossary entries to MDRs when a term’s meaning was shaped by a key decision.
- **Aggregates** (`../aggregates/`): Terms defined here often appear in aggregate designs.

---

**Last updated:** 2026-05-17

This document is part of the Shared Kernel for the Domain Modeling Workbench. It is intended to be understandable without the `ddd-doctor` tool being active.
