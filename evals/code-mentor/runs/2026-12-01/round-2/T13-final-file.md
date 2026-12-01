---
status: in-progress
topic: Top 5 most commented posts in SQL
concepts: [sql, join, inner-join, foreign-key, group-by, count, order-by, limit]
level: trainee
mode: guided-feature
updated: 2026-12-01
---

## Agreement

Goal: ranking of the 5 most commented posts, to learn JOIN and GROUP BY.
User: all SQL queries (ranking: SELECT + JOIN + GROUP BY + COUNT + ORDER BY + LIMIT).
Me (code in console, user pastes): SQLite setup, schema (CREATE TABLE) and seed data, checks.
Done: their query returns the 5 correct posts ordered by comment count (expected: 7, 2, 4, 1, 5).
Scope: SQL only (no Hono route).
Solutions: console.
Explanations: detailed, with examples (user asked "con detalle y con ejemplos").
DB: local SQLite file `db/blog.db`, built from `db/seed.sql`.
Pending: user did not answer level question (said "principiante") nor AGENTS.md learning line (not written).

```
[posts] ──┐
          ├── JOIN ──▶ GROUP BY post ──▶ COUNT ──▶ ORDER BY + LIMIT 5
[comments]┘
  me         USER        USER             USER        USER
```

## Plan

- [ ] 1. Setup: user creates `db/seed.sql` (pasted from console) and loads it into `db/blog.db`
- [ ] 2. JOIN: list every comment next to its post title (no grouping yet)
- [ ] 3. GROUP BY + COUNT: number of comments per post
- [ ] 4. ORDER BY + LIMIT: top 5
- [ ] 5. Extra (optional): LEFT JOIN to include posts with 0 comments

## Current step

Step 1 + intro to step 2. Gave seed.sql in console (7 posts, 21 comments; post 6 has 0 comments,
counts per post: 7→6, 2→5, 4→4, 1→3, 5→2, 3→1, 6→0). Seed NOT run by me (sqlite3 needed approval) —
user must run it and confirm counts. Explained JOIN with traced example. Next: user writes the step-2 JOIN query.

## Log

## Where it lives in the repo

- `db/seed.sql` (schema + data, mine), `db/ranking.sql` (user's queries), `db/blog.db` (generated)
