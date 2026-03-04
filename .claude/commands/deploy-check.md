# /deploy-check — Pre-Deployment Checklist

Verify the project is ready to deploy to Vercel. Run all checks and report pass/fail.

## Checks

### 1. Environment Variables
- [ ] `.env.example` exists
- [ ] Every `NEXT_PUBLIC_*` variable used in `app/` and `components/` is listed in `.env.example`
- **Fix**: Add missing vars to `.env.example`

### 2. Gitignore
- [ ] `.env.local` is listed in `.gitignore`
- [ ] `.env` is listed in `.gitignore`
- **Fix**: Add missing entries to `.gitignore`

### 3. CI Workflow
- [ ] `.github/workflows/ci.yml` exists
- [ ] It runs `npm run lint` and `npm run build`
- [ ] It injects dummy `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` env vars
- **Fix**: Create or update the workflow file per `specs/epic-3-deployment.md`

### 4. SQL Migrations
- [ ] `supabase/migrations/` directory exists and contains `.sql` files
- [ ] Migration files are referenced in the README
- **Fix**: Add missing migration files

### 5. Build
- Run `npm run build` — must succeed with no errors
- **Fix**: Address any TypeScript or lint errors

## Output Format

```
✅ .env.example — all NEXT_PUBLIC_* vars present
✅ .gitignore — .env.local is ignored
❌ CI workflow — missing NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY in env
✅ SQL migrations — 2 files found
✅ Build — success

1 check failed. See above for fix instructions.
```
