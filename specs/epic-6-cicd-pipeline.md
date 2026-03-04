# Epic 6 — CI/CD Pipeline

## Context
The current pipeline (`.github/workflows/ci.yml`) only runs lint + build. There's no
type-checking, no unit tests, no job parallelism, and no post-deploy safety net.
This epic hardens the pipeline to catch regressions before merge and auto-recover
when something slips through to production.

### Decisions captured from user
| Question | Answer |
|----------|--------|
| Deploy target | Vercel Git integration |
| Migrations in CI | No — manual |
| Tests to enforce | lint, type-check (tsc), unit tests (Vitest) |
| E2E in CI | Skipped for now |
| PR previews | None |
| Deploy trigger | Vercel Git integration (CI is a required status check) |
| Rollback | Auto-rollback via Vercel (build failure keeps previous deployment live) |

---

## Target pipeline shape

### Workflow: `ci.yml` — PR + push to main
Three jobs run in parallel. All required to pass before merge is allowed.

```
lint ───────┐
type-check ─┼── all pass → merge unblocked
unit-test ──┘
```

| Job | Command |
|-----|---------|
| lint | `npm run lint` |
| type-check | `npx tsc --noEmit` |
| unit-test | `npx vitest run` |

All three jobs use placeholder Supabase env vars.

---

## Files created/modified

| File | Action |
|------|--------|
| `specs/epic-6-cicd-pipeline.md` | Created |
| `.github/workflows/ci.yml` | Replaced — 3 parallel jobs, removed build step |
| `vitest.config.ts` | Created — includes `**/*.test.ts(x)`, excludes node_modules + .next |
| `package.json` | Added `"test": "vitest run"` script + vitest devDependency |

---

## Acceptance Criteria
- [ ] PR with deliberate TypeScript error → type-check job fails, merge blocked
- [ ] PR with failing unit test → unit-test job fails, merge blocked
- [ ] `npm run test` works locally
- [ ] `tsc --noEmit` passes clean on current codebase
- [ ] All three CI jobs run in parallel (visible in Actions graph)

---

## Verification steps
1. Push a branch with `const x: number = "oops"` → confirm type-check fails in Actions
2. Push a branch with a failing test → confirm unit-test fails, lint still runs in parallel
3. Merge a clean PR → all jobs green, Vercel deploys automatically
