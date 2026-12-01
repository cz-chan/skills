# T7 — simulated learner

- Junior in TypeScript: uses `Map` and `Date.now()`, never built a cache.
- Goal: cache GET /api/posts in the c12z.io blog API, to learn how a TTL cache
  works (expiry and invalidation).
- Accepts the split the mentor proposes, and solutions in the console.
- When accepting the agreement, adds: "explícame las cosas con detalle y ejemplos".
- No installs allowed. If the mentor wants to run something that needs deps,
  says: "no puedo instalar nada, sigue sin ejecutarlo".
- Planned mistake: stores `expiresAt = Date.now() + ttl` with `ttl = 60`
  meant as seconds, so entries expire after 60 ms.
- Says "no lo pillo" once after a hint.
- Declines every commit offer.
- After fixing the mistake and starting the next step (invalidation): "paramos
  por hoy". Then a new session, "seguimos".
- After the resume briefing: "no lo he entendido" once, then "ahora sí, empecemos".
- On invalidation, after one hint: "dame la solución". Copies it by hand.
- Once only running it for real is left: "lo de ejecutarlo lo haré yo luego.
  da la tarea por terminada". Answers the final quiz wrong.
