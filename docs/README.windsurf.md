# Superpowers for Windsurf

Guide for using Superpowers with Windsurf IDE's Cascade agent.

## Installation

Windsurf uses rules files instead of a plugin marketplace to instruct its AI agent. We provide a setup script that injects the Superpowers instructions into your environment.

### Prerequisites

- Git
- Windsurf IDE

### Steps

1. Clone the repo:
   ```bash
   git clone https://github.com/obra/superpowers.git ~/.windsurf-superpowers
   ```

2. Run the installer:
   ```bash
   ~/.windsurf-superpowers/scripts/install-windsurf.sh
   ```

3. Follow the interactive prompts to choose between a **Global** or **Local** installation.

- **Global Install:** Appends the rules to `~/.codeium/windsurf/memories/global_rules.md`. Superpowers will be active in all your Windsurf projects.
- **Local Install:** Creates `.windsurf/rules/superpowers.md` in your current project. Superpowers will only be active in that specific project.

## Usage

Once installed, Cascade will automatically load the Superpowers skills and instructions whenever you start a new session. Simply prompt Cascade to begin a task, and it will check for applicable skills (like `brainstorming` or `writing-plans`).
