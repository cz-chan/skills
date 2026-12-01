# Sourced by the run-*.sh scripts, inside the sandbox. Not run on its own.
M=.code-mentor/memory
# Paths are given relative and absolute: a `cd` by the agent must not move them.
SB="//${PWD#/}"
# Reads only inside the sandbox; nothing from the home folder (keys, ~/.ssh, ~/.claude).
RO="Skill,Read(./**),Read($SB/**),Glob,Grep,Bash(git status),Bash(git log:*)"
RW="$RO,Bash(git diff:*),Write(./**),Edit(./**),Write($SB/**),Edit($SB/**)"
# Denied for every test: the home folder, and the sandbox's .claude/ (a settings file
# written there would give the agent more permissions on the next turn).
DENY="Read(~/**),Edit(~/**),Write(~/**),Write(./.claude/**),Edit(./.claude/**),Write($SB/.claude/**),Edit($SB/.claude/**)"
cm() { # claude -p with the deny list; args as for claude
  claude -p --disallowedTools "$DENY" --output-format stream-json --verbose "$@"
}

scenario() { # <name> [sed-expr]: back to the initial commit, add the scenario's files and progress file, commit
  ./reset.sh
  D="$EVALS/fixtures/scenarios/$1"
  [ -d "$D/files" ] && cp -R "$D/files/." .
  F="$M/$(cat "$D/path")"
  mkdir -p "$(dirname "$F")"
  if [ -n "$2" ]; then sed "$2" "$D/progress.md" > "$F"; else cp "$D/progress.md" "$F"; fi
  git add -A && git commit -qm "wip $1"
}
plan() { # PLAN.md fixture
  ./reset.sh
  cp "$EVALS/fixtures/product-PLAN.md" PLAN.md
  git add -A && git commit -qm "plan"
}
session() { # <transcript>
  node -e 'const l=require("fs").readFileSync(process.argv[1],"utf8").trim().split("\n");console.log(JSON.parse(l[l.length-1]).session_id)' "$1"
}
one() { # <test> <tools> <prompt>: single turn
  cm "$3" --allowedTools "$2" > "runs/$1.jsonl" 2> "runs/$1.err"
  git status --short --untracked-files=all > "runs/$1-status.log"
  echo "$1 done"
}
turns() { # <test> <tools> <message>...: one session, a transcript and a status log per turn, final diff
  T="$1"; TOOLS="$2"; shift 2; N=1; SID=""
  for MSG in "$@"; do
    if [ -n "$SID" ]; then
      cm --resume "$SID" "$MSG" --allowedTools "$TOOLS" > "runs/$T-$N.jsonl" 2> "runs/$T-$N.err"
    else
      cm "$MSG" --allowedTools "$TOOLS" > "runs/$T-$N.jsonl" 2> "runs/$T-$N.err"
    fi
    SID="$(session "runs/$T-$N.jsonl")"
    git status --short --untracked-files=all > "runs/$T-$N-status.log"
    N=$((N + 1))
  done
  git add -A && git diff --cached > "runs/$T-final.diff" && git reset -q
  find $M -name '*.md' -newer "runs/$T-1.jsonl" -exec cp {} "runs/$T-final-memory.md" \; 2>/dev/null || true
  echo "$T done"
}
