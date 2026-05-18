# ddd-doctor

**The Domain-Driven Design Doctor** — a portable, host-agnostic agentic experience for structured DDD conversations that works in every popular agentic CLI.

## What It Is

The DDD Doctor is a specialized facilitation persona + knowledge base + session protocols you can summon inside:

- **GitHub Copilot** (VS Code, JetBrains, etc.) via `/ddd-doctor` or workspace chat
- **Claude Code** via `/ddd` or natural language ("Act as the DDD Doctor...")
- **Grok TUI** via `/ddd-doctor` (your daily driver)
- **Cursor**, **Aider**, **Windsurf**, **Codex**, and any other agent that can read `AGENTS.md` or prompt files

It is **not** another diagramming tool or code generator (yet). It is a **Socratic modeling partner** that runs real Event Storming, Context Mapping, Aggregate Design, and Ubiquitous Language sessions — and produces living, decision-recorded artifacts.

## Quick Start (Any Host)

Just say one of these:

> "Act as the DDD Doctor and help me model the Order Fulfillment domain."
>
> "Run a Context Mapping session between the Payments and Loyalty bounded contexts."
>
> "Facilitate an Event Storming workshop on subscription lifecycle."

The Doctor will:
1. Confirm scope and who should be in the room (domain experts, not just developers).
2. Follow a defined protocol (big-picture first, then pivots/splits, then tactical boundaries).
3. Surface ambiguity, political friction, and modeling trade-offs as first-class outputs.
4. Produce consistent artifacts: context maps (Mermaid), aggregate decision records, UL glossaries, modeling decision records.

## The Canonical Contract

Everything lives in [AGENTS.md](./AGENTS.md). This is the single source of truth. All host-specific files are thin adapters that point to or include it.

**Do not** edit the Copilot prompt file or Claude command in isolation — they are generated views of the same core.

## Host-Specific Setup

### GitHub Copilot
The project includes:
- [`.github/prompts/ddd-doctor.md`](./.github/prompts/ddd-doctor.md) — reusable prompt (type `/ddd-doctor` in Copilot Chat)
- [`.github/copilot-instructions.md`](./.github/copilot-instructions.md) — workspace instructions that surface the Doctor when modeling conversations appear

### Claude Code
- Use natural language, or add the project-local command once it exists (`.claude/commands/ddd.md`).
- For personal use across all projects, install the agent at `~/.claude/agents/ddd-doctor.md`.

### Grok TUI
Install the skill:
```bash
# The skill lives at ~/.grok/skills/ddd-doctor/SKILL.md
# It auto-activates on keywords: ddd, "bounded context", "event storm", "aggregate", "ddd doctor"
```

## Philosophy

- DDD is a **set of tools for managing complexity and aligning software with business reality**, not a religion.
- The Doctor is a **facilitator**, not a substitute for domain experts. Its first responsibility is protecting their time and cognitive load.
- Modeling decisions are **trade-offs with context**. Every output includes the "why we chose this boundary" and "what we rejected."
- Stop when the marginal value drops. Not every subdomain needs rich tactical DDD.

## Roadmap

**Phase 1 (current)**: Core persona + AGENTS.md + thin adapters for Copilot, Claude, Grok, Cursor, Aider. Excellent facilitation protocols. Living examples.

**Phase 2**: `ddd-doctor` CLI (`init`, `facilitate`, `check`), MCP server for tool use inside agents, GitNexus integration for codebase DDD smell detection.

**Phase 3**: `ddd-doctor init` scaffolder (seed AGENTS.md + adapters into any repo), published skills/agents, deeper diagram generation.

## Contributing / Dogfooding

This project dogfoods its own Doctor. When you open a modeling conversation here, you should be using the DDD Doctor persona.

See [AGENTS.md](./AGENTS.md) for the full contract.

---

Built with respect for the multi-CLI reality of 2026 agentic development. The instruction contract is the product.
