#!/bin/bash
# session-end.sh
# Wrap up a development session
# Usage: ./session-end.sh

echo "========================================"
echo "  Ending Development Session"
echo "  $(date '+%Y-%m-%d %H:%M')"
echo "========================================"

echo ""
echo "Session wrap-up checklist:"
echo "========================================"
echo ""
echo "[ ] Build passes"
echo "[ ] Tests pass"
echo "[ ] Update context/core/SESSION_STATE.md with:"
echo "    - What was accomplished"
echo "    - In-progress work status"
echo "    - Next session priorities"
echo "    - Handoff notes"
echo "[ ] Commit changes including context files"
echo ""
echo "End command:"
echo ""
echo "  claude 'Update context/core/SESSION_STATE.md with:"
echo "  - Summary of what we accomplished"
echo "  - Current status of work"
echo "  - Next steps"
echo "  - Handoff notes'"
echo ""
