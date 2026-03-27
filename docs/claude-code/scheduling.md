# Scheduling & Automation

## /loop — Session-Scoped Recurring

```
/loop 5m check if deployment finished
/loop 20m /review-pr 1234
```

Defaults to 10 minutes. Runs while session is open.

## One-Time Reminders

```
remind me at 3pm to push the release
in 45 minutes, check if tests passed
```

## Cron Tasks

| Tool | Purpose |
|------|---------|
| `CronCreate` | Schedule with 5-field cron expression |
| `CronList` | List all tasks |
| `CronDelete` | Cancel by ID |

Cron syntax: `minute hour day-of-month month day-of-week`

## Scheduling Options Compared

| Option | Runs on | Persistent | Min interval |
|--------|---------|-----------|--------------|
| `/loop` | Your machine | No (session) | 1 minute |
| Desktop tasks | Your machine | Yes | 1 minute |
| Cloud tasks | Anthropic cloud | Yes | 1 hour |
| GitHub Actions | GitHub runners | Yes | 1 minute |

## Disable

```bash
CLAUDE_CODE_DISABLE_CRON=1 claude
```
