# Epic 2 — Prompt Library

## Overview
The core feature: a personal library of AI prompts. Users can add, search, copy, and delete prompts from a responsive dashboard.

## Data Model

### `prompts` table
| Column | Type | Notes |
|--------|------|-------|
| `id` | `uuid` | Primary key, default `gen_random_uuid()` |
| `user_id` | `uuid` | FK → `auth.users.id` |
| `title` | `text` | Short label for the prompt |
| `content` | `text` | The actual prompt text |
| `tags` | `text[]` | Free-form tags, 1–3 recommended |
| `created_at` | `timestamptz` | Default `now()` |

### Row Level Security
- `SELECT`: `auth.uid() = user_id`
- `INSERT`: `auth.uid() = user_id`
- `DELETE`: `auth.uid() = user_id`

## User Flow
1. User lands on `/dashboard` (authenticated)
2. Sees a grid of their prompt cards (or empty state)
3. Types in search box → cards filter live by title or tag
4. Clicks "Add Prompt" → shadcn Dialog opens
5. Fills title, content, tags (comma-separated) → submits
6. New card appears in grid
7. Clicks copy icon → prompt content copied to clipboard
8. Clicks delete icon → card removed

## Component Map
| Component | Purpose |
|-----------|---------|
| `app/dashboard/page.tsx` | Server component: fetches prompts, renders layout |
| `components/PromptGrid.tsx` | Client component: search state + filtered grid |
| `components/PromptCard.tsx` | Single prompt card with copy + delete |
| `components/AddPromptDialog.tsx` | Dialog form + Supabase insert |
| `components/SearchBar.tsx` | Controlled input that drives filter |

## Acceptance Criteria
- [ ] Dashboard shows all user prompts in a responsive grid
- [ ] Empty state shown when user has no prompts
- [ ] Add Prompt dialog validates required fields (title + content)
- [ ] Tags parsed from comma-separated string to `text[]`
- [ ] Copy button copies `content` to clipboard and shows brief feedback
- [ ] Delete button removes the prompt (with optimistic update or page refresh)
- [ ] Search filters cards by title or any tag (case-insensitive)
- [ ] Works on mobile (grid collapses to 1 column)
