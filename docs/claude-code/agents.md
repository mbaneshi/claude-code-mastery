# Subagents

Specialized AI assistants that run in isolated contexts with their own system prompt, tools, model, and permissions.

## Built-in Subagents

| Agent | Model | Tools | Purpose |
|-------|-------|-------|---------|
| **Explore** | Haiku | Read-only | Search/analyze codebases |
| **Plan** | Inherits | Read-only | Research during plan mode |
| **General-purpose** | Inherits | All | Complex multi-step tasks |

## Creating Subagents

Create `.claude/agents/name.md`:

```markdown
---
name: code-reviewer
description: Expert code reviewer for quality and security
tools: Read, Grep, Glob, Bash
model: sonnet
memory: project
---

You are a senior code reviewer. When invoked:
1. Run git diff to see changes
2. Review modified files
3. Check for: clarity, naming, duplication, errors, security, testing
Organize feedback by priority: Critical, Warnings, Suggestions.
```

## Frontmatter Options

| Field | Type | Description |
|-------|------|-------------|
| `name` | string | Unique identifier |
| `description` | string | When Claude delegates to this agent |
| `tools` | string[] | Allowed tools (allowlist) |
| `disallowedTools` | string[] | Denied tools (denylist) |
| `model` | string | `sonnet`, `opus`, `haiku` |
| `permissionMode` | string | `plan`, `acceptEdits` |
| `memory` | string | `user`, `project`, `local` |
| `skills` | string[] | Skills injected at startup |
| `maxTurns` | number | Max agentic turns |
| `isolation` | string | `worktree` for isolated git worktree |
| `background` | boolean | Always run in background |
| `hooks` | object | Lifecycle hooks |

## Invoking Subagents

- **Natural language**: Claude decides based on description
- **@-mention**: `@code-reviewer analyze the auth module`
- **CLI flag**: `claude --agent code-reviewer`

## Agent Memory

Enable cross-session learning:

```yaml
---
name: code-reviewer
memory: project
---

Consult your agent memory before starting work.
Update memory with patterns and conventions you discover.
```

Memory scopes:
- `user`: `~/.claude/agent-memory/<name>/`
- `project`: `.claude/agent-memory/<name>/`
- `local`: `.claude/agent-memory-local/<name>/`
