# Domain Modeling Work

This folder contains the living record of our Domain-Driven Design modeling work.

It is intentionally designed to be understandable by humans and agents even when the `ddd-doctor` tool is not active. All major artifacts are self-describing and committed alongside the code.

## What This Folder Contains

| Location              | Purpose |
|-----------------------|---------|
| `README.md`           | This file. Orientation, principles, and how to navigate the work. |
| `decisions/`          | Modeling Decision Records (MDRs). The important choices and their reasoning. |
| `maps/`               | Context maps showing bounded contexts and their relationships. |
| `contexts/`           | Per-bounded-context details (glossaries, local decisions, notes). |
| `aggregates/`         | Detailed design of individual aggregates (invariants, commands, boundaries). |
| `sessions/`           | Records of specific modeling sessions. |
| `evidence/`           | References and pointers to source material that informed the model. |
| `open-questions.md`   | Currently unresolved questions, risks, and areas of friction. |

## Core Principles

- We treat modeling decisions as **explicit trade-offs**, not obvious truths.
- We maintain a clear **Ubiquitous Language** per bounded context.
- We prefer well-justified, reasonably sized aggregates.
- We document both what we chose **and** what we rejected.
- We keep the model alive — it evolves as our understanding improves.

## How to Navigate This Work

1. Start with the latest context map in `maps/`.
2. Read the key Modeling Decision Records in `decisions/`.
3. Drill into specific contexts (`contexts/`) or aggregates (`aggregates/`) as needed.
4. Check `open-questions.md` for known gaps or active areas of discussion.

## Visual Conventions

- Diagrams are written in **Mermaid**.
- Context maps use clear stereotypes and relationship labels.
- Sequence diagrams are used for flows and event timelines where helpful.

## Updating the Model

- Create a new Modeling Decision Record for any significant choice.
- Update the relevant context map when boundaries or relationships change.
- Revise glossaries when language is clarified.
- Record sessions when meaningful modeling work takes place.

See `decisions/README.md` for guidance on writing good MDRs.

## Tools

This modeling work was primarily facilitated using the **Domain Modeling Workbench** (part of `ddd-doctor`).

The artifacts in this folder are portable and do not require the tool to be valuable.

---

*Last updated: 2026-05-17*
