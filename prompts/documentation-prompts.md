# Documentation Prompts

Documentation is the gift you give to future developers—including future you. AI changes the economics: documentation that would take hours to write can be generated in minutes, making it practical to document thoroughly instead of selectively.

**Key principle:** Specify the format and level of detail. "Add JSDoc comments" produces different results than "write a README." Point to existing documentation so AI matches your style.

**Best use cases:** Code-level documentation (function/class docs), onboarding documentation (READMEs), and architecture decisions (ADRs). For project context files, use the templates in the `templates/` directory.

Copy and paste these prompts into your AI assistant. Customize the bracketed sections `[like this]` with your specific details.

---

## Code Documentation

### Document Function/Class
```
Read [path/to/file], specifically [function/class name].
Add comprehensive documentation:
- Description of purpose
- Parameter descriptions with types
- Return value description
- Usage example
- Important notes or caveats

Follow [documentation format - JSDoc, docstrings, etc.].
```

### Generate README
```
Create or update README.md for [project/directory]:
1. What it is
2. How to install/set up
3. How to use (with examples)
4. How to test
5. How to contribute

Keep it concise but complete.
```

### API Documentation
```
Document the API in [path/to/api].
For each endpoint, document:
- HTTP method and path
- Request parameters/body
- Response format
- Error responses
- Example usage

Format as [OpenAPI/Markdown/etc.].
```

---

## Architecture Documentation

### Document Decision
```
Add a new ADR to context/architecture/ARCHITECTURE_DECISIONS.md:

Decision: [what we decided]
Context: [why we faced this decision]
Alternatives: [what else we considered]
Consequences: [positive and negative impacts]
```

### Update System Map
```
Review the codebase and update context/architecture/SYSTEM_MAP.md.
Ensure it accurately reflects:
1. Current component structure
2. Data flow
3. External integrations
4. Key patterns used
```

### Document Pattern
```
Add to context/guides/CODE_PATTERNS.md:

Pattern: [name]
When to use: [circumstances]
Implementation: [code example]
Example in codebase: [file references]
Anti-pattern: [what NOT to do]
```

---

## Context Documentation

### Capture Lesson
```
Add to context/guides/LESSONS_LEARNED.md:

Date: [today]
Topic: [brief title]
Context: [what we were doing]
What happened: [what went wrong or was discovered]
Lesson: [what to do differently next time]
```

### Log Technical Debt
```
Add to context/quality/TECHNICAL_DEBT.md:

[DEBT-XXX] [Title]
- Location: [file:line]
- Priority: [P0-P3]
- Impact: [description]
- Proposed Fix: [solution]
- Effort: [estimate]
```
