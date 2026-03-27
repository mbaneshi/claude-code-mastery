# Claude Code Mastery

[![CI](https://github.com/mbaneshi/claude-code-mastery/actions/workflows/ci.yml/badge.svg)](https://github.com/mbaneshi/claude-code-mastery/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Discussions](https://img.shields.io/github/discussions/mbaneshi/claude-code-mastery)](https://github.com/mbaneshi/claude-code-mastery/discussions)

> Master implementation approach combining Claude Code capabilities, GitHub platform features, and industry best practices into a comprehensive reference and working template repository.

## What This Is

This repository serves as both a **reference guide** and a **living template** for:

1. **Claude Code Capabilities** — Skills, hooks, MCP servers, plugins, subagents, rules, memory, Agent SDK
2. **GitHub Platform Features** — Actions, Discussions, Projects, Pages, Security, Releases, CODEOWNERS
3. **Industry Best Practices** — Git flow, conventional commits, documentation standards, testing strategies, CI/CD, observability, security

## Repository Structure

```
.
├── .claude/                    # Claude Code configuration
│   ├── settings.json           # Project-level Claude settings
│   ├── skills/                 # Custom Claude Code skills
│   ├── agents/                 # Custom subagents
│   └── rules/                  # Context-aware rules
├── .github/                    # GitHub configuration
│   ├── workflows/              # CI/CD pipelines
│   ├── ISSUE_TEMPLATE/         # Issue forms
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── CODEOWNERS
│   ├── dependabot.yml
│   └── release.yml
├── docs/                       # Documentation
│   ├── claude-code/            # Claude Code capabilities guide
│   ├── github-features/        # GitHub platform features guide
│   ├── best-practices/         # Industry standards guide
│   ├── adr/                    # Architecture Decision Records
│   └── index.md                # Documentation home (GitHub Pages)
├── examples/                   # Working examples
│   ├── hooks/                  # Hook scripts
│   ├── mcp/                    # MCP server configs
│   └── workflows/              # Reusable workflow examples
├── CLAUDE.md                   # Claude Code instructions
├── CONTRIBUTING.md             # Contribution guidelines
├── CODE_OF_CONDUCT.md          # Community standards
├── SECURITY.md                 # Security policy
├── CHANGELOG.md                # Version history
├── LICENSE                     # MIT License
└── justfile                    # Task runner
```

## Quick Start

```bash
# Clone the repository
git clone https://github.com/mbaneshi/claude-code-mastery.git
cd claude-code-mastery

# Explore the docs
open docs/

# Use as a template for your own projects
gh repo create my-project --template mbaneshi/claude-code-mastery
```

## Documentation

| Guide | Description |
|-------|-------------|
| [Claude Code Capabilities](docs/claude-code/) | Complete reference for skills, hooks, MCP, plugins, agents, memory |
| [GitHub Features](docs/github-features/) | Platform features for professional repositories |
| [Best Practices](docs/best-practices/) | Industry standards for git flow, CI/CD, testing, security |
| [Architecture Decisions](docs/adr/) | ADRs documenting key choices in this repo |
| [Examples](examples/) | Working configurations you can copy |

## Key Features Demonstrated

### Claude Code
- Custom skills for code review, documentation, and testing
- Hooks for auto-formatting, file protection, and notifications
- MCP server integration patterns
- Subagent configurations for specialized tasks
- Rules organized by domain with path-based loading
- Plugin structure for sharing configurations

### GitHub Platform
- CI/CD with matrix builds, caching, and environments
- Issue forms with structured data collection
- Automated release notes with changelog categories
- CODEOWNERS for automatic review assignment
- Dependabot for dependency management
- GitHub Pages for documentation hosting
- Branch protection via rulesets

### Industry Standards
- Conventional commits with commitlint
- Semantic versioning with automated releases
- Architecture Decision Records (ADRs)
- Comprehensive security scanning (SAST, dependencies, secrets)
- Testing strategies (unit, integration, e2e, property-based)
- Developer experience (justfile, dev containers, editor config)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines. All contributions welcome — from fixing typos to adding new capability guides.

## License

[MIT](LICENSE)

---

Built with [Claude Code](https://claude.ai/code)
