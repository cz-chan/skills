---
status: done
topic: In-memory TTL cache for GET /api/posts (Hono)
concepts: [cache, ttl, cache-hit-miss, lazy-expiration, cache-invalidation, map]
level: junior
mode: guided-feature
updated: 2026-12-01
---

## Agreement

Goal: cache GET /api/posts in server memory, to learn how a TTL cache works (store, expire, hit/miss) + invalidation.
User: A) cache structure, B) TTL check logic, C) wiring into GET /api/posts, invalidation on write.
Me (code in console, user pastes): D) tests/demo with controlled clock (bun:test setSystemTime), E) runtime setup, POST /api/posts route for invalidation step.
Done: test shows MISS → HIT → (TTL passes) → MISS; POST invalidates; X-Cache header visible via curl.
Solutions: console (user copies them into code).
Explanations: detailed, with examples.

```
GET /api/posts ──▶ [route handler] ──getCache──▶ [cache: Map key→{value, expiresAt}]
                      YOU                           YOU
                        │ miss/expired → read posts → setCache
                        ▼
                    response (+ X-Cache: HIT|MISS)
POST /api/posts (me) ──▶ invalidate (YOU)
```

## Plan

- [x] 1. src/cache.ts: entry type {value, expiresAt}, Map, setCache(key, value, ttlMs), getCache(key) (no expiry yet)
- [x] 2. getCache honours TTL (lazy expiration: expired → delete, return undefined)
- [x] 3. Wire into GET /api/posts + X-Cache header (verified by reading + trace; not run)
- [x] 4. Invalidation on POST /api/posts (verified by reading + trace; not run)

## Summary

Built an in-memory TTL cache (src/cache.ts) and wired it cache-aside into GET /api/posts with X-Cache HIT/MISS; POST /api/posts invalidates POSTS_KEY.
All verified by reading + manual traces only. Done check NOT run (user will run it later; no runtime installed); no tests written (part D skipped by the no-run constraint). Not committed (user's request).
Open: GET caches `posts` by reference (index.ts:18), so in this in-memory demo stale data can't appear even without invalidation; user did not take the `[...posts]` copy option. Filename not yet renamed to 0001-ttl-cache-2026-12-01.md (mv needed approval).

## Log

### 1. Store and read
- Did: src/cache.ts with Entry {value, expiresAt}, module-level Map, setCache computes Date.now()+ttlMs, getCache returns value or undefined. Correct on first try (verified by reading, not executed).
- Stuck on: nothing
- Lesson: store the absolute expiry time (expiresAt) at write time, so a read only compares two numbers.

### 2. TTL check (lazy expiration)
- Did: getCache compares Date.now() >= expiresAt (expired at exact instant, commented), deletes and returns undefined. Verified by reading + manual trace, not executed.
- Stuck on: wrote `Date.now() / 1000` → seconds vs expiresAt in ms; cache never expired. Their trace table showed intended behaviour, not the code's.
- Solved by: hint 3, traced line 13 with real numbers (t=6000 → now=6, 6 >= 6000 false); user removed `/ 1000`.
- Lesson: when comparing times, both sides must be in the same unit. Date.now() is milliseconds; dividing by 1000 gives seconds, 1000x smaller numbers, so `now >= expiresAt` was never true and the cache never expired. Rule: put the unit in names (ttlMs) and check units on both sides of every time comparison. When tracing, compute each line literally with real numbers, not what you meant it to do.

### 3. Wire cache into GET /api/posts (cache-aside)
- Did: imports, POSTS_KEY / POSTS_TTL_MS constants, handler: getCache → `!== undefined` → HIT (`as Post[]`) else setCache + MISS, X-Cache header in both branches. Trace t=0/1000/4000/6000 correct (MISS/HIT/HIT/MISS). Needed the flow re-explained once (request-by-request view) before starting; then correct on first try. Verified by reading, not executed.
- Stuck on: nothing
- Lesson: cache-aside = the route asks the cache first and only reads the source on a miss; expiry stays inside getCache, so the route never looks at the clock.

### 4. Invalidation on POST
- Did: pasted my POST route; added exported invalidateCache(key) → cache.delete(key) in src/cache.ts; call in POST after push (index.ts:34). Trace GET t=0 MISS 4 / POST t=1000 deletes key / GET t=2000 MISS 5 correct.
- Stuck on: how to delete from the Map from another file (Map is not exported). Final quiz (TTL 10 min, no invalidation, Neon, POST at t=1 → GET at t=2?): answered a) "sees new post because POST changed the data"; correct is b) HIT with old list until t=10. Misconception: thinks changing the source updates the cache by itself.
- Solved by: hint 5 (asked for solution), in console with explanation.
- Lesson: a module's private data (the non-exported Map) can only be changed through functions that module exports; to add an operation (delete), add an exported function next to the data, don't expose the data. Invalidate = delete the key when the source data changes, so the next read is a MISS and re-reads fresh data. Watch out: caching an object by reference means later mutations also change the cached value, which hides staleness in a demo but not with a real DB.

## Where it lives in the repo

- src/index.ts: GET /api/posts route (cache-aside, X-Cache header), POSTS_KEY, POSTS_TTL_MS
- src/cache.ts: setCache/getCache with TTL (user)

## Assets

- MDN Map (es): https://developer.mozilla.org/es/docs/Web/JavaScript/Reference/Global_Objects/Map
- MDN Date.now (es): https://developer.mozilla.org/es/docs/Web/JavaScript/Reference/Global_Objects/Date/now
- Bun test, dates and times: https://bun.com/docs/test/time
- Hono Context header (official): https://hono.dev/docs/api/context#header
