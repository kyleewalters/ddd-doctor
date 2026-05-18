# Modeling Decision Records (MDRs)

This folder contains the Modeling Decision Records for this project.

## Purpose

Modeling Decision Records capture the important choices we make while defining or refining domains. They exist so that:

- Future participants (human or agent) can understand **why** we made a decision.
- We avoid relitigating settled trade-offs.
- The reasoning remains visible even when the people who made the decision are no longer involved.

## When to Create an MDR

Create a new MDR when you make a decision that is:

- Non-obvious
- Likely to be questioned later
- A boundary, relationship, or aggregate choice
- A significant trade-off with meaningful consequences

Do **not** create an MDR for every small modeling detail. Use judgment.

## Format

All MDRs must follow the template in `MDR-TEMPLATE.md`.

Key characteristics of a good MDR:
- **Glanceable** — A reader should understand the decision and its outcome within 10–15 seconds.
- **Deeply readable** — A reader should be able to understand the full context, alternatives considered, and reasoning if they invest a few minutes.
- Explicit about **rejected alternatives** and **consequences**.

## Naming Convention

`MDR-NNN-short-kebab-case-title.md`

Examples:
- `MDR-002-primary-bounded-context-split.md`
- `MDR-003-split-payments-and-loyalty.md`

The number should be sequential. The title should be short but descriptive.

## Status Values

- **Accepted** — This is the current decision.
- **Proposed** — Under discussion or review.
- **Superseded** — Replaced by a later decision (link to the new MDR).
- **Deprecated** — No longer relevant but kept for historical context.

## Writing Guidance

- Write for someone who was **not in the room**.
- Be specific about the forces that drove the decision.
- Include both positive and negative consequences.
- Link to related artifacts (context maps, glossaries, other MDRs, evidence).
- Use the present tense when describing the decision.

## Location

All MDRs live in this folder (`docs/ddd/decisions/`).

Do not scatter modeling decisions across the broader documentation.
