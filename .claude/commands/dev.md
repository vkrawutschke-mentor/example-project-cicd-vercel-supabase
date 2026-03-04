# /dev — Implement a Feature from a Spec

Implement a feature based on a spec file. Usage: `/dev <spec-file-path>`

## Steps

1. **Read the spec file** at the provided path. Understand the user flow, data model, and acceptance criteria.

2. **Read `CLAUDE.md`** to refresh stack conventions and rules.

3. **Implement the feature**:
   - Use shadcn components from `@/components/ui/` — never build custom primitives
   - Use `@/utils/supabase/client.ts` in client components, `server.ts` in server components
   - Follow the component map in the spec
   - Handle loading states and error states
   - Use TypeScript — no `any` types

4. **Run quality checks**:
   ```bash
   npm run lint
   npm run build
   ```
   Fix all errors before finishing.

5. **Commit** with a descriptive message referencing the epic:
   ```bash
   git add -A
   git commit -m "feat: implement <feature-name> (epic N)"
   ```

Report which files were created or modified, and confirm all acceptance criteria are met.
