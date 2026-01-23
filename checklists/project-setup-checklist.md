# Project Setup Checklist

This checklist verifies that a project is properly configured for agentic development. The context system (CLAUDE.md, session state, etc.) transforms AI from a generic assistant into a project-aware collaborator.

**Severity:** Critical—complete this for every new project.

**When to use:** Once per project, or when converting an existing project to agentic development.

**Customization:** Add project-specific files, remove items that don't apply to your stack.

Print and check off as you complete each step.

---

## Directory Structure

- [ ] Created `context/` directory with subdirectories:
  - [ ] `context/core/`
  - [ ] `context/architecture/`
  - [ ] `context/guides/`
  - [ ] `context/quality/`
  - [ ] `context/plans/active/`
  - [ ] `context/plans/completed/`

- [ ] Created `.cursor/rules/` directory (for Cursor users)

- [ ] Created `.build_tracking/` directory

---

## Core Context Files

- [ ] **CLAUDE.md** created at project root with:
  - [ ] Overview section
  - [ ] Tech Stack section
  - [ ] Architecture section
  - [ ] Quick Commands section
  - [ ] Project Structure section
  - [ ] Conventions section
  - [ ] Current Focus section

- [ ] **context/core/SESSION_STATE.md** created with:
  - [ ] Last Updated timestamp
  - [ ] Session Summary
  - [ ] Task sections (Completed, In Progress, Blocked)
  - [ ] Next Session Priorities
  - [ ] Build Status

- [ ] **context/core/ACTIVE_CONTEXT.md** created

- [ ] **context/core/TODO.md** created

---

## Quality Files

- [ ] **context/quality/TECHNICAL_DEBT.md** created

- [ ] **context/quality/REVIEW_CHECKLIST.md** created

---

## Configuration Files

- [ ] **Cursor rules** configured (if using Cursor):
  - [ ] `.cursor/rules/project.mdc` created (recommended, Cursor 0.45+)
  - [ ] OR `.cursorrules` at project root (legacy format)

- [ ] **.pre-commit-config.yaml** created and configured

- [ ] **Pre-commit hooks installed**
  - Command: `pre-commit install`

- [ ] **.gitignore** updated with:
  - `.build_tracking/*.log`

---

## Verification

- [ ] Start Claude session in project
- [ ] Run: "Read CLAUDE.md and summarize this project"
- [ ] AI correctly describes project

- [ ] Pre-commit hooks work
  - Make small change
  - Attempt commit
  - Hooks should run

**All checks pass? Project ready for agentic development!**

---

*Project: _______________*

*Date completed: _______________*
