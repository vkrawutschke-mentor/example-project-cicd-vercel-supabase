# Epic 3 — Deployment & CI/CD

## Overview
Make the project deployment-ready for bootcamp participants: env var documentation, SQL migrations, GitHub Actions CI, and a step-by-step README.

## Environment Variables

### `.env.example`
```
NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

### `.gitignore` must include
```
.env
.env.local
.env*.local
```

## SQL Migrations

### `supabase/migrations/001_prompts_table.sql`
Creates the `prompts` table with RLS policies.

### `supabase/migrations/002_enable_pgvector.sql`
Enables the `vector` extension for future semantic search.

## GitHub Actions CI

File: `.github/workflows/ci.yml`

```yaml
name: CI
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 20
          cache: npm
      - run: npm ci
      - run: npm run lint
      - run: npm run build
    env:
      NEXT_PUBLIC_SUPABASE_URL: https://placeholder.supabase.co
      NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY: placeholder
```

## README Sections
1. **Prerequisites** — Node 20+, npm, Supabase account, Vercel account
2. **Clone & local setup** — clone, `npm install`, copy `.env.example` → `.env.local`
3. **Supabase setup** — create project, run migrations, paste keys
4. **Run locally** — `npm run dev`, test auth + prompts
5. **Push to GitHub** — verify `.env.local` not committed
6. **Deploy to Vercel** — connect repo, add env vars, deploy
7. **Verify CI** — check Actions tab passes
8. **Next steps** — pgvector semantic search extension

## Acceptance Criteria
- [ ] `.env.example` contains all `NEXT_PUBLIC_*` vars used in codebase
- [ ] `.env.local` is in `.gitignore`
- [ ] CI passes on push (lint + build with dummy env vars)
- [ ] SQL migrations are runnable in Supabase SQL editor
- [ ] README has enough detail for a bootcamp participant to self-serve
