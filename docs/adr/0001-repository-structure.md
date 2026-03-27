# ADR-0001: Repository Structure

## Status
Accepted

## Context
We need a repository that serves as both a reference guide and working template for Claude Code capabilities, GitHub features, and industry best practices. The structure must be navigable, comprehensive, and usable as a template for new projects.

## Decision
Organize the repository into three main documentation sections (`docs/claude-code/`, `docs/github-features/`, `docs/best-practices/`), with working examples in `examples/`, Claude Code configuration in `.claude/`, and GitHub configuration in `.github/`. Use a flat file structure within each section for discoverability.

## Consequences
- Clear separation of concerns between the three knowledge domains
- Easy to navigate and find specific topics
- Working configurations can be directly copied to other projects
- Adding new content requires knowing which section it belongs in
- The `.claude/` and `.github/` directories serve as living examples of the patterns documented
