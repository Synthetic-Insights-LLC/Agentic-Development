# Coding Prompts

Code generation and analysis are where AI assistance delivers the most visible productivity gains. These prompts help you understand existing code, generate new features, and build APIs and database operations—all while respecting your project's established patterns.

**Key principle:** Always reference your project's conventions. A prompt that says "follow patterns from CLAUDE.md" or "match the style in [example file]" produces code that looks native to your codebase, not generic template code.

**How to customize:** Replace bracketed sections with your specific details. Add constraints that matter ("don't modify the public API"). Include verification steps ("run the build after changes").

Copy and paste these prompts into your AI assistant. Customize the bracketed sections `[like this]` with your specific details.

---

## Code Understanding

### Explain File
```
Read [path/to/file].
Explain what this file does:
1. Its purpose in the system
2. Key functions/classes and what they do
3. How it connects to other parts of the codebase
4. Any notable patterns or techniques used
```

### Trace Data Flow
```
Starting from [entry point], trace how [data/request] flows through the system.
Show me the path and transformations.
```

### Find Dependencies
```
Analyze [path/to/file].
What does this file depend on? What depends on it?
```

---

## Code Generation

### New Feature
```
I need to implement [feature description].

Before writing code:
1. Read CLAUDE.md for conventions
2. Find similar patterns in the codebase
3. Propose an implementation approach

Then implement following project patterns.
After each file change, verify the build passes.
```

### Add to Component
```
Read [path/to/component].
Add [new functionality] to this component.
Follow the existing patterns in this file.
Run the build after changes.
```

### Create Boilerplate
```
Create a new [type] named [name] in [location].
Follow patterns from [example file].
Include proper imports, types, error handling, and tests.
```

---

## API Development

### New Endpoint
```
Create a new [HTTP method] endpoint at [path] that [description].

Requirements:
- Input validation
- Error handling
- Response format matching existing endpoints

Follow patterns from [existing endpoint].
```

### Generate Client
```
Read [API endpoint file].
Generate a client with:
- Type-safe requests/responses
- Error handling
- Retry logic
- Usage examples
```

---

## Database

### Create Migration
```
Create a database migration to [description].
Include up and down migrations, indexes, foreign keys.
Follow patterns in [migrations folder].
```

### Generate Model
```
Create a model for [entity] with fields:
- [field 1]: [type]
- [field 2]: [type]

Include relationships, validation, computed properties.
```
