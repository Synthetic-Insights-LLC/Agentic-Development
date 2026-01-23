# Debugging Prompts

Debugging is detective work—and AI makes an excellent partner. It doesn't get frustrated after the fifth failed hypothesis, it can hold more context in mind than any human, and it has seen thousands of similar bugs across different codebases.

**Key principle:** Provide context. The more information you give (error messages, reproduction steps, expected vs. actual behavior), the faster AI can narrow down the root cause. Vague bug reports produce vague investigations.

**When to use these:** When something's broken and you need to find out why. For performance issues, security audits, or code quality reviews, see the specialized prompts in Chapter 18.

Copy and paste these prompts into your AI assistant. Customize the bracketed sections `[like this]` with your specific details.

---

## Bug Investigation

### Investigate Bug
```
I'm seeing this bug: [description]

Steps to reproduce:
1. [step 1]
2. [step 2]
3. [step 3]

Expected: [expected behavior]
Actual: [actual behavior]

Investigate the root cause and propose a fix.
```

### Trace Error
```
I'm getting this error:
[error message / stack trace]

Trace through the code to find:
1. Where the error originates
2. What conditions cause it
3. How to fix it
```

### Debug Performance
```
[Component/page/function] is slow.

Investigate:
1. Where time is being spent
2. N+1 queries or excessive API calls
3. Unnecessary re-renders
4. Memory leaks

Propose optimizations with expected impact.
```

---

## Fix Implementation

### Fix and Test
```
Fix the bug: [description]
Location: [file path if known]

After fixing:
1. Run existing tests
2. Add a test that would have caught this bug
3. Verify the fix doesn't break anything else
```

### Minimal Fix
```
Fix this issue with the smallest possible change:
[description]

Avoid refactoring—just fix the immediate problem.
Explain what you're changing and why.
```

---

## Build Issues

### Fix Build
```
The build is failing with:
[build error output]

Diagnose and fix the issue.
After fixing, run the full build to verify.
```

### Fix Failing Tests
```
These tests are failing:
[test output]

For each failure:
1. Determine if test or code is wrong
2. Fix appropriately
3. Verify all tests pass
```

---

## Recovery

### Recover from Bad Merge
```
I merged [branch] and it broke things.
Help me:
1. Assess the damage
2. Decide: revert or fix forward
3. Execute the recovery
4. Verify everything works
```
