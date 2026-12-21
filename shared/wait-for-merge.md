    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-bounded 100 gh pr checks <number> --watch --interval 60

**The wait is bounded, and the bound is nearly always the floor.** Add up the
`Duration` cells of the rows in `docs/agents/checks.md` that are `Blocking: yes`
— that is what this suite costs — and wait that long or thirty minutes, whichever
is more. **`Duration` measures the local run and not the platform's**: a runner
has to be set up and a queue waited on before the first target starts there, and
how much that adds is measured nowhere in this set. A project whose `Duration`
cells were never kept up gives a number that is too small, which is what the
floor is for. Those cells hold seconds and single minutes, so the thirty minutes
is the ordinary answer and the sum is what can raise it, never lower it.

**Nothing in the shell holds that bound, so the run does.** `gh pr checks` has no
timeout of its own, and `timeout` is not on a stock macOS, the same trap as
`head -n -1` being a GNU extension. That is what
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-bounded` is for: the call above runs
under it with 100 seconds, under the 120 seconds Claude
Code gives one Bash call where nothing sets it, because by Claude Code's
changelog a call reaching that limit is not ended but moved to the background
and runs on, and a repeat would then start a second one beside it. A call that
ends with exit 124 and the program's line, `no answer within 100 seconds:` and
the command, means the checks are still running: repeat it while time is left
on the bound, and keep the count of time spent yourself. No two calls run
beside each other, because each comes back under the harness's limit.

**The checks going green is not the merge.** GitHub merges after them, which
can take minutes. Read the platform, and read it again across the next few
minutes rather than once:

    gh pr view <number> --json state,mergedAt,mergeStateStatus

`MERGED` with a time in `mergedAt` is the merge.
