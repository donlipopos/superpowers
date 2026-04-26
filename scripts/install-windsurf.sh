#!/bin/bash
set -e

# Support mock repo path for testing
REPO_PATH="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"

if [ "$1" == "--mock-repo" ]; then
    REPO_PATH="$2"
fi

INSTRUCTION_BLOCK="
<!-- SUPERPOWERS INSTRUCTIONS START -->
You have access to the Superpowers framework.
Read the core instructions and workflow from the absolute path:
$REPO_PATH/skills/using-superpowers/SKILL.md

When asked to use a skill or when a task matches a skill's description, use your standard file-reading capabilities to read the skill Markdown file from:
$REPO_PATH/skills/
<!-- SUPERPOWERS INSTRUCTIONS END -->
"

echo "Superpowers for Windsurf Installer"
echo "1) Global Install (~/.codeium/windsurf/memories/global_rules.md)"
echo "2) Local Install (Current directory: .windsurf/rules/superpowers.md)"
read -p "Select option [1/2]: " choice

if [ "$choice" == "1" ]; then
    GLOBAL_FILE="$HOME/.codeium/windsurf/memories/global_rules.md"
    mkdir -p "$(dirname "$GLOBAL_FILE")"
    touch "$GLOBAL_FILE"
    
    if grep -q "SUPERPOWERS INSTRUCTIONS START" "$GLOBAL_FILE"; then
        echo "Instructions already exist in $GLOBAL_FILE"
    else
        echo "$INSTRUCTION_BLOCK" >> "$GLOBAL_FILE"
        echo "Successfully appended to $GLOBAL_FILE"
    fi

elif [ "$choice" == "2" ]; then
    LOCAL_DIR=".windsurf/rules"
    LOCAL_FILE="$LOCAL_DIR/superpowers.md"
    mkdir -p "$LOCAL_DIR"
    
    if [ -f "$LOCAL_FILE" ] && grep -q "SUPERPOWERS INSTRUCTIONS START" "$LOCAL_FILE"; then
        echo "Instructions already exist in $LOCAL_FILE"
    else
        echo "$INSTRUCTION_BLOCK" > "$LOCAL_FILE"
        echo "Successfully created $LOCAL_FILE"
    fi
else
    echo "Invalid choice. Exiting."
    exit 1
fi
