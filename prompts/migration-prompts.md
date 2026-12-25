# Migration Prompts

Prompts for migrating existing projects and updating AI assistants to the current agentic development approach.

---

## Cursor: Migrate Project to Modern Rules Format

Use this prompt in Cursor to migrate a project from the deprecated `.cursorrules` format to the modern `.cursor/rules/*.mdc` format.

```
Migrate this project's AI rules configuration to the modern Cursor format.

BACKGROUND:
The legacy `.cursorrules` file at project root is deprecated as of Cursor 0.45+. The modern approach uses `.cursor/rules/*.mdc` files with frontmatter metadata.

MIGRATION STEPS:

1. ANALYZE EXISTING CONFIGURATION
   Check for these files and report what you find:
   - `.cursorrules` at project root (legacy)
   - `.cursor/rules/` directory (modern)
   - `CLAUDE.md` at project root
   - Any other AI configuration files

2. CREATE MODERN STRUCTURE
   Create the `.cursor/rules/` directory if it doesn't exist.

3. MIGRATE RULES CONTENT
   If `.cursorrules` exists:
   - Create `.cursor/rules/project.mdc` with this structure:

   ```markdown
   ---
   description: "Core project conventions and coding standards"
   alwaysApply: true
   ---

   [Content from .cursorrules goes here]
   ```

   If `.cursorrules` doesn't exist but `CLAUDE.md` does:
   - Create `.cursor/rules/project.mdc` based on CLAUDE.md content
   - Include: project context, conventions, patterns, build commands

4. ADD FILE-SPECIFIC RULES (Optional)
   If the project has distinct areas that need different rules, suggest creating additional .mdc files with globs. For example:
   - `.cursor/rules/frontend.mdc` with globs for React/Vue components
   - `.cursor/rules/backend.mdc` with globs for API files
   - `.cursor/rules/tests.mdc` with globs for test files

5. UPDATE LEGACY FILE
   If `.cursorrules` exists, add a deprecation notice at the top:
   ```
   # DEPRECATED - See .cursor/rules/project.mdc
   # This file is kept for compatibility with older Cursor versions.
   # For Cursor 0.45+, rules are in .cursor/rules/*.mdc
   ```

6. VERIFY SYNCHRONIZATION
   Ensure `.cursor/rules/project.mdc` and `CLAUDE.md` have consistent information about:
   - Project conventions
   - Build commands
   - Important files
   - Patterns to follow/avoid

REPORT:
- List all files created or modified
- Show the frontmatter configuration used
- Note any file-specific rules you recommend adding
- Confirm CLAUDE.md and Cursor rules are synchronized

Show me each file as you create or modify it.
```

---

## Claude Code: Current Agentic Development Standards

Use this prompt at the start of a Claude Code session to ensure Claude is aware of the current standards and approach.

```
I'm using the agentic development approach from the book "Agentic Development: The Complete Guide to AI-Assisted Coding."

CURRENT STANDARDS (as of January 2025):

1. CONTEXT FILE SYSTEM
   The project should have these context files:
   - `CLAUDE.md` at project root - Project context you read first
   - `context/core/SESSION_STATE.md` - Session continuity
   - `context/core/ACTIVE_CONTEXT.md` - Current focus area
   - `context/core/TODO.md` - Task tracking
   - `context/quality/TECHNICAL_DEBT.md` - Debt registry
   - `context/architecture/SYSTEM_MAP.md` - Architecture overview
   - `context/architecture/DECISIONS.md` - Architecture Decision Records

2. CURSOR RULES (Important Update)
   The legacy `.cursorrules` file is DEPRECATED. Modern Cursor uses:
   - `.cursor/rules/*.mdc` files with frontmatter metadata
   - Format includes `description` and `alwaysApply` or `globs` in YAML frontmatter
   - Multiple .mdc files can target different file patterns

   When creating Cursor rules, use this format:
   ```markdown
   ---
   description: "Rule description"
   alwaysApply: true
   ---

   # Rules content here
   ```

3. CROSS-TOOL COMPATIBILITY
   - `CLAUDE.md` - Works with Claude Code (this tool)
   - `.cursor/rules/*.mdc` - Works with Cursor IDE
   - `AGENTS.md` - Emerging standard that works across Cursor, GitHub Copilot, Google Jules, OpenAI Codex

4. SESSION WORKFLOW
   - Start: Read CLAUDE.md and SESSION_STATE.md, summarize current state
   - During: Update ACTIVE_CONTEXT.md as focus changes
   - End: Update SESSION_STATE.md with summary, next steps, handoff notes

5. QUALITY PRACTICES
   - Build after every ~100 lines of changes
   - Run pre-commit hooks before committing
   - Log technical debt when taking shortcuts
   - Update context files to reflect current state

YOUR TASK:
First, read CLAUDE.md and context/core/SESSION_STATE.md to understand this project.
Then summarize:
- What this project is
- What was done in the previous session
- What should be the focus today

If any context files are missing, let me know and offer to create them.
```

---

## Claude Code: Full Project Audit and Update

Use this prompt to have Claude Code audit a project and update it to current standards.

```
Audit this project's agentic development setup and update it to current standards.

CURRENT STANDARDS CHECK:

1. DIRECTORY STRUCTURE
   Required directories:
   - context/core/
   - context/architecture/
   - context/guides/
   - context/quality/
   - context/plans/active/
   - context/plans/completed/
   - .cursor/rules/ (for Cursor users)
   - .build_tracking/

2. CONTEXT FILES
   Check for and report status of:
   - [ ] CLAUDE.md (project root)
   - [ ] context/core/SESSION_STATE.md
   - [ ] context/core/ACTIVE_CONTEXT.md
   - [ ] context/core/TODO.md
   - [ ] context/quality/TECHNICAL_DEBT.md
   - [ ] context/quality/REVIEW_CHECKLIST.md
   - [ ] context/architecture/SYSTEM_MAP.md
   - [ ] context/architecture/DECISIONS.md

3. CURSOR RULES MIGRATION
   Check current state:
   - Does `.cursorrules` exist? (legacy, deprecated)
   - Does `.cursor/rules/` directory exist? (modern)
   - Does `.cursor/rules/project.mdc` exist? (modern format)

   If only legacy `.cursorrules` exists:
   - Create `.cursor/rules/` directory
   - Create `.cursor/rules/project.mdc` with proper frontmatter
   - Add deprecation notice to `.cursorrules`

4. QUALITY INFRASTRUCTURE
   Check for:
   - [ ] .pre-commit-config.yaml exists
   - [ ] pre-commit hooks are installed
   - [ ] .gitignore includes appropriate entries

5. SYNCHRONIZATION CHECK
   Verify consistency between:
   - CLAUDE.md conventions and .cursor/rules/project.mdc
   - Build commands match actual project setup
   - File references point to existing files

ACTIONS:
1. Report what exists and what's missing
2. For missing items, offer to create them with appropriate content
3. For outdated items (like legacy .cursorrules), offer to migrate
4. For inconsistencies, highlight and suggest fixes

Ask for my approval before making any changes.
Report a final checklist of the project's agentic development status.
```

---

## Quick Migration Commands

For projects that just need the directory structure updated:

**Bash (run in project root):**
```bash
# Create modern Cursor rules directory
mkdir -p .cursor/rules

# If .cursorrules exists, migrate it (an existing project.mdc is kept)
if [ -f ".cursor/rules/project.mdc" ]; then
    echo ".cursor/rules/project.mdc exists, keeping it"
elif [ -f ".cursorrules" ]; then
    echo "---" > .cursor/rules/project.mdc
    echo 'description: "Core project conventions"' >> .cursor/rules/project.mdc
    echo "alwaysApply: true" >> .cursor/rules/project.mdc
    echo "---" >> .cursor/rules/project.mdc
    echo "" >> .cursor/rules/project.mdc
    cat .cursorrules >> .cursor/rules/project.mdc
    echo "Migrated .cursorrules to .cursor/rules/project.mdc"
fi
```

---

## Notes

- The `.cursorrules` file still works in Cursor but is deprecated
- You can keep both formats during transition for compatibility
- AGENTS.md is an emerging cross-tool standard worth considering for new projects
- Always keep CLAUDE.md and Cursor rules synchronized with the same conventions
