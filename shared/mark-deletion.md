**The mark goes with this command**, which finds it from any directory of the
project, and nothing is said of it where it goes:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-mark delete

The part without them is over here, and a mark left standing would have the
next session ask whether this run is still going; where the call is refused,
or the program ends with a line naming why the mark could not go, say that
the mark stands. Then, every change this run set aside at a fetch comes back, where it set any aside: the
`set-aside:` lines of `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-setup-state`, run
without `--fetch`, name each with its entry, the session that set it aside and
the file, and this run's are the ones carrying this session's identifier,
`CLAUDE_CODE_SESSION_ID`, or `none` where the variable is not set. For each file of
those, run the program again, without `--fetch`, immediately before its pop, and
`git stash pop <entry>` with the entry its line for that file names then; an
entry no line of this run's names is never popped. A pop renumbers the entries
under it, so a line read before an earlier pop can name another entry, the
person's own among them.
Where the pop goes through, nothing is said of it: the last message carries what
the run did, what is open and what is theirs to decide or do, and a change put
back where it stood is none of those. Where
the pop reports a conflict in the file — GitHub changed the same line
meanwhile — the change stays set aside and nobody is asked: read both lines
off the conflict markers git left in the file, theirs under
`Stashed changes` and GitHub's under `Updated upstream`; put the file back as
the branch holds it, `git checkout HEAD -- <file>`, which leaves the stash
standing; file an issue labelled `needs-human` and not `raised-here`, since it
is theirs to decide by the question on the change, and with `raised-here`
the start would ask about it as about a finding, its title naming the file
and that
their change meets a change from GitHub, its body saying that their change
lay set aside during the run without them, that the same line was changed on
GitHub meanwhile, their line and the line on GitHub each as it stands, that
their change still lies set aside, and that the next start asks them which
line is to hold; and the last message says, among what is theirs to decide
or do, that their change to the file
still lies set aside because GitHub changed the same line, naming the issue
that shows both lines. Where commits of their own were put on a branch of
their own at a fetch in this run, the last message names that branch, among
what is theirs to decide or do, and
offers to open a pull request for them.

**The last message has two groups and a closing sentence, and nothing outside
them.** The first, under
a heading for the result, in bullets or paragraphs: whether the run finished or
stopped, with the
reason — the finishing sentence opens it, or the stop that ended the run;
what was merged, each pull request by its title; what is open and the next
run takes up — a task not built, with what blocks it, a spec still open, a
pull request armed and still waiting; and what was installed, each by name
and command. The
second, under a heading for what is theirs to do: what they have to decide
or do — an issue labelled `needs-human` the run raised, what the run decided
without them, each with the solution it took, a `skipped (user)`
row the skill sends there, a change still set aside, the branch with their
commits, a mark left standing, a call refused in the build with no task in
hand that the run went on past, with its message, a merge handed to them,
what to pull locally after a merge; where nothing is, this group is left
out. There is no group
for reading the git log and none for what was created or changed: where a
line of the skill, or a text it inserts, sends something to the last
message, it goes into one of the two by this paragraph, and what fits
neither stands only in its issue, its pull request or its file — a finding
repaired against the task's own terms, a rule written to or taken out of
`docs/agents/standards.md`, an issue closed by hand — or nowhere where it
has none, as a change set aside and put back, or a stale file deleted.

The closing sentence, where everything planned is built: under `idea`, that
after the next idea everything runs by itself again; under `design`, that
where the next idea alters the architecture they choose from several drafts
again, and that everything runs by itself after that; and under both, that they simply say so where they would rather
decide more themselves. Where work is left open: that they type
`/devloop:start-work` to go on, and that it goes on at this place then.
