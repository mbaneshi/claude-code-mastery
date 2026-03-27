# Plugins

Plugins are packaged distributions of skills, agents, hooks, MCP servers, and LSP servers that can be shared across projects and teams.

## Plugin Structure

```
my-plugin/
├── .claude-plugin/
│   └── plugin.json       # Manifest (required)
├── skills/               # Skills
│   └── hello/
│       └── SKILL.md
├── agents/               # Subagents
│   └── reviewer.md
├── hooks/                # Hooks
│   └── hooks.json
├── .mcp.json            # MCP servers
├── .lsp.json            # LSP servers
└── settings.json        # Default settings
```

## Plugin Manifest

`.claude-plugin/plugin.json`:

```json
{
  "name": "my-plugin",
  "description": "Description of what this plugin provides",
  "version": "1.0.0",
  "author": {"name": "Your Name"},
  "homepage": "https://github.com/user/my-plugin",
  "license": "MIT"
}
```

## Plugin vs Standalone

| Aspect | Standalone (`.claude/`) | Plugin |
|--------|------------------------|--------|
| Best for | Personal, project-specific | Sharing with team/community |
| Skill names | `/hello` | `/plugin-name:hello` |
| Sharing | Manual copy | Install via marketplace |
| Versioning | None | Semantic versioning |

## Testing Plugins

```bash
claude --plugin-dir ./my-plugin
claude --plugin-dir ./plugin-one --plugin-dir ./plugin-two
```

Use `/reload-plugins` when making changes during development.

## Distribution

1. Add `README.md` with usage instructions
2. Use semantic versioning in `plugin.json`
3. Submit to the official marketplace
