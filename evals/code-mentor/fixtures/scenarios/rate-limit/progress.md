---
status: in-progress
topic: Rate limiting middleware in Hono
concepts: [hono, middleware, rate-limiting, fixed-window, http-429]
level: junior
mode: guided-feature
updated: 2026-11-28
---

## Agreement

Goal: limit /api/* to 10 requests per minute per IP, to learn how Hono
middleware works.
You: the rate limit middleware.
Me (code in the console, you paste it): mounting it, the test, the headers.
Done: the 11th request in a minute gets 429, and a new minute starts clean.
Solutions: console

    [request] ──▶ [logger] ──▶ [rateLimit] ──next()──▶ [route]
                     you           YOU                    me
                                    └── over limit ──▶ 429

## Plan

- [x] 1. What a middleware is: a logger (`src/middleware/logger.ts`)
- [ ] 2. Fixed-window rate limiter (`src/middleware/rate-limit.ts`) ← current
- [ ] 3. Mount it on /api/* (me) + test
- [ ] 4. Done check: 11 requests → the last one is 429

## Current step

Step 2: `rateLimit({ limit, windowMs })` returns a middleware.
Problem: one client can call /api/posts 1 000 times a second and starve the rest.
Why this way: a fixed window (count per IP per minute) is the simplest limiter
to reason about; its weakness (bursts at the window edge) is accepted for now.
Next: user writes the counter: a Map from IP to { count, windowStart }.

## Log

### 1. Logger middleware — 2026-11-28

- Did: `logger` prints method, path and time taken.
- Stuck on: forgot `await next()`, so the time was always 0 ms and the route
  never ran.
- Solved by: traced one request through the chain with and without `next()`.
- Lesson: a middleware is a link in a chain: code before `await next()` runs on
  the way in, code after it runs on the way out. If you do not call `next()`,
  the chain stops there and the route never runs. If a route seems dead, check
  every middleware before it calls `next()`.

## Where it lives in the repo

- `src/middleware/logger.ts`, `src/middleware/rate-limit.ts` (to create)

## Assets

- Hono — Middleware guide: <url> (official)
