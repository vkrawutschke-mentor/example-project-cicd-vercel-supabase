# Epic 1 — Authentication

## Overview
Supabase email/password authentication using `@supabase/ssr`. A single `/login` page handles both sign-in and sign-up. The `/dashboard` route is protected by Next.js middleware.

## User Flow
1. User visits `/` — redirected to `/login` if not authenticated
2. `/login` shows an email + password form with a toggle between "Sign in" and "Sign up"
3. On success → redirect to `/dashboard`
4. On error → show inline error message
5. Sign out button on dashboard → redirect to `/login`

## Technical Decisions
- Use `@supabase/ssr` (not deprecated `auth-helpers`)
- `createBrowserClient` for client components
- `createServerClient` for server components, route handlers, and middleware
- PKCE flow via `/auth/callback/route.ts` for code exchange

## File Map
| File | Purpose |
|------|---------|
| `utils/supabase/client.ts` | Browser client factory |
| `utils/supabase/server.ts` | Server client factory (reads cookies) |
| `utils/supabase/middleware.ts` | Refreshes session, protects routes |
| `proxy.ts` | Applies supabase middleware to all routes (Next.js 16 proxy convention) |
| `app/login/page.tsx` | Sign in / sign up form |
| `app/auth/callback/route.ts` | Handles OAuth/PKCE code exchange |
| `app/page.tsx` | Root — redirects to `/dashboard` or `/login` |

## Acceptance Criteria
- [ ] Unauthenticated users are redirected from `/dashboard` to `/login`
- [ ] Sign up creates a new Supabase user
- [ ] Sign in authenticates and redirects to `/dashboard`
- [ ] Sign out clears session and redirects to `/login`
- [ ] Auth errors (wrong password, user exists) are shown inline
- [ ] Session is preserved across page refreshes
