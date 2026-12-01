---
status: in-progress
topic: Top 5 most commented posts in SQL
concepts: [sql, select, join, group-by, count, order-by, limit, left-join]
level: trainee
mode: guided-feature
updated: 2026-12-01
---

## Agreement

Goal: ranking of the 5 most commented posts, to learn JOIN and GROUP BY.
You: every query (SELECT, JOIN, GROUP BY, ORDER BY, LIMIT).
Me (code in the console, you paste it): schema, seed data, setup commands.
Done: query returns 5 rows (title, comment count), highest first.
Solutions: console
Explanations: detailed, with examples.
Assumed (user did not answer, can change): SQLite local, console only (no Hono route),
level beginner, no AGENTS.md line.

    [posts] ──┐
              ├─JOIN─▶ GROUP BY post ─▶ COUNT ─▶ ORDER BY desc ─▶ LIMIT 5
    [comments]┘
      me        YOU        YOU            YOU        YOU              YOU

Seed: 7 posts, 21 comments. Counts: p3=6, p7=5, p1=4, p5=3, p2=2, p4=1, p6=0.
Expected top 5: Cachear sin miedo 6, Colas sin dolor 5, Por qué uso Hono 4,
Tests que sí ayudan 3, Postgres en Neon 2.

## Plan

- [ ] 1. Create db/blog.db with schema + seed; look at data with SELECT ← current
- [ ] 2. JOIN: each comment next to its post title
- [ ] 3. GROUP BY + COUNT: comments per post
- [ ] 4. ORDER BY DESC + LIMIT 5: the ranking
- [ ] 5. Extra: LEFT JOIN (posts with 0 comments) and ties

## Current step

Step 1: create the DB and read both tables.
Problem: no DB exists; posts live in a TS array and there are no comments.
Why this way: SQLite is installed and needs no setup; JOIN/GROUP BY syntax is the same as Postgres.
Seed SQL was NOT run by me (sqlite execution needed approval); user verifies counts 7 / 21.
Next: user saves db/schema.sql, runs it, writes `SELECT * FROM posts;` and `SELECT * FROM comments;` in db/queries.sql.

## Log

## Where it lives in the repo

- `db/schema.sql` (given by me), `db/queries.sql` (user), `db/blog.db`
