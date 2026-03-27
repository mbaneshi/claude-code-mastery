# Memory System

Claude Code has two complementary memory mechanisms for persistence across sessions.

## CLAUDE.md (Manual)

Instructions you write and maintain. Loaded every session.

Best for: coding standards, architecture decisions, build commands, workflows.

## Auto Memory (Automatic)

Claude automatically saves learnings: build commands, debugging insights, preferences.

### Storage

```
~/.claude/projects/<project>/memory/
├── MEMORY.md        # Index (loaded each session, max 200 lines)
├── debugging.md     # Topic files (loaded on-demand)
└── patterns.md
```

### Configuration

```json
{
  "autoMemoryEnabled": true,
  "autoMemoryDirectory": "~/custom-memory-dir"
}
```

Or disable:
```bash
CLAUDE_CODE_DISABLE_AUTO_MEMORY=1 claude
```

### Managing Memory

- Run `/memory` to view and edit memory files
- Ask Claude to "remember" or "forget" specific things
- Memory files are Markdown with YAML frontmatter

## Subagent Memory

Subagents can maintain their own persistent memory:

```yaml
---
name: code-reviewer
memory: project
---
```

Scopes:
- `user`: `~/.claude/agent-memory/<name>/`
- `project`: `.claude/agent-memory/<name>/`
- `local`: `.claude/agent-memory-local/<name>/`
