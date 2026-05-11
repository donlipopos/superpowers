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