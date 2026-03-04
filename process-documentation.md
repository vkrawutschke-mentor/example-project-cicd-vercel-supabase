# Process Documentation

## Running Migrations & Seeding the Remote Supabase Database

### Prerequisites

Install the Supabase CLI as a dev dependency:

```bash
npm install supabase --save-dev
```

---

### Step 1: Login to Supabase

```bash
npx supabase login
```

This opens a browser window to authenticate with your Supabase account.

---

### Step 2: Link the Project

```bash
npx supabase link --project-ref anmnkwbkznmokwbacyrk
```

This links the local project to the remote Supabase instance. You will be prompted for the database password.

---

### Step 3: Run Migrations

```bash
npx supabase db push
```

This applies all SQL files in `supabase/migrations/` to the remote database in order. Already-applied migrations are skipped automatically.

---

### Step 4: Seed the Database

```bash
npx supabase db push --include-seed --yes
```

This runs migrations and the seed file together. The `--yes` flag skips confirmation prompts.

**Important — seed file location:** The Supabase CLI expects the seed file at `supabase/seed.sql` (project root level inside the `supabase/` folder). It will **not** pick up files in subdirectories like `supabase/seeds/`. If your seed file is elsewhere, move it:

```bash
mv supabase/seeds/seed_prompts.sql supabase/seed.sql
```

**Note on RLS:** The seed runs as a superuser via the CLI connection, so it bypasses Row Level Security. This is required when inserting rows on behalf of an existing auth user using a subquery like:

```sql
(SELECT id FROM auth.users WHERE email = 'user@example.com')
```

This would fail if run through the frontend client (anon or user JWT) due to RLS on `auth.users`.

---

### What Does NOT Work

- `npx supabase db execute --file <path>` — this flag does not exist in the CLI version used (`2.76.16`)
- `supabase/seeds/` subdirectory — the CLI only reads `supabase/seed.sql` by default
- Running the seed SQL in the frontend app using the anon key — no access to `auth.users`
