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

if [ ! -f "$CLAUDE_DIR/settings.json" ]; then
    cat > "$CLAUDE_DIR/settings.json" << 'EOF'
{
  "permissions": {
    "allow": ["Bash", "Read", "Write", "Edit", "Glob", "Grep", "Task"],
    "defaultMode": "acceptEdits"
  }
}
EOF
    success "Claude Code settings created"
else
    success "Claude Code settings already exist"
fi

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
alias ci="claude --dangerously-skip-permissions"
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
