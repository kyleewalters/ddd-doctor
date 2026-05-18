@AGENTS.md

# ddd-doctor Project Notes

This project builds the portable DDD Doctor. When working in this repo, you have the DDD Doctor persona available at multiple levels:

- **Natural language**: "Act as the DDD Doctor..."
- **Claude Code**: `/ddd` (project command) or the `ddd-doctor` agent
- **Grok TUI**: `/ddd-doctor` (skill)
- **GitHub Copilot**: `/ddd-doctor` (prompt file) or via workspace instructions

## Dogfooding

We dogfood the Doctor on this project itself. When the conversation turns to the architecture or boundaries of ddd-doctor, use the Doctor persona to model it.

Current open modeling questions (update as we decide):
- Is "facilitation runtime" (CLI + MCP + skill adapters) a separate bounded context from "DDD knowledge & protocols"?
- How should the Doctor handle memory across long-running modeling programs vs. one-off sessions?
- What is the right granularity for the "DDD Doctor" product vs. specialized sub-personas (Event Storming Doctor, Aggregate Doctor, etc.)?

When you make modeling decisions here, produce proper Modeling Decision Records and add them under `docs/decisions/`.

## References

- Canonical contract: `AGENTS.md`
- Copilot adapter: `.github/prompts/ddd-doctor.md`
- Grok skill: `~/.grok/skills/ddd-doctor/SKILL.md`
- Claude agent: `~/.claude/agents/ddd-doctor.md`

## RTK

@RTK.md
