---
status: in-progress
topic: Export posts with the Strategy pattern
concepts: [design-patterns, strategy, interfaces, open-closed]
level: junior
mode: guided-feature
updated: 2026-11-25
---

## Agreement

Goal: GET /api/posts/export?format=json|csv|md, to learn the Strategy pattern.
You: the strategy interface, each format as a strategy, the lookup.
Me (code in the console, you paste it): the route, the test.
Done: adding a new format (e.g. `xml`) means one new file and one line in the
lookup, and the route does not change.
Solutions: console

    [GET /export?format] ──▶ [lookup: format → strategy] ──▶ [strategy.render(posts)]
            me                          YOU                           YOU

## Plan

- [x] 1. Find what varies: the switch in `src/export/export.ts`
- [x] 2. Define the `ExportFormat` interface (`src/export/format.ts`)
- [ ] 3. Move each case of the switch into its own strategy ← current
- [ ] 4. Replace the switch with a lookup table
- [ ] 5. Route + test (me), done check: add `xml` without touching the route

## Current step

Step 3: one file per format (`json.ts`, `csv.ts`, `markdown.ts`) implementing
`ExportFormat`.
Problem: the switch has three cases today; every new format edits the same
function, and a bug in the CSV case can break JSON in the same commit.
Why this way: each strategy only knows its own format, so a new format is new
code, not a change to old code (open/closed).
Next: user moves the `csv` case into `src/export/csv.ts`.

## Log

### 1. What varies — 2026-11-24

- Did: marked the switch in `export.ts` as the part that changes per format.
- Stuck on: wanted to make a strategy per post field too.
- Solved by: asked "which of these changes when we add a format?".
- Lesson: a pattern goes around the part that varies, not around everything.
  Before adding one, name the change you expect ("a new format") and find the
  code that change touches. If nothing varies, the pattern is only extra files.

### 2. The interface — 2026-11-25

- Did: `ExportFormat` with `contentType` and `render(posts)`.
- Stuck on: nothing.
- Lesson: the interface is the contract the route depends on, so the route
  never needs to know which format it is calling.

## Where it lives in the repo

- `src/export/export.ts`, `src/export/format.ts`
