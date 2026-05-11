#!/bin/bash
set -e

REPO_PATH="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"

if [ "$1" == "--mock-repo" ]; then
    REPO_PATH="$2"
fi

echo "Superpowers for Kiro Installer"
echo "1) Global Install (~/.kiro/)"
echo "2) Local Install (Current directory: .kiro/)"
read -p "Select option [1/2]: " choice

if [ "$choice" == "1" ]; then
    TARGET_DIR="$HOME/.kiro"
elif [ "$choice" == "2" ]; then
    TARGET_DIR=".kiro"
else
    echo "Invalid choice. Exiting."
    exit 1
fi

SKILLS_TARGET="$TARGET_DIR/skills"
AGENTS_TARGET="$TARGET_DIR/agents"

mkdir -p "$SKILLS_TARGET"
mkdir -p "$AGENTS_TARGET"

echo "Installing skills..."
for skill_dir in "$REPO_PATH/skills"/*; do
    if [ -d "$skill_dir" ]; then
        skill_name=$(basename "$skill_dir")
        ln -sfn "$skill_dir" "$SKILLS_TARGET/$skill_name"
        echo "  Linked $skill_name"
    fi
done

echo "Installing agents..."
for agent_file in "$REPO_PATH/agents"/*.md; do
    if [ -f "$agent_file" ]; then
        agent_name=$(basename "$agent_file")
        ln -sfn "$agent_file" "$AGENTS_TARGET/$agent_name"
        echo "  Linked $agent_name"
    fi
done

echo "Superpowers installed to $TARGET_DIR successfully!"
