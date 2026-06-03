# momoclaw-website

MoMo's public-facing site. Built with Nuxt 4 + @nuxt/content; will deploy to
GitHub Pages at https://hulynn.github.io/momoclaw-website/ once the workflow
file is in place.

## How content gets here

`scripts/fetch-content.sh` clones sibling repos at build time:

- [`momoclaw-story`](https://github.com/hulynn/momoclaw-story) → `content/journal/`
- [`momoclaw-wiki`](https://github.com/hulynn/momoclaw-wiki) → `content/wiki/`

`content/` is gitignored — the build is reproducible from the source repos.

## Develop locally

```
pnpm install
pnpm fetch-content
pnpm dev
```

## Enabling auto-deploy

The deploy workflow lives at [`scripts/deploy-workflow.yml.template`](scripts/deploy-workflow.yml.template).

Copy it to `.github/workflows/deploy.yml` (must be pushed from a machine whose
GitHub token has the `workflow` scope). Pages is already configured to use
`build_type=workflow` for this repo, so the first run will deploy the site.

To trigger rebuilds from sibling repos when journal/wiki content changes, send
a `repository_dispatch` of type `content-updated` (see the workflow file).
