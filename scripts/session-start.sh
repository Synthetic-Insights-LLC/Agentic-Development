#!/bin/bash
# session-start.sh
# Initialize a development session
# Usage: ./session-start.sh

echo "========================================"
echo "  Starting Development Session"
echo "  $(date '+%Y-%m-%d %H:%M')"
echo "========================================"

if [ ! -f "CLAUDE.md" ]; then
    echo "! No CLAUDE.md found. Run init-project.sh first."
    exit 1
fi

echo ""
echo "Project: $(head -1 CLAUDE.md | sed 's/# //')"
echo ""

if [ -f "context/core/SESSION_STATE.md" ]; then
    echo "Last Session:"
    grep "Last Updated:" context/core/SESSION_STATE.md || echo "  Unknown"
    echo ""
    echo "Next Priorities:"
    sed -n '/## Next Session/,/##/p' context/core/SESSION_STATE.md | grep "^[0-9]" | head -3 | sed 's/^/  /'
fi

echo ""
echo "========================================"
echo ""
echo "Start command:"
echo ""
echo "  claude 'Read CLAUDE.md and context/core/SESSION_STATE.md."
echo "  Summarize state and recommend what to work on.'"
echo ""
