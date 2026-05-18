---
id: MDR-002
date: 2026-05-17
status: Accepted
participants:
  - Kyle
  - DDD Doctor
tags:
  - architecture
  - bounded-contexts
---

# Primary Bounded Context Split for ddd-doctor

**Decision:** Split `ddd-doctor` into two primary bounded contexts — **Domain Modeling Workbench** and **Host Delivery & Packaging** — connected by a Shared Kernel of modeling artifacts under `docs/ddd/`.

## Context

Early modeling work revealed that the core responsibilities of facilitating DDD sessions, ingesting domain knowledge, producing artifacts, and maintaining continuity have fundamentally different forces from the responsibilities of packaging and integrating the experience into many different agentic CLIs and tools (Grok, Claude Code, GitHub Copilot, Cursor, Aider, CLI, MCP, etc.).

The modeling work has relatively stable language and value, while host integration has high rate of change and host-specific concerns.

## Options Considered

| Option | Description | Outcome |
|--------|-------------|---------|
| Single large context | Keep all facilitation, memory, ingestion, and host adapters in one context | Rejected — packaging concerns would pollute and destabilize the modeling core |
| Split along facilitation vs ingestion | Separate "running sessions" from "reading and synthesizing knowledge" | Rejected — the two are too tightly coupled during real modeling work |
| Split into Domain Modeling Workbench vs Host Delivery & Packaging with Shared Kernel (Chosen) | Separate the modeling heart from delivery mechanisms, connected by portable artifacts and conventions in `docs/ddd/` | Accepted |

## Rationale

The Domain Modeling Workbench is the primary source of value for users. It must remain focused on high-quality facilitation, synthesis, and continuity. The Host Delivery & Packaging context must be allowed (and encouraged) to evolve quickly as new hosts and agent platforms appear.

A Shared Kernel of artifacts (`docs/ddd/`) gives us portability and durability across hosts without forcing the modeling logic to know about every delivery mechanism.

## Consequences

**Positive:**
- Modeling quality and focus are protected from packaging and integration churn.
- New hosts can be added with relatively low risk to the core logic.
- Modeling artifacts become the durable, portable record of the work across tools and time.
- The two contexts can evolve at different speeds with clear ownership.

**Negative / Risks:**
- Requires ongoing discipline to keep the Shared Kernel stable, well-documented, and backward-compatible where possible.
- The Delivery layer must stay reasonably in sync with changes to the kernel.
- Some coordination overhead exists when the kernel evolves.

**Follow-up actions / open questions:**
- Define the exact contents and structure of the Shared Kernel (in progress).
- Create rich, self-describing guidance in `docs/ddd/README.md`.
- Establish conventions for Context Maps and other major artifacts.

## Related Artifacts

- Context Map: `maps/context-map.md`
- Shared Kernel structure: `docs/ddd/README.md`
- MDR Template: `decisions/MDR-TEMPLATE.md`

---

**Notes**

This decision was made during the initial modeling of the ddd-doctor product itself. It is expected to be one of the foundational decisions for the architecture.
