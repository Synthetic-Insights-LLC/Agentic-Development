# Code Review Checklist

Code review is quality assurance for humans and AI alike. This checklist ensures nothing gets missed—security vulnerabilities, performance issues, or simple bugs. Use it whether you're reviewing AI-generated code, teammate code, or your own.

**Severity:** Important—use for every pull request.

**When to use:** Before merging any code into the main branch.

**Customization:** Add checks specific to your stack (e.g., iOS accessibility, React hooks rules). Remove items that don't apply. Adjust thresholds (file size, coverage requirements) to match your team's standards.

Use for every pull request review.

---

## Before Requesting Review

- [ ] All tests pass locally
- [ ] Build succeeds
- [ ] Self-reviewed the diff
- [ ] Updated relevant documentation
- [ ] No console.log/print statements left
- [ ] No commented-out code
- [ ] PR description is complete

---

## Functionality

- [ ] Code does what the PR description says
- [ ] Edge cases are handled
- [ ] Error handling is appropriate
- [ ] No obvious bugs
- [ ] Behavior matches requirements

---

## Code Quality

- [ ] Follows project conventions (check CLAUDE.md)
- [ ] Clear naming (variables, functions, classes)
- [ ] No unnecessary complexity
- [ ] DRY - no duplicate code
- [ ] Functions/methods are focused (single responsibility)
- [ ] File size reasonable (< 400 lines preferred)

---

## Architecture

- [ ] Changes fit the existing architecture
- [ ] No inappropriate dependencies added
- [ ] Proper separation of concerns
- [ ] Interfaces/protocols used appropriately
- [ ] No circular dependencies introduced

---

## Security

- [ ] No hardcoded secrets
- [ ] Input validation present
- [ ] SQL injection prevented (parameterized queries)
- [ ] XSS prevention in place (if applicable)
- [ ] Authentication/authorization correct
- [ ] Sensitive data handled properly

---

## Performance

- [ ] No obvious performance issues
- [ ] Database queries are efficient
- [ ] No N+1 query problems
- [ ] Appropriate caching considered
- [ ] No memory leaks

---

## Testing

- [ ] New code has tests
- [ ] Tests are meaningful (not just coverage)
- [ ] Edge cases tested
- [ ] Tests are readable
- [ ] No flaky tests introduced

---

## Documentation

- [ ] Public APIs documented
- [ ] Complex logic explained
- [ ] README updated if needed
- [ ] CHANGELOG updated if needed
- [ ] ADR added for architectural decisions

---

## Final Check

- [ ] Would I be comfortable maintaining this code?
- [ ] Is this the simplest solution that works?

---

*Reviewer: _______________*

*PR: _______________*

*Date: _______________*
