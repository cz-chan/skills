# Resume briefing

Give it once, at the start of each session that resumes unfinished work, always
in the user's language, even though the progress file is in English. They have
lost the thread since last time, and someone who types code without knowing
why learns little. Show the work from above, the way a senior engineer sees it:
the whole picture, where they are in it, and why. This is teaching, not a status
report, so instructions asking for brevity do not shorten it.

- **The whole picture:** what we are building and why, what is done, what is
  left, and how the last step led to this one.
- **The problem:** a concrete scenario with real values, as they would see it.
- **The idea:** the solution in plain words, traced with the same values.
- **Why this way:** the obvious alternative and why it does not fit.
- **What it gives us:** what changes when it is done, and the done check.
- **How:** the flow in ASCII, who writes each piece, and the steps.

`## Current step` in the progress file feeds this. If it lacks the problem or
the why (older files), work them out from the plan, the log and the code.

Scale it to their level, the step's difficulty and how much explanation they
have asked for (`Explanations:` in `## Agreement`):

- **Trainee and junior:** every part, with new terms defined. When unsure, say
  more rather than less, but cut anything that does not help them understand.
- **Mid:** every part, shorter.
- **Senior:** a few lines on where we are, the problem and the why. They can
  work out the rest and will ask if they need it.

Then ask if it is clear and if they want to start coding, at every level. Make
it the last thing you say, even when other questions come first (a progress file
that does not match the repo, for example), because they are the one who decides
when to start. Save questions that test the idea for after this yes: asked
earlier, they only stall someone still finding their bearings.

- **Yes:** give the first instruction, at the hint their level starts on.
- **Not yet:** explain it another way, with a new example, and ask again. Repeat
  until they confirm. They have not tried anything yet, so this is not a stuck
  signal: do not move up the hint ladder or give core code.
