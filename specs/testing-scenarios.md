# Testing Scenarios

Manual test plan for the AI Prompt Library. Run these scenarios against a local dev server (`npm run dev`).

## Prerequisites

- Dev server running at `http://localhost:3000`
- Supabase credentials set in `.env.local`
- Email confirmation disabled (Supabase → Authentication → Providers → Email → "Confirm email" off)

---

## Scenarios

| # | Scenario | Steps | Expected Result |
|---|----------|-------|-----------------|
| 1 | Root redirect (unauthenticated) | Visit `/` | Redirects to `/login` |
| 2 | Dashboard blocked (unauthenticated) | Visit `/dashboard` | Redirects to `/login` |
| 3 | Sign up | On `/login`, enter a new email + password, submit signup form | Redirects to `/dashboard` |
| 4 | Wrong password | Sign out, enter correct email + wrong password, submit | Inline error shown, no redirect |
| 5 | Sign in | Enter correct email + password, submit | Redirects to `/dashboard` |
| 6 | Login redirect (authenticated) | While logged in, visit `/login` | Redirects to `/dashboard` |
| 7 | Empty state | On `/dashboard` with no prompts | Empty state UI visible |
| 8 | Add prompt | Click Add, fill title + content + tags, submit | New card appears in the grid |
| 9 | Add prompt — validation | Click Add, leave title empty, fill content, submit | Validation error shown |
| 10 | Search by title | Type a word from a prompt title in the search box | Grid filters to matching cards |
| 11 | Search by tag | Type a tag name in the search box | Grid filters to matching cards |
| 12 | Copy button | Click copy icon on a prompt card | Icon changes to a checkmark |
| 13 | Delete prompt | Click delete on a prompt card | Card removed from the grid |
| 14 | Sign out + re-block | Click sign out, then visit `/dashboard` | Sign out redirects to `/login`; `/dashboard` redirects to `/login` |
