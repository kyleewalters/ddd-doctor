# Hooks

This folder contains hooks that can increase the Doctor's awareness of the modeling state.

## memory-awareness.sh

A simple script that prints a short summary of the current `docs/ddd/` state.

### Usage with Claude Code

You can wire this into your hooks by adding something like this to your Claude Code settings or a custom hook script:

```json
{
  "hooks": {
    "SessionStart": [
      {
        "command": "bash /path/to/ddd-doctor/plugin/hooks/memory-awareness.sh"
      }
    ]
  }
}
```

This will cause a short memory summary to appear whenever you open a project that contains a `docs/ddd/` folder.

You can also run the script manually anytime:

```bash
bash plugin/hooks/memory-awareness.sh
```

---

These hooks are optional but recommended for a smoother experience.