# Testing Prompts

Tests are the safety net that enables confident change. AI excels at test generation because it can systematically enumerate edge cases, doesn't get bored with repetitive setup code, and can analyze code paths that humans might overlook.

**Key principle:** Specify your testing framework and patterns. "Use Jest with React Testing Library" produces different tests than "use Mocha with Chai." Point to existing tests so AI can match your style.

**Goal:** Meaningful tests that catch real bugs—not just coverage numbers. These prompts structure test generation around scenarios that actually matter for your code.

Copy and paste these prompts into your AI assistant. Customize the bracketed sections `[like this]` with your specific details.

---

## Test Generation

### Unit Tests
```
Read [path/to/file].
Generate comprehensive unit tests covering:
1. Happy path scenarios
2. Edge cases
3. Error conditions
4. Boundary values

Follow testing patterns in [test directory].
Use [testing framework].
```

### Tests for Function
```
Read [path/to/file], specifically the [function name] function.
Write tests for this function covering:
- Normal inputs
- Edge cases: [list specific edges]
- Error cases: [list expected errors]

Place tests in [test file location].
```

### Integration Tests
```
Create integration tests for [feature/component].
Tests should:
- Use real connections (or test doubles)
- Cover the full user flow
- Clean up test data after
- Be independent and run in any order
```

---

## Test Maintenance

### Fix Failing Test
```
The test [test name] in [test file] is failing with:
[error message]

Investigate whether:
1. The test is wrong (update test)
2. The code has a bug (fix code)
3. Requirements changed (update both)

Fix appropriately and verify all tests pass.
```

### Improve Coverage
```
Analyze test coverage for [path/to/file].
Identify untested:
- Functions
- Branches
- Edge cases

Generate additional tests to improve coverage.
```

### Refactor Tests
```
The tests in [test file] are hard to maintain.
Refactor to:
- Reduce duplication
- Improve readability
- Add better test names
- Use proper setup/teardown

Keep all tests passing.
```

---

## Test Strategy

### Test Plan
```
I'm implementing [feature].
Create a test plan covering:
1. What to unit test
2. What needs integration tests
3. What needs manual testing
4. Edge cases to consider
```
