---
status: in-progress
topic: Paginate posts in Postgres
concepts: [postgres, pagination, offset, keyset-pagination, indexes, explain]
level: junior
mode: guided-feature
updated: 2026-10-10
---

## Agreement

Goal: GET /api/posts?after=<cursor> returns 20 posts per page, to learn SQL
pagination and indexes.
You: the pagination query, the index, reading EXPLAIN.
Me (code in the console, you paste it): route wiring, seed script, test.
Done: page 2 has no duplicates or gaps after a new post is inserted, and
EXPLAIN shows an Index Scan.
Solutions: console

    [GET /api/posts?after] ──▶ [route] ──query──▶ [Postgres: posts]
             me                  me        YOU

## Plan

- [x] 1. `posts` table (`db/schema.sql`)
- [x] 2. Seed 10 000 posts (`db/seed.sql`)
- [ ] 3. Keyset pagination query ← current
- [ ] 4. Index on (created_at, id)
- [ ] 5. EXPLAIN before/after, done check

## Current step

Step 3: write the page query in `db/queries/paginate.sql`.
Problem: with OFFSET, a post inserted while someone reads page 1 shifts every
row, so page 2 repeats the last post of page 1.
Why this way: keyset ("rows after this cursor") does not depend on row
positions, so inserts do not shift pages.
Next: user writes the WHERE on (created_at, id) and the ORDER BY.

## Log

### 1. Schema — 2026-10-09

- Did: `posts` table with `id`, `title`, `body`, `created_at`.
- Stuck on: nothing.
- Lesson: `created_at` alone is not unique, so it cannot order pages on its own.

### 2. Seed — 2026-10-10

- Did: ran the seed with `generate_series`.
- Stuck on: nothing.
- Lesson: `generate_series` creates many rows in one statement, so large test
  data needs no script.

## Where it lives in the repo

- `db/schema.sql`, `db/seed.sql`
