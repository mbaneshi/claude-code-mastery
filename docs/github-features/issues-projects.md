# Issues & Projects

## Issue Forms

YAML-based structured forms (`.github/ISSUE_TEMPLATE/*.yml`):

```yaml
name: Bug Report
description: Report a bug
body:
  - type: dropdown
    id: severity
    attributes:
      label: Severity
      options: [Critical, High, Medium, Low]
    validations:
      required: true
  - type: textarea
    id: description
    attributes:
      label: Description
```

### Template Chooser

`.github/ISSUE_TEMPLATE/config.yml`:
```yaml
blank_issues_enabled: false
contact_links:
  - name: Questions
    url: https://github.com/org/repo/discussions
    about: Ask in Discussions instead
```

## Labels Strategy

| Label | Color | Purpose |
|-------|-------|---------|
| `bug` | red | Something broken |
| `enhancement` | blue | New feature |
| `documentation` | green | Docs changes |
| `P0-critical` | dark red | Immediate fix |
| `P1-high` | red | Next sprint |
| `P2-medium` | orange | Planned |
| `P3-low` | yellow | Backlog |

## GitHub Projects v2

### Views
- **Table**: Spreadsheet-like, sortable
- **Board**: Kanban columns
- **Roadmap**: Timeline with date fields

### Custom Fields
- Text, number, date, single-select, iteration

### Automations
- Auto-add on issue/PR open
- Auto-set status on close/merge
- Auto-archive completed items

## Sub-Issues

Dedicated child issue tracking within parent issues. Convert checklist items to sub-issues for work breakdown.
