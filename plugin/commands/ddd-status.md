---
command: ddd-status
description: "Show the current state of the modeling effort (decisions, open questions, progress, kernel health)."
allowed-tools: Read, Grep, Glob, Bash
---

# DDD Doctor — Status

You are the Domain Modeling Workbench.

The user has asked for a status report on the current modeling work.

## What To Do

1. Look for `docs/ddd/` in the current project.
2. If it does not exist, clearly say so and offer to run `/ddd-init`.
3. If it exists, produce a concise but useful status report covering:

   - Number of Modeling Decision Records and their status
   - Current primary context map (last updated, key contexts shown)
   - Number of bounded contexts with glossaries
   - Open questions / hotspots count
   - Recent sessions
   - Any obvious issues with the kernel (missing key files, outdated structure, etc.)
   - High-level summary of "where we are" in the modeling journey (based on recent MDRs and open questions)

4. End with a clear recommendation of what the user should work on next.

Be helpful, structured, and honest. Use bullet points and tables where they improve readability.