# Developer Experience

## Task Runners

| Tool | Config | Strengths |
|------|--------|-----------|
| **just** | `justfile` | Modern Make alternative, Rust-based, great syntax |
| Make | `Makefile` | Universal, available everywhere |
| task | `Taskfile.yml` | Go-based, YAML syntax |
| mise | `.mise.toml` | Tool version manager + task runner |

### justfile Example

```just
# List all recipes
default:
    @just --list

# Run all checks
check: lint test

# Lint documentation
lint:
    markdownlint docs/

# Validate JSON/YAML
validate:
    find . -name "*.json" -not -path "./.git/*" -exec python3 -m json.tool {} \;

# Run tests
test:
    echo "All validations passed"
```

## Environment Management

| Tool | Purpose |
|------|---------|
| **mise** | Polyglot version manager (replaces nvm, pyenv, etc.) |
| **direnv** | Auto-load .envrc per directory |
| **docker-compose** | Local service dependencies |

Always provide `.env.example`, never commit `.env`.

## Editor Configuration

`.editorconfig`:
```ini
root = true

[*]
end_of_line = lf
insert_final_newline = true
trim_trailing_whitespace = true
charset = utf-8

[*.md]
indent_style = space
indent_size = 2

[*.{yml,yaml,json}]
indent_style = space
indent_size = 2
```

## Dev Containers

Standardize environments with `.devcontainer/devcontainer.json`.
Eliminates "works on my machine" — onboarding in minutes.
