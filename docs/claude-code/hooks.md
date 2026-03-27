# Hooks

Hooks are user-defined commands that execute at specific points in Claude Code's lifecycle.
They provide **deterministic control** — actions that always happen, not relying on Claude's choices.

## Hook Events

| Event | When it fires | Can block? |
|-------|---------------|-----------|
| `SessionStart` | Session begins or resumes | Yes |
| `UserPromptSubmit` | Before Claude processes your prompt | Yes |
| `PreToolUse` | Before a tool executes | Yes |
| `PermissionRequest` | Permission dialog appears | Yes |
| `PostToolUse` | After tool succeeds | No |
| `PostToolUseFailure` | After tool fails | No |
| `Notification` | Notification sends | No |
| `SubagentStart` | Subagent spawned | No |
| `SubagentStop` | Subagent finishes | No |
| `Stop` | Claude finishes responding | Yes |
| `SessionEnd` | Session terminates | Yes |
| `FileChanged` | Watched file changed on disk | Yes |
| `CwdChanged` | Working directory changed | Yes |
| `PreCompact` | Before context compaction | No |
| `PostCompact` | After compaction complete | No |
| `WorktreeCreate` | Git worktree being created | Yes |
| `TaskCompleted` | Task marked complete | Yes |

## Hook Types

### 1. Command (most common)

```json
{
  "type": "command",
  "command": "jq -r '.tool_input.command'"
}
```

### 2. HTTP — POST to external service

```json
{
  "type": "http",
  "url": "http://localhost:8080/hooks/tool-use",
  "headers": {"Authorization": "Bearer $MY_TOKEN"},
  "allowedEnvVars": ["MY_TOKEN"]
}
```

### 3. Prompt — single LLM call for yes/no

```json
{
  "type": "prompt",
  "prompt": "Check if all tasks are complete."
}
```

### 4. Agent — multi-turn verification with tools

```json
{
  "type": "agent",
  "prompt": "Verify that all tests pass.",
  "timeout": 120
}
```

## Configuration

Add hooks in `settings.json` (any scope):

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "jq -r '.tool_input.file_path' | xargs prettier --write"
          }
        ]
      }
    ]
  }
}
```

### Matchers

Filter when hooks fire using regex:

| Event | Matches on | Examples |
|-------|-----------|----------|
| `PreToolUse`, `PostToolUse` | Tool name | `Bash`, `Edit\|Write`, `mcp__.*` |
| `SessionStart` | Session source | `startup`, `resume`, `compact` |
| `SubagentStart/Stop` | Agent type | `Explore`, `Plan` |
| `FileChanged` | Filename | `.envrc`, `.env` |

## Input & Output

**Input** (JSON via stdin):
```json
{
  "session_id": "abc123",
  "hook_event_name": "PreToolUse",
  "tool_name": "Bash",
  "tool_input": {"command": "npm test"}
}
```

**Output**:
- Exit 0 → action proceeds (stdout added to context for some events)
- Exit 2 → action blocked (stderr sent as feedback)
- Other → action proceeds, stderr logged

## Common Examples

See [examples/hooks/](../../examples/hooks/) for working hook scripts.

### Auto-format after edits

```json
{
  "PostToolUse": [{
    "matcher": "Edit|Write",
    "hooks": [{
      "type": "command",
      "command": "jq -r '.tool_input.file_path' | xargs prettier --write"
    }]
  }]
}
```

### Block edits to protected files

```json
{
  "PreToolUse": [{
    "matcher": "Edit|Write",
    "hooks": [{
      "type": "command",
      "command": "./examples/hooks/protect-files.sh"
    }]
  }]
}
```

### Desktop notification on idle

```json
{
  "Notification": [{
    "hooks": [{
      "type": "command",
      "command": "osascript -e 'display notification \"Claude needs attention\"'"
    }]
  }]
}
```

### Re-inject context after compaction

```json
{
  "SessionStart": [{
    "matcher": "compact",
    "hooks": [{
      "type": "command",
      "command": "echo 'Reminder: use pnpm, not npm.'"
    }]
  }]
}
```
