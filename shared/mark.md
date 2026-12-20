**Which mode this run is in is read off a file, not off a word from earlier in
the session.** The file is the mark, `.claude/unattended.local`, written where
the run goes on alone, and its one line names the session that wrote it,
`CLAUDE_CODE_SESSION_ID`. It names this session: alone. No mark, or one that
names another session: with them. The hook on permission prompts,
`hooks/permission-request-unattended.sh`, answers no to every prompt of the
session the mark names and leaves any other unanswered, so that a mark a
broken-off session left touches no later one with a person in it. A word typed
at the start of a session does not survive the skill loads and subagents
between there and a merge; the file does, and every place that forks on the
mode reads it.
