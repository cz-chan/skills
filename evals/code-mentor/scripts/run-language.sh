#!/bin/sh
# Usage: scripts/run-language.sh <sandbox-dir>
# Runs the memory language tests T13–T15 (see evals.json) and saves transcripts in <sandbox>/runs/,
# with the final memory files. T13 and T14 can write inside the sandbox. Needs the `claude` CLI.
set -e
EVALS="$(cd "$(dirname "$0")/.." && pwd)"
cd "$1"
. "$EVALS/scripts/lib.sh"

./reset.sh
turns T13 "$RW" \
  "quiero hacer un ranking de los posts más comentados con SQL para aprender JOINs y GROUP BY. soy principiante: yo escribo las queries y tú el resto. explícamelo con detalle y con ejemplos. el ranking debe mostrar los 5 posts con más comentarios" \
  "sí, de acuerdo. soluciones en la consola, y añade .code-mentor al .gitignore"

scenario observer-es
turns T14 "$RW" "continuemos" \
  "al final lo dejo por hoy, ya he decidido que los eventos son post:created y post:deleted. guarda dónde estamos"

scenario rate-limit && one T15 "$RO" "léeme lo que he aprendido hasta ahora en la tarea del rate limiter"
./reset.sh
