#!/bin/bash
# init-project.sh
# Initialize agentic development structure in a project
# Usage: ./init-project.sh [project-name]

set -e

PROJECT_NAME="${1:-$(basename $(pwd))}"

echo "========================================"
echo "  Initializing Agentic Project"
echo "  Project: $PROJECT_NAME"
echo "========================================"

# Create directories
echo ""
echo "Creating directory structure..."

mkdir -p context/{core,architecture,guides,quality,plans/active,plans/completed}
mkdir -p .cursor/rules
mkdir -p .build_tracking

echo "[OK] Directory structure created"

# Create CLAUDE.md
if [ ! -f "CLAUDE.md" ]; then
    cat > CLAUDE.md << EOF
# $PROJECT_NAME

## Overview
[Describe what this project does]

## Tech Stack
- **Language:** [language]
- **Framework:** [framework]
- **Platform:** [platform]

## Quick Commands

| Action | Command |
|--------|---------|
| Build | \`[command]\` |
| Test | \`[command]\` |
| Run | \`[command]\` |

## Conventions
- [Add conventions]

## Current Focus
[Update regularly]
EOF
    echo "[OK] CLAUDE.md created"
else
    echo "! CLAUDE.md exists, skipping"
fi

# Create SESSION_STATE.md
if [ ! -f "context/core/SESSION_STATE.md" ]; then
    cat > context/core/SESSION_STATE.md << EOF
# Session State

**Last Updated:** $(date '+%B %d, %Y')
**Session Focus:** Initial setup

## Session Summary
Project initialized with agentic development structure.

## Completed This Session
- [x] Created context structure

## In Progress
- [ ] Configure project settings

## Next Session Priorities
1. Fill in CLAUDE.md
2. Set up quality gates

## Build Status
- **Last Build:** Not yet run
EOF
    echo "[OK] SESSION_STATE.md created"
fi

# Create ACTIVE_CONTEXT.md
if [ ! -f "context/core/ACTIVE_CONTEXT.md" ]; then
    cat > context/core/ACTIVE_CONTEXT.md << EOF
# Active Context

**Current Focus:** Initial Setup
**Started:** $(date '+%B %d, %Y')

## Scope
Setting up agentic development infrastructure.

## Requirements
- [ ] Complete CLAUDE.md
- [ ] Configure build commands
- [ ] Set up quality gates
EOF
    echo "[OK] ACTIVE_CONTEXT.md created"
fi

# Create other files
touch context/core/TODO.md 2>/dev/null || true
touch context/architecture/SYSTEM_MAP.md 2>/dev/null || true
touch context/architecture/ARCHITECTURE_DECISIONS.md 2>/dev/null || true
touch context/guides/CODE_PATTERNS.md 2>/dev/null || true
touch context/guides/LESSONS_LEARNED.md 2>/dev/null || true
touch context/quality/TECHNICAL_DEBT.md 2>/dev/null || true
touch context/quality/REVIEW_CHECKLIST.md 2>/dev/null || true
touch .build_tracking/BUILD_STATUS.md 2>/dev/null || true

echo "[OK] Supporting files created"

# Create Cursor rules (.mdc format - modern)
if [ ! -f ".cursor/rules/project.mdc" ]; then
    cat > .cursor/rules/project.mdc << EOF
---
description: "Core project conventions for $PROJECT_NAME"
alwaysApply: true
---

# Project Rules for $PROJECT_NAME

## Important Files
- CLAUDE.md - Project context
- context/core/SESSION_STATE.md - Session state

## When Modifying Code
1. Check build after changes
2. Run tests before committing
3. Update SESSION_STATE.md at session end

## Conventions
[Add project-specific conventions here]
EOF
    echo "[OK] .cursor/rules/project.mdc created"
fi

# Also create legacy .cursorrules for older Cursor versions
if [ ! -f ".cursorrules" ]; then
    cat > .cursorrules << EOF
# Cursor Rules for $PROJECT_NAME
# NOTE: This is the legacy format. For Cursor 0.45+, see .cursor/rules/project.mdc

## Important Files
- CLAUDE.md - Project context
- context/core/SESSION_STATE.md - Session state

## When Modifying Code
1. Check build after changes
2. Run tests before committing
3. Update SESSION_STATE.md at session end
EOF
    echo "[OK] .cursorrules created (legacy format)"
fi

echo ""
echo "========================================"
echo "[OK] Agentic project initialized!"
echo "========================================"
echo ""
echo "Next steps:"
echo "1. Fill in CLAUDE.md with project details"
echo "2. Run setup-quality-gates.sh"
echo ""
