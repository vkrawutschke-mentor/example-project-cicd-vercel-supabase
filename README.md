# AI Prompt Library

A personal library for saving and copying AI prompts — built with Next.js 15, Supabase, and shadcn/ui.

This is a reference project for the **AI SE Bootcamp** deployment exercise. Participants study this repo to understand production deployment patterns, then apply them to their own project.

**Live demo**: [example-project-cicd-vercel-supabas.vercel.app](https://example-project-cicd-vercel-supabas.vercel.app/) &nbsp;|&nbsp; **Repo**: [github.com/vkrawutschke-mentor/example-project-cicd-vercel-supabase](https://github.com/vkrawutschke-mentor/example-project-cicd-vercel-supabase)

![App screenshot](public/screenshot.png)

![Vercel dashboard](public/screenshot-vercel.png)

---

## Stack

- **Framework**: Next.js 15 App Router + TypeScript
- **Styling**: Tailwind CSS v4 + shadcn/ui (dark theme)
- **Backend**: Supabase (PostgreSQL + Auth + RLS)
- **Auth**: `@supabase/ssr`
- **CI/CD**: GitHub Actions → Vercel

---

## Exercise Guide

### 1. Prerequisites

- Node.js 20+
- npm
- A [Supabase](https://supabase.com) account (free tier)
- A [Vercel](https://vercel.com) account (free tier)
- A GitHub account

### 2. Clone & Local Setup

```bash
git clone <your-fork-url>
cd example-project-cicd-vercel-supabase
npm install
cp .env.example .env.local
```

Open `.env.local` and fill in your Supabase credentials (see step 3).

### 3. Create Supabase Project & Run Migrations

1. Go to [supabase.com](https://supabase.com) → New Project
2. Copy your **Project URL** and **Publishable Key** from Project Settings → API
3. Paste them into `.env.local`:
   ```
   NEXT_PUBLIC_SUPABASE_URL=https://your-project.supabase.co
   NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your-publishable-key
   ```
4. In the Supabase dashboard → SQL Editor, run each migration file in order:
   - `supabase/migrations/001_prompts_table.sql`
   - `supabase/migrations/002_enable_pgvector.sql`

### 4. Run Locally

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000). You'll be redirected to `/login`.

- Create an account
- Add a few prompts
- Test copy and delete
- Search by title

### 5. Push to GitHub

```bash
git add -A
git status  # verify .env.local is NOT listed
git commit -m "feat: initial setup"
git push origin main
```

> **Important**: `.env.local` must never be committed. It's already in `.gitignore`.

### 6. Deploy to Vercel

1. Go to [vercel.com](https://vercel.com) → Add New Project
2. Import your GitHub repository
3. Under **Environment Variables**, add:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`
4. Click **Deploy**

### 7. Verify CI Passes

After pushing to `main`, go to your GitHub repo → **Actions** tab.

You should see a `CI` workflow run that:
- Installs dependencies
- Runs lint
- Builds the project (using placeholder env vars)

All steps should be green ✅.

### 8. Next Steps — Semantic Search with pgvector

The `002_enable_pgvector.sql` migration enables the `vector` extension. To add semantic search:

1. Generate embeddings for each prompt using an embedding model (e.g. OpenAI `text-embedding-3-small`)
2. Add an `embedding vector(1536)` column to the `prompts` table
3. Store embeddings on insert via a Supabase Edge Function or API route
4. Query with `<=>` cosine distance operator instead of `ILIKE`

This is a great extension exercise for the bootcamp!

---

## Project Structure

```
app/
  login/page.tsx          — Sign in / sign up
  dashboard/page.tsx      — Main library view
  auth/callback/route.ts  — Supabase PKCE callback
components/
  PromptGrid.tsx          — Search + grid with state
  PromptCard.tsx          — Individual prompt card
  AddPromptDialog.tsx     — Add prompt form
  SearchBar.tsx           — Search input
  ui/                     — shadcn generated components
utils/supabase/
  client.ts               — Browser client
  server.ts               — Server component client
  middleware.ts           — Session refresh + route protection
supabase/migrations/
  001_prompts_table.sql   — prompts table + RLS
  002_enable_pgvector.sql — pgvector extension
.github/workflows/
  ci.yml                  — Lint + build on push/PR
specs/                    — Product specs and epics
.claude/commands/         — Claude Code skills
```

---

## Agentic Engineering Patterns

This project demonstrates:

- **`CLAUDE.md`** — Agent briefing with stack rules and conventions
- **`specs/`** — Spec-driven development: brainstorm → epic → implementation
- **`.claude/commands/`** — Reusable skills: `/spec`, `/dev`, `/deploy-check`

To use a skill, run e.g. `/deploy-check` in Claude Code.
