<!--
TEMPLATE: TECHNICAL_DEBT.md
PURPOSE: Tracks known issues, shortcuts, and improvements for systematic
paydown. Makes debt visible (instead of hiding in code comments) and enables
prioritized, deliberate resolution rather than ad-hoc firefighting.

WHEN TO UPDATE:
- When you encounter debt while working (add it immediately)
- When you resolve debt items (move to Resolved section)
- During periodic reviews (validate priorities and estimates)
- When impact or priority changes

CUSTOMIZATION:
- Adjust priority definitions to match your team's SLAs
- Add categories (performance debt, security debt, test debt, etc.)
- Add fields relevant to your process (ticket links, owner, etc.)
- Modify effort estimates to your team's velocity

BEST PRACTICE: Add debt when you discover it—not later. The context you have
in the moment is valuable. Use the "Quick Debt Capture" prompt to make this
frictionless.

See Chapter 6 (Technical Debt Management) for details.
-->

# Technical Debt Registry

**Last Updated:** [Date]
**Total Items:** [Count]
**Critical (P0):** [Count]

## Priority Definitions

| Priority | Definition | SLA |
|----------|------------|-----|
| P0 | Blocking development or causing incidents | Immediate |
| P1 | Significant impact on velocity | This sprint |
| P2 | Moderate impact, workaround exists | This quarter |
| P3 | Minor, address when convenient | Backlog |

---

## P0 - Critical

### [DEBT-001] [Short Title]
- **Location:** `[path/to/file:line]`
- **Added:** [Date]
- **Impact:** [Description of impact]
- **Proposed Fix:** [How to fix]
- **Estimated Effort:** [Hours/Days]
- **Blocked By:** [Dependencies, if any]

---

## P1 - High Priority

### [DEBT-002] [Short Title]
- **Location:** `[path/to/file:line]`
- **Added:** [Date]
- **Impact:** [Description of impact]
- **Proposed Fix:** [How to fix]
- **Estimated Effort:** [Hours/Days]

---

## P2 - Medium Priority

### [DEBT-003] [Short Title]
- **Location:** `[path/to/file:line]`
- **Added:** [Date]
- **Impact:** [Description of impact]
- **Proposed Fix:** [How to fix]
- **Estimated Effort:** [Hours/Days]

---

## P3 - Low Priority

### [DEBT-004] [Short Title]
- **Location:** `[path/to/file:line]`
- **Added:** [Date]
- **Impact:** [Description of impact]
- **Proposed Fix:** [How to fix]

---

## Resolved Debt (Last 30 Days)

| ID | Title | Resolved | Resolution |
|----|-------|----------|------------|
| [ID] | [Title] | [Date] | [How resolved] |
