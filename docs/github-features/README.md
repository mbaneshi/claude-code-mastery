# GitHub Platform Features

Complete guide to GitHub features for professional repository management.

## Table of Contents

| Guide | Description |
|-------|-------------|
| [Actions & CI/CD](actions.md) | Workflows, matrix builds, environments, deployments |
| [Issues & Projects](issues-projects.md) | Issue forms, Projects v2, milestones, labels |
| [Security](security.md) | Dependabot, code scanning, secret scanning, advisories |
| [Releases](releases.md) | Automated changelogs, assets, semantic versioning |
| [Pages](pages.md) | Static site hosting for documentation |
| [Repository Config](repo-config.md) | Branch rules, CODEOWNERS, settings, community health |
| [Discussions](discussions.md) | Community Q&A, announcements, polls |

## Quick Setup Checklist

| Priority | Item | Location |
|----------|------|----------|
| Must | Branch rulesets | Settings > Rules |
| Must | CI workflow | `.github/workflows/ci.yml` |
| Must | Issue forms | `.github/ISSUE_TEMPLATE/*.yml` |
| Must | PR template | `.github/PULL_REQUEST_TEMPLATE.md` |
| Must | CODEOWNERS | `.github/CODEOWNERS` |
| Must | Dependabot | `.github/dependabot.yml` |
| Should | Security scanning | Settings > Code security |
| Should | Release automation | `.github/release.yml` |
| Should | Dev container | `.devcontainer/devcontainer.json` |
| Nice | Discussions | Settings > Features |
| Nice | GitHub Pages | Settings > Pages |
| Nice | GitHub Projects | Projects tab |
