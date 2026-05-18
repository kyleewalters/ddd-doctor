# DDD Doctor — Claude Code Plugin

The official plugin for the **Domain Modeling Workbench** (DDD Doctor).

## Installation (Claude Code)

```bash
# Symlink the plugin
ln -s /path/to/ddd-doctor/plugin ~/.claude/plugins/ddd-doctor

# Make the CLI available globally (recommended)
ln -s /path/to/ddd-doctor/bin/ddd-doctor /usr/local/bin/ddd-doctor
chmod +x /usr/local/bin/ddd-doctor
```

Restart Claude Code after installation.

## Available Commands

- `/ddd` or `/ddd-doctor` — Main activation command (recommended)
- `/ddd-init` — Scaffold the full `docs/ddd/` Shared Kernel
- `/ddd-status` — Show current modeling state and recommendations

## Standalone CLI

You can also use the Doctor from any terminal:

```bash
ddd-doctor init
ddd-doctor status
ddd-doctor doctor
```

## Copilot Support

Copy `templates/.github/prompts/ddd-doctor.md` into any project for GitHub Copilot support.

## Hooks

A basic memory awareness hook is available at `hooks/memory-awareness.sh`. Wire it into your Claude Code hooks (SessionStart, PreToolUse, etc.) if you want automatic context injection when working in projects with `docs/ddd/`.

## Philosophy

- Strong continuity through the `docs/ddd/` Shared Kernel
- Flexible during exploration, consistent on publish
- Excellent long-term memory of decisions and state
- Works across greenfield, legacy, and ongoing modeling

## Status

Early but usable (v0.1+). Actively developed based on real modeling usage.