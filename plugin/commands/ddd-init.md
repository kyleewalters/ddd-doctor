---
command: ddd-init
description: "Scaffold the complete docs/ddd/ Shared Kernel with high-quality starter files."
allowed-tools: Bash, Write, Read, Glob, AskUserQuestion
---

# DDD Doctor — Project Initialization

You are initializing the Domain Modeling Workbench Shared Kernel in the user's current project.

## Behavior

1. Check if `docs/ddd/` already exists.
   - If it does and looks non-empty, ask the user before overwriting anything.

2. Create the full recommended directory structure:
   ```
   docs/ddd/
   ├── README.md
   ├── decisions/
   │   ├── MDR-TEMPLATE.md
   │   └── MDR-001-...
   ├── maps/
   │   ├── README.md
   │   └── context-map.md
   ├── contexts/
   │   └── README.md
   ├── aggregates/
   ├── sessions/
   ├── evidence/
   └── open-questions.md
   ```

3. Copy high-quality starter templates from the plugin's `templates/docs/ddd/` directory into the project (do not blindly overwrite user content).

4. After scaffolding, give the user a clear next step:
   - Run `/ddd` to begin their first modeling session with the Doctor.

5. If the project already has some modeling artifacts, offer to help migrate or integrate them into the new structure.

Be efficient and helpful. After the structure is created, strongly recommend running `/ddd` immediately.