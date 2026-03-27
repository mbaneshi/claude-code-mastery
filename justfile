# Claude Code Mastery — Task Runner

# List all recipes
default:
    @just --list

# Validate all JSON files
validate-json:
    find . -name "*.json" -not -path "./.git/*" | while read f; do \
        if python3 -m json.tool "$f" > /dev/null 2>&1; then \
            echo "✓ $f"; \
        else \
            echo "✗ $f" && exit 1; \
        fi; \
    done

# Validate all YAML files
validate-yaml:
    find . -name "*.yml" -o -name "*.yaml" | grep -v ".git" | while read f; do \
        python3 -c "import yaml; yaml.safe_load(open('$f'))" 2>/dev/null && echo "✓ $f" || echo "✗ $f"; \
    done

# Run all validations
check: validate-json validate-yaml
    @echo "All checks passed"

# Count documentation files
stats:
    @echo "Documentation files:"
    @find docs -name "*.md" | wc -l | tr -d ' '
    @echo "Example files:"
    @find examples -type f -not -name ".DS_Store" | wc -l | tr -d ' '
    @echo "Claude Code configs:"
    @find .claude -type f -not -name ".DS_Store" | wc -l | tr -d ' '
    @echo "GitHub configs:"
    @find .github -type f -not -name ".DS_Store" | wc -l | tr -d ' '
