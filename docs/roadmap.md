# What was decided against

Ways that were rejected and would do harm if they were built after all, and the
reason of each. Nothing else goes in here: what a change did, its pull request
says, and what is planned stands in `docs/plan.md`. A point is at most three
sentences. A way is reopened when its reason stops holding.

An earlier form of this file, with an archive, held an entry for every change.
Other documents still name some of them by title, as "the roadmap entry …";
they are read with `git show f2c4a58:docs/roadmap.md` and `git show
f2c4a58:docs/roadmap-archive-1.md`.

## Decisions taken against

- **Fetching design references from galleries.** Their pictures show no empty
  state, no error and no real data, and both sites carry other people's work
  and forbid automated access. The look comes from the constraints and the
  person's choice among drawn variants.
- **A context-usage percentage in the prompt.** No hook gets the size of the
  window, so the figure would rest on a number typed in by hand that goes wrong
  at the next model. The planning writes each stage to the tracker instead.
- **A router for when you are lost, `which-skill`.** The model finds a skill by
  its description. Where a description does not do that, the description is
  repaired.
- **A handover between sessions, `write-handover`.** The state of a piece of
  work stands in the tracker and in git, and a second record of it goes stale.
- **Sharpening the first idea before the checks are set up.** The one rule of
  `start-work` step 4 would become four cases, and the planning would have to
  call the whole check setup in its middle, with merges by hand.
- **Text to the user in the middle of a turn.** Claude Code shows it collapsed
  or not at all; a style, a hook and a tool of the plugin were each measured
  and did not change that. It goes into the question or into the message that
  ends the turn.
- **Reading a setting of Claude Code to choose the form of a handover.** A
  program cannot read `--settings`, the server's settings or the system's
  policies, so the answer would be wrong there without a sound.
- **The sentence on „fertig“ in the desktop app as well.** The app sends the
  word at once and not after the command, so the run reads too early.
- **A limit on passes over the check chain inside one task.** A number the run
  counts against itself holds nothing and looks like a safeguard.
  `hooks/stop-checks.sh` catches a run that fails on the same classes.
- **Telling the build subagent to read the project's rules.** It works under
  the greatest pressure on its context, and a breach costs one round of the
  review, which reads them.
- **Setting up devloop's own repository with devloop.** It is a plugin and no
  product, and the hooks would hold up the work on devloop itself.
- **Switching the PowerShell tool off in the project's settings.** It costs a
  question at setup and takes the tool from the person's own work as well.
- **A register of the decisions, `docs/decisions.md`.** A decision stands where
  it acts, and a register would hold each one a second time.
- **Checks that prove every line or every branch.** A table of runs for every
  branch, a case for every line that reads a file and lists of the lines that
  carry a wording cost more than the code they held, and no user had anything
  of them. The third and the fourth of the six sentences of `docs/plan.md`
  stand in their place.
- **A guard of devloop's own on installs.** Claude Code judges and asks about
  commands itself, an install is undone with one command, and the guard was two
  fifths of the code. Reopened where an install a run made did a harm that
  could not be undone.

## Names that were rejected

`plan-feature`, `build-feature`, `settle-open-questions`, `split-into-tickets`,
`clarify-idea-no-repo`, `map-decisions` and `sort-big-idea`. And never the name
of a skill Claude Code ships itself, such as `doctor`, `code-review`, `batch`,
`debug`, `loop` or `claude-api`.
