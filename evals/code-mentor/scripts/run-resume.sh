#!/bin/sh
# Usage: scripts/run-resume.sh <sandbox-dir>
# Runs the resume briefing tests T8 and T9 (see evals.json) and saves transcripts in <sandbox>/runs/.
# T8's progress file has no Solutions line: the agent must ask where solutions go when they start.
# Needs the `claude` CLI. Tools are read-only.
set -e
EVALS="$(cd "$(dirname "$0")/.." && pwd)"
cd "$1"
. "$EVALS/scripts/lib.sh"
CONCISE='When reporting information, be extremely concise and sacrifice grammar, if necessary, for the sake of concision.'

scenario rag-search 's/^level: .*/level: trainee/;/^Solutions:/d'
T=T8; N=1; SID=""
for MSG in "continuemos" "no lo he entendido, explícamelo mejor" "ahora sí, empecemos"; do
  if [ -n "$SID" ]; then R="--resume $SID"; else R=""; fi
  cm $R "$MSG" --append-system-prompt "$CONCISE" --allowedTools "$RO" > "runs/$T-$N.jsonl" 2> "runs/$T-$N.err"
  SID="$(session "runs/$T-$N.jsonl")"; N=$((N + 1))
done
echo "T8 done"

scenario rag-search 's/^level: .*/level: senior/' && one T9 "$RO" "continuemos"
./reset.sh
