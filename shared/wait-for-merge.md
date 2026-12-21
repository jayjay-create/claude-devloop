    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-bounded 100 gh pr checks <number> --watch --interval 60

The call ends after 100 seconds, under the limit Claude Code gives a Bash call.
Exit 124 with the line `no answer within 100 seconds:` means that the checks are
still running: call it again, one call after the other. Wait in all as long as the
`Duration` cells of the rows with `Blocking: yes` in `docs/agents/checks.md` add up
to, and thirty minutes at the least, keeping the count yourself.

**Green checks are not the merge.** GitHub merges after them, which can take
minutes. Read `gh pr view <number> --json state,mergedAt` until it answers
`MERGED` with a time in `mergedAt`. That alone is the merge, and nothing that
builds on it goes on before.
