# Superpowers — Copilot Instructions

## Project Overview

Superpowers is a software development methodology plugin system for AI coding agents (Claude Code, OpenCode, Cursor, GitHub Copilot CLI, Gemini CLI, and others). It provides composable **skills** — documented reference guides that teach agents effective patterns and workflows — plus supporting agents, commands, and hooks.

**Core concept:** Skills are behavior-shaping documentation (not tutorials). They teach agents proven techniques for TDD, systematic debugging, subagent coordination, code review, and planning. When an agent sees a relevant scenario, it autonomously activates the appropriate skill.

## Build, Test & Verification

**No traditional build step.** This is a documentation + configuration repository.

### Integration Testing (Skills)

```bash
# Test a specific skill in Claude Code environment
cd tests/claude-code
./test-subagent-driven-development-integration.sh
```

**Requirements:**
- Claude Code CLI (`claude` command) installed
- Local dev marketplace configured: `"superpowers@superpowers-dev": true` in `~/.claude/settings.json`
- Run from the superpowers plugin directory (not temp directories)

**Note:** Integration tests execute real agent sessions with actual skills. Can take 10–30 minutes depending on complexity.

For comprehensive testing details, see `docs/testing.md`.

### Linting & Validation

There is no automated linting or type checking. Quality assurance is manual code review (emphasizing completeness of PRs, evidence of human review, and behavioral impact on agents).

## Architecture & Key Concepts

### Skills Library Structure

**Location:** `skills/` directory

Each skill contains:
- `SKILL.md` — The behavior-shaping documentation (primary artifact)
- `pressure-scenarios/` (optional) — Test cases for verifying skill effectiveness
- `README.md` (optional) — Context for contributors

**Examples:**
- `skills/test-driven-development/` — RED-GREEN-REFACTOR cycle (foundational)
- `skills/writing-skills/` — TDD applied to documentation authoring
- `skills/subagent-driven-development/` — Multi-agent coordination workflow
- `skills/brainstorming/` — Design refinement through Socratic questioning

**Philosophy:** Skills are reference guides for proven techniques. Not procedural tutorials. They assume the reader understands the general problem domain and need specific, tactical guidance.

### Harness Support

Superpowers runs across multiple coding agents. Support includes:

- **Claude Code** — Primary harness. Full feature support.
- **OpenCode** — Via plugin at `.opencode/plugins/superpowers.js`
- **Cursor** — Via plugin marketplace
- **GitHub Copilot CLI** — Via plugin marketplace
- **Gemini CLI** — Via extensions
- **Codex** — Legacy support maintained

Each harness has agent-specific configuration in `agents/` (e.g., `agents/code-reviewer.md`), hooks in `hooks/`, and documentation in `docs/` (e.g., `docs/README.opencode.md`).

### Commands & Hooks

**Commands** (`commands/`): Expose key workflows as slash commands:
- `/brainstorm` — Start design refinement
- `/write-plan` — Generate implementation plan
- `/execute-plan` — Batch task execution

**Hooks** (`hooks/hooks.json`, `hooks/hooks-cursor.json`): Auto-trigger behaviors on session start or specific prompts (e.g., `SessionStart` hook auto-loads foundational skills).

## Key Development Conventions

### Terminology & Voice

This repository has specific, tested terminology. Use consistently:

- **"your human partner"** — Not "the user," "you," or "the developer." Emphasizes the collaborative relationship.
- **"skill"** — Not "workflow," "pattern," or "guide" (unless specifically discussing something outside the skills system).
- **"harness"** — The IDE/CLI tool running the agent (Claude Code, OpenCode, Cursor, etc.).
- **"pressure scenario"** — Test case for skills (agent facing a situation where it might rationalize bad behavior).

### Writing Skills: TDD for Documentation

Skills follow Test-Driven Development methodology:

1. **RED** — Write a pressure scenario. Run a subagent without the skill. Document what it does wrong.
2. **GREEN** — Write the skill document addressing those violations.
3. **Refactor** — Run the scenario again. Find new rationalizations. Update the skill. Repeat.

**Required background:** Before writing or modifying skills, read `skills/test-driven-development/SKILL.md` and `skills/writing-skills/SKILL.md`. These are foundational.

Key principle from `skills/writing-skills/SKILL.md`:
> "If you didn't watch an agent fail without the skill, you don't know if the skill teaches the right thing."

### Skill Content — Tuning is Evidence-Based

Skills are behavior-shaping code, not prose. Careful tuning exists for specific reasons:

- **Red Flags tables** — List rationalizations agents actually use. Data-driven from test runs.
- **"human partner" language** — Tested to be more effective than alternatives.
- **Ordering and emphasis** — Pressure-tested across multiple sessions.

PRs that restructure or reword skill content without eval evidence showing improvement will be rejected. See `CLAUDE.md` ("Compliance changes to skills" section) for requirements.

### Contributing Constraints

Before opening a PR, understand these non-negotiable rules from `CLAUDE.md`:

