# GitHub Pages

Free static site hosting from your repository.

## Setup Options

### Deploy from Branch
Serve from `main`, `gh-pages`, or any branch.

### Deploy from Actions
Custom build pipeline for any static site generator:

```yaml
name: Deploy Pages
on:
  push:
    branches: [main]

permissions:
  contents: read
  pages: write
  id-token: write

jobs:
  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Build docs
        run: mdbook build docs/
      - uses: actions/upload-pages-artifact@v3
        with:
          path: docs/book/
      - uses: actions/deploy-pages@v4
        id: deployment
```

## Static Site Generators

| Generator | Language | Best for |
|-----------|----------|----------|
| mdBook | Rust | Technical documentation |
| Docusaurus | JS | Full-featured doc sites |
| MkDocs | Python | Material theme, simple setup |
| Hugo | Go | Fast, flexible |
| Astro Starlight | JS | Modern doc sites |

## Custom Domain

1. Add `CNAME` file or configure in Settings > Pages
2. Set DNS records (CNAME for www, A for apex)
3. Enforce HTTPS
