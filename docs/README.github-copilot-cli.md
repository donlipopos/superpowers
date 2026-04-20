# Installing Superpowers for GitHub Copilot CLI

Superpowers integrates with GitHub Copilot CLI to provide skills-based agent workflow support.

## Prerequisites

- GitHub Copilot CLI installed (`copilot` command available)
- GitHub CLI authentication (`gh auth login`)

## Installation

### From Superpowers Marketplace (Recommended)

```bash
copilot plugin marketplace add obra/superpowers-marketplace
copilot plugin install superpowers@superpowers-marketplace
```

### From GitHub Repository (Development)

Clone the repository locally and register it as a development plugin:

```bash
git clone https://github.com/obra/superpowers.git ~/projects/superpowers

copilot plugin registry add ~/projects/superpowers

copilot plugin install superpowers@local
```

### Verify Installation

```bash
copilot plugin list
```

You should see `superpowers` listed with status `installed`.

## Configuration

Superpowers auto-configures session hooks when installed. No additional setup required.

### Session Startup Behavior

When you start a new Copilot CLI session, the startup hook automatically:
1. Loads foundational skills (`using-superpowers`, `test-driven-development`)
2. Registers skill-triggering agent for auto-activation on relevant prompts
3. Initializes commands (`/brainstorm`, `/write-plan`, `/execute-plan`)

## Usage

### Basic Workflow

1. **Ask for help with design:**
   ```
   /brainstorm my app needs a real-time notification system
   ```
   (Activates `brainstorming` skill — refinement through questions)

2. **Generate implementation plan:**
   ```
   /write-plan
   ```
   (Activates `writing-plans` skill — breaks work into bite-sized tasks)

3. **Execute tasks with reviews:**
   ```
   /execute-plan
   ```
   (Activates `subagent-driven-development` skill — multi-agent coordination)

### Skill Auto-Activation

Skills also activate automatically based on context:
- Writing tests → `test-driven-development` skill loads
- Debugging → `systematic-debugging` skill loads
- Code review needed → `requesting-code-review` skill loads

You don't need to request skills manually — the agent detects relevant scenarios.

## Updating

```bash
copilot plugin update superpowers
```

## Troubleshooting

### Plugin not found
Ensure the marketplace is registered:
```bash
copilot plugin marketplace list
```

If `superpowers-marketplace` is missing:
```bash
copilot plugin marketplace add obra/superpowers-marketplace
```

### Skills not loading
Verify the plugin is installed:
```bash
copilot plugin list | grep superpowers
```

Check hook registration:
```bash
copilot hook list
```

You should see session startup hooks registered for Superpowers.

### Manual skill loading
If auto-activation isn't working, explicitly request skills:
```
Tell me about the test-driven-development skill
Can you use the systematic-debugging skill to help me
```

## Uninstalling

```bash
copilot plugin remove superpowers
```

This removes the plugin and its associated hooks.

## Additional Resources

- **GitHub Copilot CLI Docs:** `copilot --help`
- **Superpowers Repository:** https://github.com/obra/superpowers
- **Skill Documentation:** See `skills/` directory in the repository
- **Contribution Guidelines:** See `CLAUDE.md` in the repository

## Integration with Superpowers Marketplace

The Superpowers Marketplace (`obra/superpowers-marketplace`) bundles:
- **Superpowers core** — The base skills library
- **Additional plugins** — Community extensions and integrations
- **Early access features** — Beta versions of new skills

Install from the marketplace for the latest features. Pin to specific versions in development environments if needed.
