# Kiro Integration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Create an installer script and documentation to integrate Superpowers into Kiro IDE/CLI using symlinks to `~/.kiro/skills/` and `~/.kiro/agents/`.

**Architecture:** A bash script that prompts the user for global/local install, creates necessary target directories, and symlinks every skill and agent from the Superpowers repository to the Kiro configuration directories. A test script validates these symlinks are correctly created in an isolated mock environment.

**Tech Stack:** Bash, Markdown.

---

### Task 1: Installer Script & Tests

**Files:**
- Create: `tests/kiro/test-install.sh`
- Create: `scripts/install-kiro.sh`

- [ ] **Step 1: Write the failing test**

```bash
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

# Run the installer (using option 1 for global install)
echo "1" | ./scripts/install-kiro.sh --mock-repo "$MOCK_REPO"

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
echo "2" | ./scripts/install-kiro.sh --mock-repo "$MOCK_REPO"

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
```

- [ ] **Step 2: Run test to verify it fails**

Run: `bash tests/kiro/test-install.sh`
Expected: FAIL (No such file or directory for install-kiro.sh)

- [ ] **Step 3: Write minimal implementation**

```bash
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
```

- [ ] **Step 4: Make script executable and verify tests pass**

Run: `chmod +x scripts/install-kiro.sh`
Run: `bash tests/kiro/test-install.sh`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add scripts/install-kiro.sh tests/kiro/test-install.sh
git commit -m "feat: add kiro installer script and tests"
```

### Task 2: Documentation Updates

**Files:**
- Create: `docs/README.kiro.md`
- Modify: `README.md`

- [ ] **Step 1: Create Kiro documentation**

```markdown
# Superpowers for Kiro

Guide for using Superpowers with the Kiro IDE and CLI. Kiro natively supports the Agent Skills standard and custom subagents, making integration seamless via symlinks.

## Installation

Run the installer script to symlink the Superpowers repository to Kiro's configuration directories.

1. Clone the repo:
   ```bash
   git clone https://github.com/obra/superpowers.git ~/.kiro-superpowers
   ```

2. Run the installer:
   ```bash
   ~/.kiro-superpowers/scripts/install-kiro.sh
   ```

3. Follow the interactive prompts to choose between a **Global** or **Local** installation.
   - **Global Install:** Creates symlinks in `~/.kiro/skills/` and `~/.kiro/agents/`. Superpowers will be active across all projects.
   - **Local Install:** Creates symlinks in `.kiro/skills/` and `.kiro/agents/` in the current directory.

## Usage

Kiro automatically detects the installed skills and agents.
- **Skills:** Type `/` in the Kiro chat input to see available skills, or ask Kiro a task that matches a skill's description.
- **Agents:** Invoke agents directly if supported by the UI, or refer to them in your AGENTS.md rules.
```

- [ ] **Step 2: Update main README.md**

Modify `README.md` to add Kiro to the Supported Environments section.

```markdown
- **Kiro (CLI & IDE)** - See [Kiro setup instructions](docs/README.kiro.md)
```

(Note to agent: Insert this near the other supported environments like Windsurf, Codex, etc. using `replace` tool)

- [ ] **Step 3: Commit**

```bash
git add docs/README.kiro.md README.md
git commit -m "docs: add kiro integration documentation"
```
