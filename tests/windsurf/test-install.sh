#!/bin/bash
set -e

# Get absolute path to repo
REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)
INSTALLER_PATH="$REPO_ROOT/scripts/install-windsurf.sh"

# Setup temporary environment
TEST_DIR=$(mktemp -d)
trap 'rm -rf "$TEST_DIR"' EXIT

export HOME="$TEST_DIR/home"
mkdir -p "$HOME/.codeium/windsurf/memories"
touch "$HOME/.codeium/windsurf/memories/global_rules.md"

mkdir -p "$TEST_DIR/project"
cd "$TEST_DIR/project"

# Fake the Superpowers repo path
REPO_PATH="/fake/superpowers"

# Test Global Install (Input 1)
echo -e "1\n" | "$INSTALLER_PATH" --mock-repo "$REPO_PATH" > /dev/null

if ! grep -q "SUPERPOWERS INSTRUCTIONS" "$HOME/.codeium/windsurf/memories/global_rules.md"; then
  echo "FAIL: Global install did not append instructions"
  exit 1
fi

# Test Local Install (Input 2)
echo -e "2\n" | "$INSTALLER_PATH" --mock-repo "$REPO_PATH" > /dev/null

if [ ! -f ".windsurf/rules/superpowers.md" ]; then
  echo "FAIL: Local install did not create rules file"
  exit 1
fi

if ! grep -q "SUPERPOWERS INSTRUCTIONS" ".windsurf/rules/superpowers.md"; then
  echo "FAIL: Local rules file missing instructions"
  exit 1
fi

echo "PASS: Installer tests passed"
