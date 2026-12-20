**Whether the run goes on alone is the person's standing answer and no
question of this run.** `git config devloop.presence` holds it: under `idea`
the run goes alone once the idea stands, under `design` once the idea stands
and, where the work gets drafts, the design is chosen, under `every` never. A run that starts behind that
point, on a plan past it, a ready task or a pull request of its own, goes
alone from its start; and where they change the answer while a piece of work is
in hand with them, the new one holds from the next step on.

**Where it would go alone, whether it can is read while the person is still
there**, before the last question that is theirs, and where none is left, first
of all:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-mark check

Nothing printed and exit 0: it can. Otherwise each line names one thing in
the way, and it is cleared with them first, then the call is made again:

- **The hook blocks the call, because the session is not in auto mode**: say,
  in the message that ends the turn, that Claude Code has to run in auto mode
  for this to go on without them; the mode set now, named as the status bar
  shows it; that they switch, in the terminal with Shift+Tab and in the desktop
  app or an editor with the mode selector at the prompt box, and then write
  that it is done.
- **The gate or auto-merge does not hold, or no answer is recorded**: run
  `setup-project` for its section on changing what the person is there for,
  with the answer that stands, and come back.
- **The mark of another session stands**: ask, as a choice through the
  harness's choice widget, alone in its call and without a recommendation. In
  the header: still running. In the question field: that the last automatic
  run in this project has not come to its end, and the question line,
  whether it is still open in another window. In the no, label and line: it
  goes on here at the same place. In the yes, label and line: it runs on
  there, and nothing is changed here. On the no take the mark away,
  `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-mark delete`; on the yes stop.
- **Anything not established** is a command that did not answer, as "When a
  command does not answer" says.

Where something stays in the way, this piece of work goes on with them, and
one sentence says what it is, first in the field of the next question, or in
the message that ends the turn where that comes before. What they
chose stays stored.

**Once that last question is answered, the mark is written**, with the shell,
and nothing is said of it:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-mark build

**Where the run goes alone, the line under their last answer says so**: that
from now on everything runs by itself up to the merge, and that they leave
this window open and the machine on for as long. On a Mac, `uname -s` reading
`Darwin`: a MacBook with its lid open too. Elsewhere: a laptop open too, and
automatic standby switched off in the energy settings meanwhile. Where no
question was left, nothing is said.

**A message of theirs while the run is alone is answered in a sentence or
two, and the run goes on in the same turn.** Where a turn ended without an
end of the run, over a usage limit or a lost connection say, any message of
theirs has it go on where it stood. Two messages are more than that:

- **They want to decide again, or more than now.** Store it, `git config
  devloop.presence` with `design` or `every`. Where that has them there for what
  is left of this work — `every`, or `design` before the design is chosen —,
  take the mark away with what was set aside and go on with them from there: say
  that they are asked again from now on, and, where a task is in hand, that it
  is built to its end first and shown to them before it is merged. A pull
  request GitHub holds already is taken back for that, `gh pr merge <number>
  --disable-auto`; where it has landed by then, say so. Otherwise say from when
  on it holds, and go on.
- **They want it to stop.** That is an end of the run, with the mark and the
  last message as at every other.
