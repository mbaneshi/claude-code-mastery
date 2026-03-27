# Permissions

Control which tools Claude Code can use and how.

## Permission Modes

| Mode | Description |
|------|-------------|
| `default` | Standard — prompts for dangerous operations |
| `acceptEdits` | Auto-accept file edits; other tools still prompt |
| `plan` | Read-only; no writes allowed |
| `dontAsk` | Auto-deny permission prompts |
| `bypassPermissions` | Skip all prompts (still protects .git, .claude) |
| `auto` | ML classifier determines safe/unsafe |

## Allow/Deny Rules

```json
{
  "permissions": {
    "allow": [
      "Bash(npm test)",
      "Bash(cargo *)",
      "Read(src/**)",
      "WebFetch(docs.rs)"
    ],
    "deny": [
      "Bash(rm -rf *)",
      "Bash(*drop*table*)",
      "Edit(*.lock)",
      "Edit(**/.env*)"
    ]
  }
}
```

## Tool-Specific Patterns

| Tool | Pattern | Example |
|------|---------|---------|
| Bash | `Bash(command-glob)` | `Bash(npm *)` |
| Read/Edit/Write | `Tool(/path/glob)` | `Edit(src/**)` |
| WebFetch | `WebFetch(domain)` | `WebFetch(*.github.com)` |
| MCP | `MCP(server__tool)` | `MCP(mcp__github__*)` |
| Agent | `Agent(name)` | `Agent(Explore)` |
| Skill | `Skill(name)` | `Skill(deploy *)` |

## Auto Mode

ML classifier with customization:

```json
{
  "permissions": {
    "mode": "auto",
    "auto": {
      "trustedInfra": ["localhost:3000"],
      "blockRules": ["Bash(* rm *)"],
      "allowRules": ["Bash(npm *)"]
    }
  }
}
```

## Precedence

Managed denies always win over user/project allows.
