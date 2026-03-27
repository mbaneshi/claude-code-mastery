# MCP Server Configuration Examples

Working `.mcp.json` configurations for common integrations.

## GitHub

```json
{
  "mcpServers": {
    "github": {
      "type": "http",
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "Bearer $GITHUB_TOKEN"
      },
      "allowedEnvVars": ["GITHUB_TOKEN"]
    }
  }
}
```

## PostgreSQL

```json
{
  "mcpServers": {
    "postgres": {
      "type": "stdio",
      "command": "npx",
      "args": ["@modelcontextprotocol/server-postgres"],
      "env": {
        "DATABASE_URL": "postgresql://user:pass@localhost:5432/mydb"
      }
    }
  }
}
```

## Filesystem (Sandboxed)

```json
{
  "mcpServers": {
    "filesystem": {
      "type": "stdio",
      "command": "npx",
      "args": [
        "@modelcontextprotocol/server-filesystem",
        "/path/to/allowed/directory"
      ]
    }
  }
}
```

## Playwright (Browser Automation)

```json
{
  "mcpServers": {
    "playwright": {
      "type": "stdio",
      "command": "npx",
      "args": ["@anthropic-ai/mcp-server-playwright"]
    }
  }
}
```

## Multiple Servers

Combine in `.mcp.json`:

```json
{
  "mcpServers": {
    "github": { "type": "http", "url": "..." },
    "postgres": { "type": "stdio", "command": "..." },
    "slack": { "type": "http", "url": "..." }
  }
}
```

Put credentials in `.mcp.local.json` (gitignored) for private values.
