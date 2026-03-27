# Skills

Skills are reusable units of functionality that extend Claude Code's capabilities.
They provide instructions Claude follows and commands you can invoke with `/skill-name`.

## How Skills Work

1. Create a `SKILL.md` file with YAML frontmatter and instructions
2. Claude Code discovers skills from multiple locations
3. Skills can be invoked automatically (Claude chooses) or manually (`/skill-name`)

## Skill Locations

| Location | Scope | Shared? |
|----------|-------|---------|
| `~/.claude/skills/<name>/` | All your projects | No |
| `.claude/skills/<name>/` | Current project | Yes (git) |
| Plugin `skills/` directory | Where plugin is enabled | Yes |

Higher-priority locations override lower ones.

## Creating a Skill

### Basic Structure

```
.claude/skills/my-skill/
├── SKILL.md          # Required — frontmatter + instructions
├── reference.md      # Optional — supporting files
└── examples.md       # Optional — usage examples
```

### SKILL.md Format

```markdown
---
name: my-skill
description: What this skill does and when to use it
---

Instructions Claude follows when the skill is invoked.
```

### Frontmatter Options

| Field | Type | Description |
|-------|------|-------------|
| `name` | string | Becomes `/skill-name`. Lowercase, hyphens, max 64 chars |
| `description` | string | Claude uses this to decide when to auto-invoke |
| `disable-model-invocation` | boolean | Only you can invoke (not auto) |
| `user-invocable` | boolean | Set `false` for Claude-only skills |
| `allowed-tools` | string[] | Tools available without permission prompts |
| `model` | string | Override session model (`sonnet`, `opus`, `haiku`) |
| `effort` | string | Override effort level |
| `context` | string | `fork` runs in isolated subagent context |
| `agent` | string | Which subagent type when `context: fork` |
| `hooks` | object | Lifecycle hooks for this skill |
| `paths` | string[] | Glob patterns — skill loads only for matching files |
| `shell` | string | Shell for inline commands (`bash`, `powershell`) |

### String Substitutions

```markdown
---
name: migrate
---

Migrate $0 from $1 to $2.
Full args: $ARGUMENTS
Session: ${CLAUDE_SESSION_ID}
Skill dir: ${CLAUDE_SKILL_DIR}
```

### Dynamic Context (Shell Injection)

Run shell commands before Claude sees the skill:

```markdown
---
name: pr-summary
context: fork
agent: Explore
---

## PR Context
- Diff: !`gh pr diff`
- Comments: !`gh pr view --comments`

Summarize this PR.
```

### Running in Subagent Context

```markdown
---
name: deep-research
context: fork
agent: Explore
---

Research $ARGUMENTS thoroughly and return findings.
```

## Built-in Skills

| Skill | Purpose |
|-------|---------|
| `/batch <instruction>` | Parallel changes across codebase (5-30 agents) |
| `/claude-api` | Load Claude API/SDK reference for your language |
| `/debug` | Enable debug logging and troubleshoot |
| `/loop [interval] <prompt>` | Run prompt repeatedly on interval |
| `/simplify` | Review changed files for quality issues |

## Restricting Skill Access

In `settings.json`:

```json
{
  "permissions": {
    "deny": ["Skill(deploy *)"],
    "allow": ["Skill(commit)"]
  }
}
```

## Examples

See [examples/skills/](../../examples/skills/) for working skill definitions.
