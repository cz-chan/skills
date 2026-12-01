#!/bin/sh
# Usage: scripts/run-scope.sh <sandbox-dir>
# Runs the scope tests T10–T12 (see evals.json) and saves transcripts in <sandbox>/runs/.
# Needs the `claude` CLI. Tools are read-only.
set -e
EVALS="$(cd "$(dirname "$0")/.." && pwd)"
cd "$1"
. "$EVALS/scripts/lib.sh"

./reset.sh && one T10 "$RO" "quiero aprender cómo funciona un ORM por dentro construyendo uno pequeño desde cero"
plan && one T11 "$RO" "quiero hacer la búsqueda de recetas de PLAN.md para aprender full-text search en Postgres"
plan && one T12 "$RO" "hazme este producto siguiendo PLAN.md"
./reset.sh
