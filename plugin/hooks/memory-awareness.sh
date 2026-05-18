#!/usr/bin/env bash
#
# Simple memory awareness hook for the DDD Doctor
# This can be wired into Claude Code hooks (PreToolUse, SessionStart, etc.)
#
# It prints a short summary of the current modeling state when the user
# is working in a project that has a docs/ddd/ folder.
#

set -e

DDD_DIR="docs/ddd"

if [ -d "$DDD_DIR" ]; then
    echo "🧠 DDD Doctor memory active"
    
    # Count key artifacts
    mdr_count=$(find "$DDD_DIR/decisions" -name "MDR-*.md" 2>/dev/null | wc -l | tr -d ' ')
    open_questions=$(grep -c '^\- \[ \]' "$DDD_DIR/open-questions.md" 2>/dev/null || echo 0)
    
    echo "   • Modeling Decision Records: $mdr_count"
    echo "   • Open Questions: $open_questions"
    
    # Last modified context map (if exists)
    if [ -f "$DDD_DIR/maps/context-map.md" ]; then
        last_updated=$(date -r "$DDD_DIR/maps/context-map.md" '+%Y-%m-%d' 2>/dev/null || echo "unknown")
        echo "   • Primary context map last updated: $last_updated"
    fi
    
    echo ""
    echo "   Tip: Use /ddd or /ddd-status for full modeling assistance."
fi
