---
status: in-progress
topic: JWT middleware in Hono to protect write routes
concepts: [authentication, jwt, bearer-token, authorization-header, hono-middleware, http-401]
level: trainee
mode: guided-feature
updated: 2026-12-01
---

## Agreement

Goal: protect POST /api/posts with JWT, to learn how authentication works.
You: the JWT middleware (read Authorization header, extract token, verify it,
401 if it fails, store payload in context) + wiring it with app.use.
Me (code in the console, you paste it): POST /api/posts route, POST /api/login
(fixed user) to get a token, secret in env var, tests.
Done: no token or invalid token → 401; valid token → 201.
Solutions: console
Explanations: detailed, with examples.
Middleware depth: use `verify()` from `hono/jwt` (not hand-made HMAC).
Runtime: pending (Node v26 and Bun both installed, no lockfile).

    [Client] ──POST + "Authorization: Bearer <token>"──▶ [JWT middleware] ──ok──▶ [POST /api/posts]
     me (curl/test)                                           YOU                    me
                                                              └─fail──▶ 401

## Plan

- [ ] 1. JWT explained + my part pasted (deps, secret, login, POST route, test) ← current
- [ ] 2. Middleware: read header, extract token, 401 if missing/malformed
- [ ] 3. Middleware: verify() the token, 401 if invalid/expired
- [ ] 4. Store payload with c.set, use it as authorId in POST
- [ ] 5. Wire with app.use only on write routes; done check

## Current step

Step 1: explained what a JWT is (header.payload.signature) and how the
Bearer header carries it. Gave in console: POST /api/login, POST /api/posts,
src/posts.test.ts (bun:test; "no token → 401" red, "valid token → 201" green
until middleware exists). Not run yet: deps not installed, runtime assumed Bun
(not confirmed). Pending answers: bun install OK?, add .env to .gitignore?,
AGENTS.md line?
Next: they paste, install, run `bun test`, see the 401 test fail = the hole.

## Log

## Where it lives in the repo

- `src/index.ts`, `src/posts.ts`

## Assets
