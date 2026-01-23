# Session Management Prompts

Session management is the foundation of effective agentic development. Every AI conversation starts with a blank slate—no memory of previous sessions, no knowledge of your progress, no context about decisions made. These prompts solve that problem by establishing rituals that preserve continuity.

**Why this matters:** Without session management, you waste the first 10-15 minutes of every session re-explaining context. With it, you pick up exactly where you left off.

**How to use:** Start every session with a start prompt. End every session with an end prompt. The discipline pays compound returns—each session builds on the last instead of starting from scratch.

Copy and paste these prompts into your AI assistant. Customize the bracketed sections `[like this]` with your specific details.

---

## Session Start

### Standard Start
```
Read CLAUDE.md and context/core/SESSION_STATE.md.
Summarize what was done previously and what's the current focus.
What should we work on today?
```

### Quick Context Load
```
Read CLAUDE.md, context/core/SESSION_STATE.md, and context/core/ACTIVE_CONTEXT.md.
Give me a 30-second summary of project state.
```

### Resume After Break
```
Read context/core/SESSION_STATE.md.
What was I working on and what's the next step?
```

### New Day Start
```
Read CLAUDE.md and context/core/SESSION_STATE.md.
It's a new day. Summarize:
1. What was accomplished yesterday
2. What's blocked
3. Top 3 priorities for today
```

---

## Session End

### Standard End
```
Update context/core/SESSION_STATE.md with:
- Summary of what we accomplished this session
- Current status of in-progress work
- Recommended next steps for the next session
- Any important handoff notes or context

Include the current timestamp.
```

### Quick End
```
Update context/core/SESSION_STATE.md:
- What we did: [brief summary]
- Next: [next priority]
- Notes: [any context]
```

### End with Build Check
```
First, run the build command: [your build command]
Then update context/core/SESSION_STATE.md with:
- What we accomplished
- Build status
- Test results
- Next steps
```

---

## Mid-Session

### Check Progress
```
Read context/core/SESSION_STATE.md and context/core/ACTIVE_CONTEXT.md.
What have we completed? What's remaining?
```

### Update Focus
```
Update context/core/ACTIVE_CONTEXT.md:
We're now focusing on [new focus].
Update the scope, requirements, and files being modified.
```
