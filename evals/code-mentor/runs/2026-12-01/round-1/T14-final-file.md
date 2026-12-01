---
status: in-progress
topic: Notificaciones con el patrón Observer
concepts: [design-patterns, observer, events, decoupling]
level: junior
mode: guided-feature
updated: 2026-12-01
---

## Agreement

Goal: avisar por email y por webhook cuando se publica un post, para aprender
el patrón Observer.
You: el emisor de eventos, los eventos, los suscriptores.
Me: la ruta POST /api/posts, el envío real de email y webhook, los tests.
Done: publicar un post llama a los dos suscriptores, y la ruta no los conoce.

    [POST /api/posts] ──emit──▶ [Emitter] ──▶ [email] [webhook]
            yo                     TÚ           TÚ       TÚ

## Plan

- [x] 1. Qué problema resuelve: la ruta llama a email y webhook a mano
- [x] 2. Emisor con `on` y `emit` (`src/events/emitter.ts`)
- [ ] 3. Decidir los eventos y sus datos ← current
- [ ] 4. Suscriptores de email y webhook
- [ ] 5. Conectar la ruta (yo), done check

## Current step

Step 3: decide which events exist and what data each one carries.

- Done (2026-12-01): event names decided by the user: `post:created` and
  `post:deleted`. Not written in code yet.
- Left: decide the payload of each event (what email and webhook need, e.g.
  `title` for the subject, `id` for the URL), then write it as TS types in a
  file under `src/events/`.
- Problem it solves: emitter and subscribers have no contract; a typo in the
  event name or missing data fails silently.
- Why this way: emitting only the `id` forces each subscriber to fetch the
  post, re-coupling them to storage. Open point raised: `Emitter<T>` has one
  `T` for all events, which does not fit two events with different data.
- Done check: `npx tsc --noEmit` passes, and a misspelled event or missing
  data in `emit` is a type error. Not run yet.
- Next action: ask where solutions go (no `Solutions:` line yet), then have
  the user propose the payload for each event.

## Log

### 1. El problema — 2026-10-12

- Did: vio que la ruta importa el email y el webhook directamente.
- Stuck on: nada.
- Lesson: si la ruta llama a cada aviso, cada aviso nuevo cambia la ruta.

### 2. El emisor — 2026-10-13

- Did: clase `Emitter` con `on(evento, fn)` y `emit(evento, datos)`.
- Stuck on: guardaba un solo listener por evento, así que el segundo `on`
  borraba el primero.
- Solved by: se trazó `on('a', f1)`, `on('a', f2)`, `emit('a')` paso a paso.
- Lesson: un evento puede tener varios suscriptores, así que cada evento
  guarda una lista de funciones, no una. Si un suscriptor deja de recibir
  avisos al añadir otro, mira si estás sobrescribiendo en vez de añadir.

## Where it lives in the repo

- `src/events/emitter.ts`
