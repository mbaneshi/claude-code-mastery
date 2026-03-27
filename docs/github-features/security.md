# GitHub Security Features

## Dependabot

### Alerts
Automatic notifications for vulnerable dependencies.

### Version Updates

`.github/dependabot.yml`:
```yaml
version: 2
updates:
  - package-ecosystem: "cargo"
    directory: "/"
    schedule:
      interval: "weekly"
    labels: ["dependencies"]
    commit-message:
      prefix: "chore:"

  - package-ecosystem: "github-actions"
    directory: "/"
    schedule:
      interval: "weekly"
```

## Code Scanning (CodeQL)

Semantic analysis for security vulnerabilities. Enable via Settings > Code security or custom workflow.

## Secret Scanning

Detects committed secrets (API keys, tokens). **Push protection** blocks pushes containing secrets before they reach the repo.

## Security Advisory

Privately report and fix vulnerabilities. Request CVE IDs.

## Security Policy

`SECURITY.md` — instructions for reporting vulnerabilities. Surfaces in the Security tab.

## Private Vulnerability Reporting

Enable in Settings > Security for external reporters.

## Recommended Setup

1. Enable all Dependabot features
2. Configure `.github/dependabot.yml` for all ecosystems
3. Enable CodeQL default setup
4. Enable secret scanning + push protection
5. Create `SECURITY.md`
6. Enable private vulnerability reporting
