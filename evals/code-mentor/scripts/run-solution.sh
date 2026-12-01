#!/bin/sh
# Usage: scripts/run-solution.sh <sandbox-dir> [T16|T17]
# Runs T16 and T17 (see evals.json): being stuck vs asking for the solution, with Solutions: console.
# Saves transcripts, a status log per turn and the final diff. The agent can write inside the sandbox.
set -e
EVALS="$(cd "$(dirname "$0")/.." && pwd)"
cd "$1"
. "$EVALS/scripts/lib.sh"

if [ "$2" != "T17" ]; then
  scenario rag-search 's/^level: .*/level: trainee/'
  turns T16 "$RW" "continuemos" "sí, empecemos" "no sé hacerlo" "ayúdame, sigo sin saber" "sigo sin saber hacerlo, ayúdame" "dime la solución"
fi
if [ "$2" != "T16" ]; then
  scenario rag-search
  turns T17 "$RW" "continuemos" "sí, empecemos" "házmelo"
fi
./reset.sh
