---
status: in-progress
topic: Notificaciones con el patrón Observer
concepts: [design-patterns, observer, events, decoupling]
level: junior
mode: guided-feature
updated: 2026-10-13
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

Paso 3: decidir qué eventos hay y qué datos lleva cada uno. Siguiente: elegir
los nombres de los eventos.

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
