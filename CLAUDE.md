# AI Prompt Library — Agent Briefing

## Stack
- **Framework**: Next.js 15 App Router, TypeScript
- **Styling**: Tailwind CSS v4, shadcn/ui (slate base, dark theme)
- **Backend**: Supabase (auth + database + RLS)
- **Auth**: `@supabase/ssr` (NOT deprecated `auth-helpers`)

## Rules
- **Always add `suppressHydrationWarning` to `<body>` in `app/layout.tsx`** — browser extensions (e.g. ColorZilla) inject attributes like `cz-shortcut-listen="true"` that cause React hydration mismatches
- **Always use shadcn components from `@/components/ui/`** — never build custom UI primitives
- **Never modify `.env` or `.env.local`** files
- **Never create `tailwind.config.ts`** — Tailwind v4 is configured via CSS (`globals.css`), no config file needed
- Read the relevant spec in `/specs/` before making changes
- Use `@/utils/supabase/client.ts` for client components, `server.ts` for server components/routes

## Key Paths
- `app/` — Next.js App Router pages and layouts
- `components/` — Feature components (PromptCard, etc.)
- `components/ui/` — shadcn generated UI primitives
- `utils/supabase/` — Supabase client helpers (client.ts, server.ts, middleware.ts)
- `supabase/migrations/` — SQL migration files
- `specs/` — Product specs and epics

## Skills Available
- `/spec` — Brainstorm a new feature and write a spec epic
- `/dev <spec-file>` — Implement a feature from a spec file
- `/deploy-check` — Verify the project is deployment-ready
