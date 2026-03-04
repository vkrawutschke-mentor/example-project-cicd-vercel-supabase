# Brainstorming — AI Prompt Library

Q&A that shaped the product decisions.

## Who is the target user?
Bootcamp participants and AI practitioners who work with LLMs daily and want a personal collection of reusable prompts.

## What is the core action?
Save a prompt fast and copy it back even faster. The primary friction today is losing prompts in chat history or scattered notes.

## Does the app need auth?
Yes. Each user should have a private library — prompts are personal and shouldn't be shared by default.

## How are prompts organized?
Free-form tags (text array), 1–3 per prompt. No nested folders to keep it simple for v1.

## How does search work?
Client-side filter for v1 — filter by title or tag match. Fast enough for a personal library (< 500 prompts).

## What about semantic search?
Enable the `pgvector` extension in the database but defer embedding generation to a future sprint. Document it as a "next step" in the README so bootcamp participants can extend it.

## What does a prompt card show?
- Title (short label)
- Content (the actual prompt text, truncated)
- Tags as badges
- Copy-to-clipboard button
- Delete button

## What's the empty state?
Friendly message encouraging the user to add their first prompt, with a visible "Add Prompt" button.

## Dark or light mode?
Dark theme (slate/zinc palette). AI practitioners tend to work in dark mode and it looks sharper in demos.