1. **Zero dependencies.** Third-party deps only for new harness support (e.g., a new IDE).
2. **One problem per PR.** No bulk fixes or spray-and-pray contributions.
3. **Human review required.** Agent must show human partner the complete diff before submitting.
4. **Real problems only.** "This could theoretically cause issues" is not a problem statement.
5. **Skills need evals.** Any skill change requires before/after evidence that it improves agent behavior.
6. **Fill the PR template completely.** Every section. No placeholders. `PULL_REQUEST_TEMPLATE.md` is mandatory.

**PR rejection rate:** ~94%. Almost all rejections are agents that didn't read these guidelines. Your job is to protect your human partner's reputation.

### Multi-Harness Testing

Changes must work across all supported harnesses. In PR description, include an environment table showing which harnesses were tested:

```
| Harness | Status | Notes |
|---------|--------|-------|
| Claude Code | ✅ | Tested with integration suite |
| OpenCode | ✅ | Manual verification |
| Cursor | ⚠️ | Plugin marketplace delays |
```

## Integration with Other Configs

This repo already has configs for multiple AI assistant ecosystems:

- **CLAUDE.md** — Claude/OpenCode contributor guidelines (read first if contributing)
- **.opencode/INSTALL.md** — OpenCode-specific setup
- **.claude-plugin/** — Claude Code plugin metadata
- **.cursor-plugin/** — Cursor plugin config
- **.codex/** — Codex agent config

When adding harness support or cross-tool features, update all relevant configs.

## Common Tasks

### Add a New Skill

1. Create `skills/your-skill-name/`
2. Write `pressure-scenarios/` first (RED phase)
3. Run scenarios, document failures
4. Write `SKILL.md` addressing those failures (GREEN)
5. Re-run scenarios, close loopholes (REFACTOR)
6. Test across harnesses
7. Add to `.opencode/plugins/superpowers.js` if applicable
8. Read `skills/writing-skills/SKILL.md` for complete guidance

### Test Skill Behavior

```bash
cd tests/claude-code
./test-subagent-driven-development-integration.sh  # Example for subagent skill
```

Adapt to your skill. See `docs/testing.md` for detailed patterns.

### Add Harness Support

1. Create harness-specific directory under `agents/`, `hooks/`, etc.
2. Update `agents/` config files for new agent types
3. Add hook configuration to `hooks/hooks.json` (and harness-specific version if needed)
4. Document in `docs/README.{harness-name}.md`
5. Update README.md installation instructions
6. Test across all existing supported features in that harness

## Session Startup Behavior

When an agent starts a session in a harness that uses Superpowers:

1. `hooks/session-start` (or `hooks/run-hook.cmd` on Windows) executes
2. Foundational skills are loaded (usually `using-superpowers`, `test-driven-development`)
3. Subsequent agent actions trigger skill activation (via `skill-triggering` agent logic)

This happens automatically — agents don't need manual skill requests. But agents can also explicitly request skills if desired.

## File Organization

```
superpowers/
├── .github/
│   ├── copilot-instructions.md          ← You are here
│   ├── PULL_REQUEST_TEMPLATE.md         ← Required for all PRs
│   └── FUNDING.yml
├── agents/                               ← Harness-specific agent definitions
├── commands/                             ← Slash command definitions
├── docs/                                 ← Harness-specific setup guides
├── hooks/                                ← Session startup & trigger hooks
├── skills/                               ← The skill library (core content)
├── tests/                                ← Integration test suites
├── CLAUDE.md                             ← Contributor guidelines (read first!)
├── README.md                             ← Public overview & install instructions
└── package.json                          ← Node.js metadata (minimal)
```

## MCP Servers for Copilot CLI

These MCPs enhance Copilot CLI's effectiveness when working on Superpowers:

### GitHub MCP (Recommended)
**Use for:** Browsing issues, PRs, searching existing contributions
```bash
copilot mcp install github github-mcp-server
```
**Key workflows:**
- Before submitting a PR, search for duplicates (required by `CLAUDE.md`)
- Review `PULL_REQUEST_TEMPLATE.md` requirements
- Analyze why prior PRs were closed (if applicable)
- Reference existing issues when reporting problems

### Filesystem MCP
**Use for:** Navigating skill library, understanding project structure
- Explore `skills/` to find similar patterns
- Reference harness-specific configs (`agents/`, `hooks/`)
- Locate test files and documentation

### Code Search MCP
**Use for:** Finding patterns across the skill library
- Search for terminology consistency ("your human partner", "harness", etc.)
- Understand cross-harness implementations
- Find related skills when writing new content

## References

- **For contributors:** `CLAUDE.md` (mandatory read before opening a PR)
- **For skill development:** `skills/test-driven-development/SKILL.md` and `skills/writing-skills/SKILL.md`
- **For testing:** `docs/testing.md`
- **For harness-specific setup:** `docs/README.{harness-name}.md` (e.g., `docs/README.opencode.md`)
- **For OpenCode integration:** `.opencode/INSTALL.md`
- **Official Anthropic skill guidance:** `skills/writing-skills/anthropic-best-practices.md`
