# Settings & Configuration

## Configuration Hierarchy

Managed > User > Project > Local (higher overrides lower)

| Scope | Location | Shared? |
|-------|----------|---------|
| Managed | System-level | Yes (IT) |
| User | `~/.claude/settings.json` | No |
| Project | `.claude/settings.json` | Yes (git) |
| Local | `.claude/settings.local.json` | No |

## Key Settings

```json
{
  "model": "claude-opus-4-6",
  "effort": "high",
  "alwaysThinkingEnabled": true,
  "autoMemoryEnabled": true,
  "permissions": {
    "mode": "default",
    "allow": ["Bash(npm *)"],
    "deny": ["Bash(rm *)"]
  },
  "env": {
    "DEBUG": "1"
  },
  "hooks": {}
}
```

## Permission Modes

| Mode | Behavior |
|------|----------|
| `default` | Standard with interactive prompts |
| `acceptEdits` | Auto-accept file edits |
| `plan` | Read-only exploration |
| `dontAsk` | Auto-deny prompts |
| `bypassPermissions` | Skip all checks |
| `auto` | ML classifier determines safe/unsafe |

## Permission Rules

```json
{
  "permissions": {
    "allow": [
      "Bash(find *)",
      "Read(/path/pattern)",
      "WebFetch"
    ],
    "deny": [
      "Bash(rm *)",
      "Edit(*.lock)",
      "MCP(mcp__dangerous__*)"
    ]
  }
}
```

## Verify Active Settings

```bash
claude --config
```
