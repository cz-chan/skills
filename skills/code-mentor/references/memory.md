# Memory files

Read this before creating or updating any file in `.code-mentor/memory/`.
Full examples (a progress file halfway and a finished mode B file) are in
[`memory-example.md`](memory-example.md).

## Layout

One folder per subject area, one file per task or topic.

```
.code-mentor/memory/
  backend/
    0001-rest-api-basics-2026-10-03.md      ← done
  databases/
    0001-sql-joins-2026-10-08.md            ← done
    0002-neon-likes-progress.md             ← in progress
```

- Folders: broad areas (`backend`, `frontend`, `databases`, `realtime`,
  `tooling`, `languages/<lang>`…). Reuse an existing folder when the topic
  fits; create one only when nothing fits.
- `NNNN` counts per folder: take the highest number in that folder and add 1.
  The slug says what it is about.
- In progress: `NNNN-<slug>-progress.md`. When done, rename it to
  `NNNN-<slug>-YYYY-MM-DD.md` (the finish date).

## Progress file (mode A)

Create it when they accept the agreement. Update it at every checkpoint without
asking — they already agreed.

```markdown
---
status: in-progress # done when finished
topic: <topic>
concepts: [<concept>, <concept>]
level: <trainee | junior | mid | senior>
mode: <guided-feature | explain>
updated: YYYY-MM-DD
---

## Agreement (goal, who does what, done, Solutions, Explanations if they said, flow diagram)

## Plan (steps as [x] / [ ])

## Current step (where you are, the problem it solves, why this way, next action; becomes ## Summary when done)

## Log (one ### entry per finished step: Did, Stuck on, Solved by, Lesson)

## Where it lives in the repo

## Assets (links given or shared)
```

- **`## Current step`** feeds the resume briefing: note the problem and the
  why, not only the next action.
- **`## Log`** is the learner's logbook: one entry per finished step, so they
  can later find where they failed and not repeat it. `Did`, `Stuck on`,
  `Solved by` are one or two lines each. If there was no trouble, write
  `Stuck on: nothing` and skip `Solved by`.
- **`Lesson`** is the part they will reread, so make it understandable on its
  own, months later: 3–5 sentences on what went wrong, why it happens, the rule
  to remember, and how to spot it next time. If `Stuck on` is nothing, one
  sentence on the key idea is enough.
- **`## Assets`** lists every reference link you gave (official and
  unofficial, marked as such) plus any doc they shared. Omit it if there were
  none.
- **When the task is done:** set `status: done`, replace `## Current step`
  with `## Summary` (3 lines), rename the file with the date, and tell them.

## Mode B, or anything without a progress file

When it ends, always ask if they want to save a summary; also save whenever
they ask. Save only on yes. Same format without `## Agreement`, `## Plan` and
`## Current step`, with `status: done`, a `## Summary` and one `## Log` entry.

## Language and length

Write memory files in English, whatever language the user speaks: you are their
main reader, and English usually takes fewer tokens. Keep code, commands, error
messages and UI text exactly as they are. Everything you say to the user stays
in their language, including what comes from these files. If they want to read
a file, give them its content in their language in the chat. If an older file is
in another language, use it as it is and write only new content in English.

Keep it short: a record, not a transcript.
