# Hook Examples

Working hook scripts for Claude Code.

## Available Hooks

| Script | Event | Purpose |
|--------|-------|---------|
| `protect-files.sh` | PreToolUse | Block edits to protected files |
| `auto-format.sh` | PostToolUse | Auto-format after edits |

## Usage

Add to your `settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [{
      "matcher": "Edit|Write",
      "hooks": [{
        "type": "command",
        "command": "./examples/hooks/protect-files.sh"
      }]
    }]
  }
}
```

Make scripts executable: `chmod +x examples/hooks/*.sh`
