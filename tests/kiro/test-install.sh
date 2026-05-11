#!/bin/bash
set -e

# Mock the environment
MOCK_HOME="/tmp/mock-kiro-home-$$"
export HOME="$MOCK_HOME"

# Setup mock repo
MOCK_REPO="/tmp/mock-kiro-repo-$$"
mkdir -p "$MOCK_REPO/skills/test-skill"
mkdir -p "$MOCK_REPO/agents"
touch "$MOCK_REPO/skills/test-skill/SKILL.md"
touch "$MOCK_REPO/agents/test-agent.md"

INSTALL_SCRIPT="$(pwd)/scripts/install-kiro.sh"

# Run the installer (using option 1 for global install)
echo "1" | "$INSTALL_SCRIPT" --mock-repo "$MOCK_REPO"

# Verify global installation
if [ ! -L "$MOCK_HOME/.kiro/skills/test-skill" ]; then
    echo "FAIL: Global skill symlink not found"
    exit 1
fi

if [ ! -L "$MOCK_HOME/.kiro/agents/test-agent.md" ]; then
    echo "FAIL: Global agent symlink not found"
    exit 1
fi

# Run local installation (using option 2)
cd "$MOCK_REPO"
echo "2" | "$INSTALL_SCRIPT" --mock-repo "$MOCK_REPO"

if [ ! -L "$MOCK_REPO/.kiro/skills/test-skill" ]; then
    echo "FAIL: Local skill symlink not found"
    exit 1
fi

if [ ! -L "$MOCK_REPO/.kiro/agents/test-agent.md" ]; then
    echo "FAIL: Local agent symlink not found"
    exit 1
fi

echo "PASS"
rm -rf "$MOCK_HOME" "$MOCK_REPO"
