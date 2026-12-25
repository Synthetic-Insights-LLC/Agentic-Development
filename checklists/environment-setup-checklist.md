# Environment Setup Checklist

Your development environment is the foundation everything else builds on. Skip steps here, and you'll encounter mysterious errors later. This checklist ensures you have all the pieces in place before starting agentic development.

**Severity:** Critical—complete this before starting any projects.

**When to use:** Once per development machine. Re-run after OS upgrades or major tool updates.

**Customization:** Add tools specific to your stack (Docker, specific language runtimes, etc.).

Print and check off as you complete each step.

---

## Prerequisites

- [ ] **Node.js 18+** installed
  - Verify: `node --version`

- [ ] **Git 2.30+** installed
  - Verify: `git --version`

- [ ] **Python 3.10+** installed (for pre-commit)
  - Verify: `python3 --version`

---

## Claude Code CLI

- [ ] **Installed Claude Code**
  - Command: `npm install -g @anthropic-ai/claude-code`
  - Verify: `claude --version`

- [ ] **API Key configured**
  - Add to shell config: `export ANTHROPIC_API_KEY="your-key"`
  - Reload shell: `source ~/.zshrc` (or ~/.bashrc)
  - Verify: `echo $ANTHROPIC_API_KEY`

- [ ] **Test connection**
  - Command: `claude "Say hello"`
  - Should receive response

---

## Cursor IDE (Optional)

- [ ] **Downloaded and installed** from cursor.sh

- [ ] **API configured** in settings

- [ ] **Test AI features**
  - Press Cmd+K, type prompt
  - Should get response

---

## Pre-commit

- [ ] **Installed pre-commit**
  - Command: `pip3 install pre-commit`
  - Verify: `pre-commit --version`

---

## Shell Aliases (Optional)

- [ ] **Added aliases to shell config**
  ```bash
  alias c="claude"
  alias cc="claude 'Read CLAUDE.md and SESSION_STATE.md'"
  ```
  The `--dangerously-skip-permissions` flag switches off all permission checks and belongs only in a throwaway container.

- [ ] **Reloaded shell config**
  - Command: `source ~/.zshrc` (or ~/.bashrc)

---

## Final Verification

- [ ] `claude --version` works
- [ ] `claude "hello"` gets response
- [ ] `pre-commit --version` works
- [ ] Cursor responds to Cmd+K

**All checks pass? Environment ready!**

---

*Date completed: _______________*
