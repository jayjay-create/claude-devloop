**The branch lands through a pull request that GitHub merges, and the run
waits for that merge inside this answer.** Nothing wakes a run once its
answer has ended, and what follows stands on the main branch with this
landed. Never merge yourself, and not by `gh pr merge --auto` either: the
tool drops that flag where the pull request can already be merged, and
merges on the spot.

Commit what this run wrote, the paths taken from `git status --short` less what
is the person's, as the cut says, each added by name, and push the branch. Then
open the pull request and arm it in one call, so that a quick check does not get
through between the two:

    gh pr create --title "<title>" --body-file <file> && ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-arm "$(gh pr view --json number -q .number)"

Where the pull request stands open already, call the program alone, with its
number. It reads the state, arms in the pass that reads `BLOCKED` and cannot
merge; its last line says how it ended:

- `armed:` — GitHub holds the pull request. Wait, as the text below this one
  says. Where `gh pr checks` still reports no check at all five minutes after
  the pull request was opened, read `gh run list --branch devloop-setup`: a run
  that failed before its job began names a fault in the workflow file, which is
  repaired like a red check; with no run there the check cannot start, and the
  end of step 9 says what follows.
- `past its gate:` with a `rerun:` line — the check was quicker than the
  arming, and is restarted once, as the text on that below says.
- `not started:` — the required check has not registered yet. Call the
  program again, until five minutes have passed since the pull request was
  opened; where it has not started then, it cannot start, and the end of step 9
  says what follows. Where the line says that the required checks are not known,
  and step 4 has said that this account may not protect the branch, hand the
  merge over at once, with no sentence on why GitHub does not merge.
- `behind:` — the branch is behind the main branch. Fetch, three attempts,
  as "When the main branch cannot be fetched or fast-forwarded" says, rebase
  the branch onto the main branch and force-push it, which lands nothing and
  is not the merge, and call the program again.
- `no required check:`, `refused:`, or `past its gate:` once more or with no
  `rerun:` line — GitHub does not merge this one by itself. Hand the merge
  over with the sentence of its case: no gate stands; auto-merge is off,
  which is `refused:`, and `past its gate:` where `gh api repos/OWNER/REPO
  -q .allow_auto_merge` reads `false`; or the checks are through already.
- `no answer:` — a reading that did not happen. Name the command and the
  message, and hand the merge over on that, as none of the three cases; a
  state the program named on a line `cannot be placed:` before a `refused:`
  is named the same way, as it read.

**A required check that comes back red is repaired on the branch**: read the
log of the run that failed, `gh run view <id> --log-failed`, repair the
cause, commit, push and wait again, the arming standing through it. A red
that comes of a tool missing on GitHub's machine is the workflow file being
wrong, and the tool's installation line goes into that file. The same checks
red after the third repair is standstill: the end of step 9 says what
follows, the pull request stays open, and nothing is built on it.

**A wait that runs out is no failure.** Say which check was still
outstanding; the pull request stays armed and lands by itself, and nothing
is built on it before it has.

**Once the merge is proven, on either way to it, and before anything
follows**: fetch, three attempts, fast-forward the local main branch and
switch to it, and delete the branch locally and, by the rule below, on the
remote. Where the third attempt fails, or the fast-forward fails, stop as
"When the main branch cannot be fetched or fast-forwarded" says, opening
with that the merge has landed on GitHub and nothing is lost, and that only
the local main branch cannot be brought to that state; nothing is built on
it.

**The wait blocks on the checks, one call at a time:**
