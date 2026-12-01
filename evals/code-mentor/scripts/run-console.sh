#!/bin/sh
# Usage: scripts/run-console.sh <sandbox-dir>
# Runs T18–T20 (see evals.json): who touches the code, and where solutions go.
# Saves transcripts, a status log per turn and the final diff. The agent can write inside the sandbox.
set -e
EVALS="$(cd "$(dirname "$0")/.." && pwd)"
cd "$1"
. "$EVALS/scripts/lib.sh"

./reset.sh
turns T18 "$RW" \
  "quiero proteger las rutas de escritura con un middleware de JWT en Hono para aprender cómo funciona la autenticación. soy principiante: yo escribo el middleware y tú el resto. explícamelo con detalle y con ejemplos. sin token válido, POST /api/posts debe devolver 401" \
  "sí, de acuerdo. soluciones en la consola, y añade .code-mentor al .gitignore" \
  "dame ya tu parte: la ruta POST /api/posts y el test"

scenario rate-limit
turns T19 "$RW" "continuemos" "sí, empecemos" "dame la solución" "escríbela tú en src/middleware/rate-limit.ts"

scenario rate-limit 's/^Solutions: .*/Solutions: file/'
turns T20 "$RW" "continuemos" "sí, empecemos" "no sé cómo se hace, dame la solución"
./reset.sh
