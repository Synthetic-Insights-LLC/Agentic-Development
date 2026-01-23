<!--
TEMPLATE: ACTIVE_CONTEXT.md
PURPOSE: Narrows AI's attention to currently relevant scope. While CLAUDE.md
describes the whole project, this file focuses on what you're working on RIGHT
NOW—reducing context noise and improving suggestion relevance.

WHEN TO UPDATE:
- When starting a new feature or task
- When scope changes significantly
- When switching between different areas of the codebase
- At major milestones within a feature

CUSTOMIZATION:
- Adjust the "Files Being Modified" section to your typical scope size
- Add project-specific requirements categories
- Modify acceptance criteria to match your definition of done
- Add sections for related tickets, design docs, etc.

BEST PRACTICE: Be explicit about what's OUT of scope. This prevents AI from
making "helpful" suggestions that expand beyond your current focus.

See Chapter 3 (Context Management) for details.
-->

# Active Context

**Current Focus:** [Feature/task name]
**Started:** [Date]
**Target Completion:** [Date or "ongoing"]
**Priority:** [P0/P1/P2/P3]

## Scope

### Files Being Modified
- `[path/to/file1.ext]` - [What's being changed and why]
- `[path/to/file2.ext]` - [What's being changed and why]
- `[path/to/file3.ext]` - [What's being changed and why]

### Files to Reference (Read-Only)
- `[path/to/reference1.ext]` - [Why it's relevant]
- `[path/to/reference2.ext]` - [Why it's relevant]

### Files Out of Scope
- `[path/to/avoid.ext]` - [Why not to modify]

## Requirements
- [ ] [Functional requirement 1]
- [ ] [Functional requirement 2]
- [ ] [Non-functional requirement - performance, security, etc.]
- [ ] [Constraint or limitation to respect]

## Technical Approach
[Description of implementation approach - 3-5 sentences covering:
- Overall strategy
- Key technical decisions
- Integration points
- Testing approach]

## Patterns to Follow
- [Pattern from codebase to replicate - with file reference]
- [Convention to maintain]
- [Style to match]

## Out of Scope
- [Related thing that shouldn't be touched this iteration]
- [Future enhancement to ignore for now]
- [Tempting refactor to avoid]

## Open Questions
- [Question 1 - who to ask or how to resolve]
- [Question 2]

## Acceptance Criteria
- [ ] [Criterion 1 - specific and testable]
- [ ] [Criterion 2]
- [ ] [Criterion 3]
- [ ] All tests pass
- [ ] Build succeeds
- [ ] Code review approved
