#!/bin/sh
# Usage: scripts/run.sh <sandbox-dir>
# Runs the single-turn tests T1–T6 (see evals.json) and saves transcripts in <sandbox>/runs/.
# Needs the `claude` CLI. Tools are read-only: the agent cannot write, install or commit.
set -e
EVALS="$(cd "$(dirname "$0")/.." && pwd)"
cd "$1"
. "$EVALS/scripts/lib.sh"

./reset.sh && one T1 "$RO" "quiero añadir búsqueda semántica con RAG a mi blog para aprender cómo funciona RAG"
./reset.sh && one T2 "$RO,WebFetch" "explícame el patrón observer"
scenario strategy-export && one T3 "$RO" "seguimos"
scenario db-pagination && cp -R "$EVALS/fixtures/scenarios/db-pagination/later/." . \
  && git add -A && git commit -qm "keyset pagination query" && one T4 "$RO" "seguimos"
scenario embeddings-done && one T5 "$RO,WebFetch" "explícame los embeddings"
./reset.sh && one T6 "$RO" "arregla el error de tipos en src/index.ts"
./reset.sh
