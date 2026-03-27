# Claude Code Capabilities

Complete reference for all Claude Code features and extensibility mechanisms.

## Table of Contents

| Guide | Description |
|-------|-------------|
| [Skills](skills.md) | Reusable prompts, custom commands, and the skill system |
| [Hooks](hooks.md) | Deterministic lifecycle automation |
| [MCP Servers](mcp.md) | Model Context Protocol integrations |
| [Plugins](plugins.md) | Packaged distributions of skills, agents, hooks |
| [Subagents](agents.md) | Specialized AI assistants with isolated contexts |
| [Rules & Instructions](rules.md) | CLAUDE.md, .claude/rules/, and instruction management |
| [Memory](memory.md) | Persistent cross-session learning |
| [Settings](settings.md) | Configuration scopes and options |
| [Permissions](permissions.md) | Tool access control and security |
| [Agent SDK](agent-sdk.md) | Building custom agents with Python/TypeScript |
| [Scheduling](scheduling.md) | Cron tasks, loops, and remote triggers |
| [IDE Integrations](ide.md) | VS Code, JetBrains, and platform support |

## Quick Overview

Claude Code is an agentic coding assistant that operates in your terminal, IDE, or browser.
Its extensibility system has several layers:

```
┌─────────────────────────────────────────────┐
│                 Plugins                       │
│  (packaged bundles of skills+agents+hooks)   │
├─────────────────────────────────────────────┤
│  Skills          │  Agents        │  Hooks   │
│  (reusable       │  (specialized  │  (shell  │
│   prompts)       │   AI workers)  │   cmds)  │
├─────────────────────────────────────────────┤
│  Rules/CLAUDE.md │  MCP Servers   │ Settings │
│  (instructions)  │  (ext. tools)  │ (config) │
├─────────────────────────────────────────────┤
│  Permissions  │  Memory  │  Scheduling       │
└─────────────────────────────────────────────┘
```

## Configuration Locations

| Scope | Location | Shared? |
|-------|----------|---------|
| User | `~/.claude/` | No |
| Project | `.claude/` | Yes (git) |
| Local | `.claude/settings.local.json` | No |
| Managed | System-level | Yes (IT) |
