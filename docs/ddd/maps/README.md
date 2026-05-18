# Context Maps

This document defines the conventions for creating and maintaining Context Maps as part of the Shared Kernel for the Domain Modeling Workbench.

Context maps are one of the most important artifacts we produce. They provide a shared understanding of the bounded contexts in a domain, how they relate to one another, and the nature of those relationships.

## Purpose

These maps exist so that anyone — whether a human or an agent — can:

- Quickly understand the current landscape of bounded contexts
- See the integration patterns and relationships between contexts
- Understand the reasoning behind key boundary decisions
- Identify areas of tension or future evolution pressure

The goal is to keep maps **glanceable** while still being **deeply readable** when needed.

## Folder Structure and Naming

```
docs/ddd/maps/
├── context-map.md                          # Primary / current overall view (composed)
│
├── payments/
│   └── payments-context-map.md
│
├── loyalty/
│   └── loyalty-context-map.md
│
├── fraud-detection/
│   └── fraud-detection-context-map.md
│
└── ... (other bounded contexts)
```

### Naming Conventions

| Map Type                        | Location                          | Filename Example                          | Notes |
|--------------------------------|-----------------------------------|-------------------------------------------|-------|
| Primary / Composed map         | Root of `maps/`                   | `context-map.md`                          | Always the current best overall view |
| Focused map (per bounded context) | Inside its subfolder            | `payments-context-map.md`                 | Named for easy sharing via email/docs |
| Cross-area or special maps     | Root of `maps/`                   | `context-map-payments-loyalty.md`         | Use when spanning multiple contexts |
| Historical versions            | Same folder as the map            | `payments-context-map-v2.md`              | Only created on material changes |

**Subfolders** are named after the bounded context (e.g., `payments/`, `loyalty/`, `fraud-detection/`).

## Visual Language

We use a **moderate expressive style** that remains easy to replicate on a whiteboard or with sticky notes.

### Guidelines
- Bounded contexts are represented as **subgraphs**.
- The first line in the subgraph is the context name (optionally followed by owning team or context).
- Relationships use clear, human-readable labels.
- Common relationship notations:
  - `Partnership`
  - `Customer-Supplier (upstream)`
  - `Conformist`
  - `<<ACL>>`
  - `<<Shared Kernel>>`
  - `Separate Ways`

### Style Goals
- Keep diagrams readable at a glance.
- Avoid unnecessary internal detail unless it adds real value.
- The notation should translate naturally to physical modeling sessions.

## File Structure and Accompanying Text

Every context map file follows this structure:

```markdown
# Context Map: [Name / Scope]

## Diagram

```mermaid
... (the context map diagram)
```

## Overview

(1–3 sentences describing the purpose and scope of *this specific map*.)

## Key Relationships

| From → To              | Type                  | Description                                                                 | Related MDRs     |
|------------------------|-----------------------|-----------------------------------------------------------------------------|------------------|
| Payments → Loyalty     | Customer-Supplier     | Payments is upstream. Loyalty depends on successful payment events to award points. | MDR-014, MDR-017 |
| Loyalty → Payments     | <<ACL>>               | Loyalty translates its internal model before interacting with Payments.       | MDR-019          |

## Current Tensions & Evolution Pressure

- What is currently painful, risky, or likely to change?
- Any upcoming business or technical shifts that could affect these relationships?

## Scope — What This Map Does Not Show

- Explicitly call out what is intentionally excluded from this view.
- Helps manage expectations and prevents the map from growing uncontrollably.
```

### Key Principles for Text
- The **diagram comes first** so readers see the picture immediately.
- Text lives in the **same file** as the diagram for a cohesive experience.
- Primary maps and focused maps are held to the **same standard** of accompanying text.
- Keep descriptions concise. Deeper reasoning belongs in linked Modeling Decision Records.
- The four standard text elements are:
  1. Short description of each major relationship
  2. Links to relevant Modeling Decision Records
  3. Current pain points or evolution pressure
  4. “What this map does *not* show”

## Versioning

- `context-map.md` (and focused maps) always represent the **current** view.
- Only create a new version when there is a **material change** in the model (e.g., major boundary shift, new context, significant relationship change).
- Keep older versions only when they provide useful historical context.

## How to Use These Maps

1. Start with `context-map.md` for the current overall picture of the domain.
2. Drill into individual context folders for deeper, area-specific detail.
3. Cross-reference with Modeling Decision Records in `../decisions/` for the reasoning behind important choices.
4. Check `open-questions.md` and the “Current Tensions” sections for known areas of friction.

## Relationship to Other Artifacts

- **Modeling Decision Records (MDRs)**: The primary source of “why” behind boundaries and relationships. Maps should link to them rather than duplicate their reasoning.
- **Glossaries**: Live in `../contexts/<context>/glossary.md`.
- **Aggregates and detailed design**: Live in `../aggregates/`.

---

**Last updated:** 2026-05-17

This document is part of the Shared Kernel for the Domain Modeling Workbench. It is intended to be understandable and usable without the `ddd-doctor` tool being active.