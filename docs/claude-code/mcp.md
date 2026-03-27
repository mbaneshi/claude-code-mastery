# MCP Servers

The Model Context Protocol (MCP) connects Claude Code to external tools, services, and data sources.

## Configuration

Add MCP servers in `.mcp.json` (project) or `~/.claude/.mcp.json` (user):

### Remote HTTP Server

```json
{
  "mcpServers": {
    "weather": {
      "type": "http",
      "url": "https://api.weather.example.com/mcp"
    }
  }
}
```

### Local stdio Server

```json
{
  "mcpServers": {
    "postgres": {
      "type": "stdio",
      "command": "npx",
      "args": ["@modelcontextprotocol/server-postgres"],
      "env": {
        "DATABASE_URL": "postgresql://user:pass@localhost/db"
      }
    }
  }
}
```

## Scopes

| Scope | Location | Use when |
|-------|----------|----------|
| User | `~/.claude/.mcp.json` | Personal integrations |
| Project | `.mcp.json` | Team-wide tools |
| Local | `.mcp.local.json` | Private credentials |

## Popular MCP Servers

- **GitHub** — Search repos, PRs, issues
- **Slack** — Send/read messages
- **PostgreSQL/MySQL** — Query databases
- **Playwright** — Browser automation
- **Filesystem** — Sandboxed file access
- **Sentry** — Error monitoring
- **Notion** — Knowledge base
- **Google Calendar/Gmail** — Productivity

## Authentication

### Environment variables

```json
{
  "mcpServers": {
    "api": {
      "type": "http",
      "url": "https://api.example.com/mcp",
      "headers": {
        "Authorization": "Bearer $API_TOKEN"
      },
      "allowedEnvVars": ["API_TOKEN"]
    }
  }
}
```

### OAuth

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.github.com/mcp",
      "oauth": {"port": 8080}
    }
  }
}
```

## Tool Search

For projects with many MCP servers, reduce context by enabling tool search:

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "...",
      "toolSearch": {"enabled": true}
    }
  }
}
```

## MCP Prompts

Execute MCP server prompts as commands:

```
/mcp-server-name:prompt-name
```

## Examples

See [examples/mcp/](../../examples/mcp/) for working configurations.
