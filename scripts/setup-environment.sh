#!/bin/bash
# setup-environment.sh
# Complete environment setup for agentic development
# Usage: ./setup-environment.sh

set -e

echo "========================================"
echo "  Agentic Development Environment Setup"
echo "========================================"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

success() { echo -e "${GREEN}✓${NC} $1"; }
warning() { echo -e "${YELLOW}!${NC} $1"; }
error() { echo -e "${RED}✗${NC} $1"; exit 1; }

echo ""
echo "Checking prerequisites..."

# Check Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version | cut -d'v' -f2 | cut -d'.' -f1)
    if [ "$NODE_VERSION" -ge 18 ]; then
        success "Node.js $(node --version) installed"
    else
        error "Node.js 18+ required, found $(node --version)"
    fi
else
    error "Node.js not found. Install from https://nodejs.org"
fi

# Check Git
if command -v git &> /dev/null; then
    success "Git $(git --version | cut -d' ' -f3) installed"
else
    error "Git not found. Install Git first."
fi

# Check API key
if [ -n "$ANTHROPIC_API_KEY" ]; then
    success "ANTHROPIC_API_KEY is set"
else
    warning "ANTHROPIC_API_KEY not set"
fi

# Install Claude Code CLI
echo ""
echo "Installing Claude Code CLI..."
if command -v claude &> /dev/null; then
    success "Claude Code already installed"
else
    npm install -g @anthropic-ai/claude-code
    success "Claude Code CLI installed"
fi

# Install pre-commit
echo ""
echo "Installing pre-commit..."
if command -v pre-commit &> /dev/null; then
    success "pre-commit already installed"
else
    if command -v pip3 &> /dev/null; then
        pip3 install pre-commit
        success "pre-commit installed"
    elif command -v brew &> /dev/null; then
        brew install pre-commit
        success "pre-commit installed via Homebrew"
    else
        warning "Could not install pre-commit"
    fi
fi

# Configure Claude Code
echo ""
echo "Configuring Claude Code..."
CLAUDE_DIR="$HOME/.claude"
mkdir -p "$CLAUDE_DIR"

# No "allow" list: Claude Code already reads inside the project without asking.
# "deny" keeps its file tools away from common secret files.
# "default" is Manual mode. With no mode set, newer versions can start in "auto".
PERMISSIONS='  "permissions": {
    "defaultMode": "default",
    "deny": [
      "Read(//**/.env)",
      "Read(//**/.env.*)",
      "Read(~/.ssh/**)",
      "Read(~/.aws/**)",
      "Read(~/.azure/**)",
      "Read(~/.config/gcloud/**)",
      "Read(~/.config/gh/**)",
      "Read(~/.kube/**)",
      "Read(~/.docker/config.json)",
      "Read(~/.netrc)",
      "Read(~/.git-credentials)",
      "Read(~/.npmrc)",
      "Read(~/.pypirc)"
    ]
  }'

if [ ! -f "$CLAUDE_DIR/settings.json" ]; then
    printf '{\n%s\n}\n' "$PERMISSIONS" > "$CLAUDE_DIR/settings.json"
    success "Claude Code settings created: $CLAUDE_DIR/settings.json"
    cat "$CLAUDE_DIR/settings.json"
else
    success "Claude Code settings already exist"
    # Earlier versions of this script wrote broader permissions. Report, never edit.
    if node -e 'const p = JSON.parse(require("fs").readFileSync(process.argv[1], "utf8")).permissions || {};
        process.exit((p.allow || []).includes("Bash") || p.defaultMode === "acceptEdits" ? 0 : 1)' \
        "$CLAUDE_DIR/settings.json" 2>/dev/null; then
        warning "$CLAUDE_DIR/settings.json allows all shell commands (\"Bash\") or auto-accepts edits (\"acceptEdits\")."
        echo "Unless you chose this, replace its \"permissions\" block with the one below (keep any rules of your own):"
        printf '%s\n' "$PERMISSIONS"
    fi
    echo "Check that its \"permissions\" block sets \"defaultMode\": \"default\". Without a mode, newer versions can start in \"auto\", which runs many actions without asking."
fi

# Earlier versions also added an alias that switches off all permission checks
OLD_ALIAS='alias ci="claude --dangerously-skip-permissions"'
for rc in "$HOME/.zshrc" "$HOME/.bashrc"; do
    if [ -f "$rc" ] && grep -q "^$OLD_ALIAS" "$rc"; then
        warning "$rc has an alias that switches off all permission checks. Remove this line:"
        echo "$OLD_ALIAS"
    fi
done

# Add shell aliases
echo ""
echo "Setting up shell aliases..."
SHELL_RC=""
if [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

if [ -n "$SHELL_RC" ]; then
    if ! grep -q "# Agentic Development Aliases" "$SHELL_RC"; then
        cat >> "$SHELL_RC" << 'EOF'

# Agentic Development Aliases
alias c="claude"
alias cc="claude 'Read CLAUDE.md and context/core/SESSION_STATE.md. Summarize current state.'"
EOF
        success "Shell aliases added to $SHELL_RC"
        warning "Run 'source $SHELL_RC' to activate aliases"
    else
        success "Shell aliases already configured"
    fi
fi

echo ""
echo "========================================"
echo "  Verification"
echo "========================================"

echo ""
command -v claude &> /dev/null && success "claude: installed" || warning "claude: not found"
command -v pre-commit &> /dev/null && success "pre-commit: installed" || warning "pre-commit: not found"
command -v node &> /dev/null && success "node: $(node --version)" || warning "node: not found"
command -v git &> /dev/null && success "git: installed" || warning "git: not found"

echo ""
echo "========================================"
success "Environment setup complete!"
echo "========================================"
