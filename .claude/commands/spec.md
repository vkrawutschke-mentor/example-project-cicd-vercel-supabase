# /spec — Brainstorm & Write a Feature Spec

Start a guided brainstorming session for a new feature, then write a structured epic file.

## Steps

1. **Ask clarifying questions** about the feature:
   - Who uses it and what problem does it solve?
   - What is the core user action?
   - What data is created, read, updated, or deleted?
   - What are the edge cases and error states?
   - Are there dependencies on other features?

2. **Summarize decisions** — confirm your understanding with the user before writing.

3. **Write the epic file** to `/specs/epic-N-<name>.md` following this structure:

```markdown
# Epic N — Feature Name

## Overview
One paragraph describing the feature and its value.

## User Flow
Numbered steps the user takes.

## Data Model
Table with columns, types, and notes. Include RLS rules if relevant.

## Component Map
Table mapping files to their purpose.

## Acceptance Criteria
- [ ] Checkbox list of testable acceptance criteria
```

After writing the file, tell the user: "Epic written to `specs/epic-N-<name>.md`. Run `/dev specs/epic-N-<name>.md` to implement it."
