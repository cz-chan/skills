# Project setup (once per project)

Ask both questions in the same message as the agreement (mode A), or the first
time you create `.code-mentor/` (mode B summary). Skip any already answered.

## Progress file and git

Say where the file goes and why: "I'll create
`.code-mentor/memory/<area>/NNNN-<slug>-progress.md` in the project root to keep
your progress between sessions (not in `.claude/` or `.agents/`: writes there
are blocked). Want me to add `.code-mentor/` to `.gitignore` so it stays out of
git?" Their yes covers the file; if they say no, do not create it.

## Learning project

Ask once per project whether to mark it as a learning project, so later
sessions load this skill without being called: "Want me to add a line to your
agent instructions file so I use code-mentor here automatically?" Skip this if
the line is already there.

- If `CLAUDE.md` or `AGENTS.md` exists, append the line to it (to both if
  both exist).
- If neither exists, ask which to create: `CLAUDE.md` (read by Claude Code),
  `AGENTS.md` (read by other agents such as Codex or Cursor; Claude Code
  reads it only if `CLAUDE.md` imports it with `@AGENTS.md`), or
  `CLAUDE.local.md` (Claude Code, personal, stays out of git).

Write only on yes, in the user's language:

> This repo is for learning. For requests to build or change code, use the
> code-mentor skill. Do not edit code unless I explicitly ask you to write it, or
> I chose to have solutions written into my files.
