# Documentation Standards

## README Best Practices

1. Project name + badges (CI, version, license)
2. One-line description
3. Key features (bullets)
4. Quick start (< 5 commands)
5. Usage examples
6. Architecture overview
7. Contributing link
8. License

## Architecture Decision Records (ADRs)

Location: `docs/adr/`

Template (Michael Nygard):
```markdown
# ADR-NNNN: Title

## Status
Proposed | Accepted | Deprecated | Superseded by ADR-XXXX

## Context
What is the issue that we're seeing that is motivating this decision?

## Decision
What is the change that we're proposing and/or doing?

## Consequences
What becomes easier or more difficult to do because of this change?
```

Tools: `adr-tools` CLI, Log4brains

## RFCs

For larger changes requiring team input before implementation.

Sections: Summary, Motivation, Detailed Design, Alternatives, Unresolved Questions.

## CHANGELOG

[Keep a Changelog](https://keepachangelog.com/) format:

```markdown
## [Unreleased]

### Added
### Changed
### Fixed
### Removed
```

## Documentation as Code

- Docs alongside code, versioned together
- Auto-generate API docs from source
- Review doc changes in PRs
- Static site generators: mdBook, Docusaurus, MkDocs, Starlight
