# Cursor Rules Template (.mdc format)

Place this file at `.cursor/rules/project.mdc` in your project root.

```markdown
---
description: "Core project conventions and coding standards"
alwaysApply: true
---

# Project Rules for [Project Name]

## Project Context
- This is a [language] project using [framework]
- Target platform: [platform]
- Architecture: [pattern - e.g., MVVM, MVC, Clean Architecture]

## Code Style
- Use [style guide reference]
- Indentation: [spaces/tabs, count]
- Line length: [max characters]
- Naming: [camelCase/snake_case/PascalCase]

## Conventions
- [Convention 1 with example]
- [Convention 2 with example]
- [Convention 3 with example]

## Patterns to Follow
- [Pattern 1] - See `[example file]`
- [Pattern 2] - See `[example file]`

## Patterns to Avoid
- Never [anti-pattern 1]
- Never [anti-pattern 2]

## Error Handling
- [How errors should be handled]
- [Exception vs return value preferences]

## Testing
- Test framework: [framework]
- Test location: `[path]`
- Test naming: [convention]
- Coverage requirements: [percentage]

## Build Commands
- Build: `[command]`
- Test: `[command]`
- Lint: `[command]`
- Format: `[command]`

## Important Files
- `CLAUDE.md` - Project context
- `context/core/SESSION_STATE.md` - Session continuity
- `context/core/ACTIVE_CONTEXT.md` - Current focus

## When Modifying Code
1. Check build status after changes
2. Run tests before committing
3. Update SESSION_STATE.md at session end
4. Log technical debt in TECHNICAL_DEBT.md
5. Follow the 100-line rule (build every ~100 lines)

## Dependencies
- Do not add new dependencies without discussion
- Prefer standard library over third-party when possible

## Security
- Never commit secrets or API keys
- Validate all user input
- Use parameterized queries for database operations
```

## File-Specific Rules Template

For rules that apply only to certain files, create additional `.mdc` files with `globs`:

```markdown
---
description: "React component conventions"
globs: ["src/components/**/*.tsx", "src/components/**/*.jsx"]
---

# React Component Rules

## Component Structure
- Use functional components with hooks
- Props interface above component definition
- Export as default at file end

## Naming
- PascalCase for component files and names
- camelCase for hooks (useXxx)
```

## Migration from .cursorrules

If migrating from the legacy `.cursorrules` format:

1. Create the `.cursor/rules/` directory
2. Move your content to `.cursor/rules/project.mdc`
3. Add the frontmatter block at the top
4. Optionally delete the old `.cursorrules` file

The content structure remains the same - only the location and frontmatter change.
