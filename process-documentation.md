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

## Deploying to Vercel

### Step 1: Create a Vercel Account

Go to [vercel.com](https://vercel.com) and sign up (free tier is sufficient).

---

### Step 2: Create a New Project & Authorize GitHub

1. In the Vercel dashboard, click **Add New → Project**
2. Click **Continue with GitHub** and authorize Vercel to access your GitHub account
3. Find and import the `example-project-cicd-vercel-supabase` repository

---

### Step 3: Configure Environment Variables & Deploy

During project setup, Vercel shows an **Environment Variables** section before you deploy. Add the following there:

| Name | Value |
|------|-------|
| `NEXT_PUBLIC_SUPABASE_URL` | Your Supabase project URL |
| `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` | Your Supabase publishable key |

Both values are found in your Supabase dashboard under **Project Settings → API**.

Then click **Deploy**. Vercel will build and deploy the project automatically.

Every subsequent push to `main` will trigger a new deployment.

---

### What Does NOT Work

- `npx supabase db execute --file <path>` — this flag does not exist in the CLI version used (`2.76.16`)
- `supabase/seeds/` subdirectory — the CLI only reads `supabase/seed.sql` by default
- Running the seed SQL in the frontend app using the anon key — no access to `auth.users`
