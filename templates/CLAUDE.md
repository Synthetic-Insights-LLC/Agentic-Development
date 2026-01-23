<!--
TEMPLATE: CLAUDE.md
PURPOSE: Primary context file that AI reads first. Think of this as the
"briefing document" that brings AI up to speed on your project.

WHEN TO UPDATE:
- When tech stack changes
- When architecture evolves
- When conventions are added/modified
- When project structure changes
- When current focus shifts

CUSTOMIZATION:
- Fill in all bracketed sections with your specific details
- Remove sections that don't apply to your project
- Add sections for patterns unique to your codebase
- Keep it concise—AI reads this every session

See Chapter 3 (Context Management) and Chapter 16 (File Templates) for details.
-->

# [Project Name]

## Overview
[2-3 sentences describing what this project does and its purpose.
Be specific about the problem it solves and who uses it.]

## Tech Stack
- **Language:** [e.g., Swift 6, TypeScript 5.x, Python 3.12]
- **Framework:** [e.g., SwiftUI, React 18, FastAPI]
- **Platform:** [e.g., iOS 18+, Node 20+, AWS Lambda]
- **Database:** [e.g., PostgreSQL, SwiftData, MongoDB]
- **Key Dependencies:** [List 3-5 major libraries]

## Architecture
[Brief architecture description - 2-3 sentences covering the pattern
(MVC, MVVM, etc.), how components communicate, and any key design decisions.]

## Quick Commands

| Action | Command |
|--------|---------|
| Build | `[build command]` |
| Test | `[test command]` |
| Run | `[run command]` |
| Lint | `[lint command]` |
| Format | `[format command]` |

## Project Structure
```
[root]/
├── [src folder]/       # [Description]
│   ├── [subfolder]/    # [Description]
│   └── [subfolder]/    # [Description]
├── [tests folder]/     # [Description]
├── [config folder]/    # [Description]
└── [other folders]/    # [Description]
```

## Conventions
- [Convention 1 - e.g., "Use async/await, never completion handlers"]
- [Convention 2 - e.g., "All public APIs must have documentation comments"]
- [Convention 3 - e.g., "Test files mirror source structure in Tests/"]
- [Convention 4 - e.g., "Maximum file size: 400 lines"]
- [Convention 5 - e.g., "Error handling: throw, don't return optionals"]

## Context Files
| File | Purpose |
|------|---------|
| `context/core/SESSION_STATE.md` | Current session status |
| `context/core/ACTIVE_CONTEXT.md` | Current focus areas |
| `context/architecture/SYSTEM_MAP.md` | Detailed architecture |
| `context/quality/TECHNICAL_DEBT.md` | Debt registry |

## Current Focus
[What's being worked on right now - update this section regularly.
Include current sprint goals or active feature work.]

## Important Notes
- [Any critical information AI should always consider]
- [Security considerations, deployment notes, etc.]
