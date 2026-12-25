#!/bin/bash
# setup-quality-gates.sh
# Install pre-commit hooks
# Usage: ./setup-quality-gates.sh [language]

set -e

LANGUAGE="${1:-auto}"

echo "========================================"
echo "  Quality Gates Setup"
echo "========================================"

# Detect language
if [ "$LANGUAGE" = "auto" ]; then
    if [ -f "package.json" ]; then
        LANGUAGE="javascript"
    elif [ -f "requirements.txt" ] || [ -f "pyproject.toml" ]; then
        LANGUAGE="python"
    elif [ -f "Package.swift" ]; then
        LANGUAGE="swift"
    elif [ -f "go.mod" ]; then
        LANGUAGE="go"
    else
        LANGUAGE="general"
    fi
    echo "Detected: $LANGUAGE"
fi

# Check pre-commit
if ! command -v pre-commit &> /dev/null; then
    echo "Installing pre-commit..."
    pip3 install pre-commit
fi

# Create config
if [ ! -f ".pre-commit-config.yaml" ]; then
cat > .pre-commit-config.yaml << 'EOF'
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.5.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-json
      - id: check-added-large-files
      - id: check-merge-conflict
      - id: detect-private-key
EOF

# Language-specific hooks
case $LANGUAGE in
    javascript|typescript)
        cat >> .pre-commit-config.yaml << 'EOF'
  - repo: https://github.com/pre-commit/mirrors-prettier
    rev: v3.1.0
    hooks:
      - id: prettier
EOF
        echo "✓ Added JavaScript/TypeScript hooks"
        ;;
    python)
        cat >> .pre-commit-config.yaml << 'EOF'
  - repo: https://github.com/astral-sh/ruff-pre-commit
    rev: v0.1.6
    hooks:
      - id: ruff
        args: [--fix]
      - id: ruff-format
EOF
        echo "✓ Added Python hooks"
        ;;
esac
else
    echo "! .pre-commit-config.yaml exists, keeping it"
fi

# Install
pre-commit install
echo "✓ Hooks installed"

# Not run here: some hooks edit files
echo ""
echo "To check your existing files, run:"
echo "  pre-commit run --all-files"
echo "Some hooks edit files (whitespace, formatting, lint fixes), so commit your work first."

echo ""
echo "========================================"
echo "✓ Quality gates installed!"
echo "========================================"
