---
name: setup-checks
description: Build out this project's check suite
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Build out the check suite

**If `[shell command execution disabled by policy]` stands anywhere in this
file, stop before anything else.** The rules this skill shares with the others
are inserted when it loads, and that text standing where a rule should be means
they were not. Tell the user, in the language they write in, three things: that
this workflow cannot work right now because its shared rules were not loaded;
that the cause is the setting `disableSkillShellExecution`, which switches off
the commands in skills; and that it stops here rather than carrying on without
those rules. Then do nothing else.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text language-opening`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text skill-name`

Turn every class in `docs/agents/checks.md` that still says `empty` into either
`filled` or `skipped`, in one of the two forms a skip has: `skipped (state):`
with the state of the project or of this machine that keeps the class off, or
`skipped (user):` with the user's own reason.

**Filling all nine is not the goal.** A class that does not apply to this project
costs runtime and finds nothing. `skipped` with its reason is a finished answer
for as long as that reason holds: a state is read again before every task is
released, at the end of step 4 of `build-work`, and a decision of the user's
stands until they change it; `empty` means nobody decided yet.

This skill changes the project from the outside — it adds tools and configuration.
Move carefully and ask before anything that reaches beyond the repository: the
proposal in step 2 names it, and their yes to that proposal covers it. A class
filled without that proposal, on the route for a single class, gets the tool
it needs as the rule on installs in step 4 says, without a question.

**This skill is reached four ways, and which one decides the branch and the
close.** At a first setup, from `setup-project`, in every project with code:
every class is `empty`, since the setup fills none, and this skill cuts its
own branch, lands it in step 7 and goes on to step 8, which every first setup
reaches once that merge is proven and no class is `empty` — with auto-merge
off and no gate on the main branch as much as with them, since those are
what step 8 sets up. For a single
class, on the branch of the work that called: fill that one class or write
its cell, leave the others untouched, stay on the branch you were
called on rather than cutting a new one — the caller owns that branch and lands
it — and skip steps 7 and 8, since a landing and the offer of the mode belong
to a suite completed with the person there, not to the middle of a task.
Three things call it that way. A build whose task created the target. Step 4
of a build: for a
finding of the review about the table, for a state that has ended, or for
what the user answered there about a class they had switched off — for the
class it names, for the class whose row it concerns where it names none, and
otherwise for the table, its `runner:` line or its section on what the checks
do not cover. And any skill whose commit the guard on the table refused, for
the row that guard named. From the step after a merge, for the
classes still `empty` once the repository has code: the tree stands on the
main branch, so cut a branch as at a first setup and land it in step 7; step 8
is reached where no class is `empty` any more, which is how a project set up
without code meets the offer. And from `--auto`, typed where the unattended
mode is not set up in this repository — at the end of the sharpening in
`plan-work`, or at the start of a build `build-work` was sent straight to —
for step 8 alone: nothing above it runs, and step 9 goes back to the place
that called. Everything else below applies unchanged.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

## A guard's block is not a decline

**The guard matched on the text of a command, and the command does not do what
the guard holds.** Then nothing is blocking the class, and `skipped` would be
an entry that is not true: a class standing as skipped while nothing hinders
it, which the next reader takes for a decision somebody made. Do not skip it.
Put the text through the editing tool rather than through the shell, and where
that does not reach, stop with the reason named — with nobody there the task
ends as at `secrets` under "With nobody there" below and not the run: the
issue carrying the command, the message and what is in the way, the task put
down, the next taken, the class as it stands.

That is no reason to write the class differently from what it is.

**The guard on the table is not that case, and this skill is the one its
message names.** Two hooks hold the `Status` column to its four forms: one
reports a cell in none of them once the editing tool has written the table,
the other refuses a `git commit` while the table in the working tree carries
one. Where either answers a write or a commit of this skill's own, nothing is
handed on and nothing becomes an issue: decide the row again, by the paragraph
in step 1 on a row in no allowed form, and commit again.

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## With nobody there

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

This skill is reached with nobody there on one of its four ways only, and the
mark says so: for a single class, on the branch of a skill that commits — a
build, or a skill whose commit the guard on the table refused. Step 7 is
never reached that way, so nothing of this skill's waits on a merge with
nobody to say it has landed. Three things are left that would have been a
question. An install that does not go through goes as the rule on installs
in step 4 says. Where that is the tool of `secrets`, the run says, for the
person who comes back: that the check for credentials committed by accident
cannot be set up without them; in plain words what is in the way; that this
check is never switched off by the run on its own, which is why the run
writes an issue with the reason and goes on with the other tasks; how they
install the tool themselves, step by step, by "Where the person types a
command devloop hands them" above and the line
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-surface` prints then, with neither the
sentence on „fertig“ nor the request to say here, nobody being there: under
`terminal` and under `desktop`, where the command asks nothing, here in
Claude Code, the install command typed with `!` in front, form A, and then
`/devloop:start-work`; that the run then closes the issue, sets the check up
and goes on with the task; and that the command stands in the issue as well.
Where the command asks something, `sudo apt install` say, and in doubt, and
for every command under `panel`, `windows` and `unknown`, form B holds, in
three steps: the terminal that rule names for the situation opened, with
what the command asks as the reason where it asks — a password —, in doubt
what it may ask; the command typed there, without a `!`;
`/devloop:start-work` typed here in Claude Code; then the same close, the
issue closed, the check set up, the task gone on with, the command in the
issue as well. A refusal of anything else here — a guard's block on a
command that is no install, the classifier's no, the refusal of
a safety check built into Claude Code, the no of the hook on permission
prompts while the mark stands — ends the task as "A guard's block, with
nobody there" in `build-work` says, since this skill is reached with nobody
there on a task's branch alone. A row in no allowed form whose text does
not say whose decision it was: it becomes `skipped (user)`, named in the
pull request. And a row that reads `skipped (user)`: it is never changed
without them, whatever the caller found. The less committing option is the
one that changes nothing of theirs. Step 8's offer of the mode
is never reached with nobody there:
it stands in a first setup, with them present, and after a merge only where a
person is, and `--auto` is typed by somebody who is there. The third route,
the step after a merge finding classes `empty`
with code in the repository, never arrives with nobody there at all: the mode
refuses to start while a class is `empty`, so a run that gets there has a
person in it.

## Step 1 — Read the current state

Read `docs/agents/checks.md`. List which classes are `empty`. For each, judge from
the repository whether it applies at all:

- **format, lint, types** — apply to any project with source code. Two shapes get
  `skipped`: a language with no type checker at all, and one where the same
  errors are already caught by a tool another class runs. Name the class that
  covers it as the reason.
- **unit** — applies wherever there is logic to test.
- **integration** — needs several parts that talk to each other, or something
  external. A single pure function has nothing to integrate.
- **end-to-end** — needs an interface someone drives: a user interface, a network
  interface, a command-line entry point.
- **secrets** — applies to every repository without exception. Credentials get
  committed by accident everywhere.
- **dependencies** — applies as soon as the project has third-party packages.
- **code-security** — needs a meaningful amount of the project's own code.

**Deciding a class away is a decision — record it as one.** The moment you can
say why a class will find nothing in this project, that class is
`skipped (state):` with the state that keeps it off — no entry point, no
third-party packages, a language without a type checker, the errors already
caught by the tool of another class — and it goes into its Status column in
the table below. `empty` does not record a decision: it means nobody has
looked yet, and every step that asks whether the suite is complete reads that
column and nothing else. Reasoning written into the prose of `checks.md` does
not record it either — that section says what the checks miss, and the review
reads it for exactly that, but nothing reads it to find out whether a class was
settled.

- **Not yet built is not skipped.** A class that applies and has no target yet is
  work outstanding. Skip a class that would find nothing here, never one that is
  merely inconvenient today.
- **A class stays `empty` only where you could not judge it, and then you say
  which one and what would settle it.** That is the exception, not a resting
  place — the top of this file says the suite gets finished. Silence and `empty`
  look the same from outside.
- **`secrets` is never skipped on a run's own judgement.** Credentials get
  committed by accident everywhere, whoever owns the repository, so no state
  of a project or of this machine switches the class off. Only the user can,
  by a decision of theirs, and then the cell reads `skipped (user)` with
  their reason, as at every place below where their decision writes that
  form. Where the tool it needs cannot be installed, the rule on installs in
  step 4 says what follows.

A state that will end is still a state: no third-party packages yet, no
entry point yet. It goes in as `skipped (state)` with that state named, and
`build-work` reads every such cell at the end of its step 4, before the task
is released, against the branch of the task, and calls this skill for the
class once the state has ended. A state of this machine — a runtime that is
missing — is read on the machine, not on the
branch.

**A row whose status carries none of the four forms is decided again, and
its old text is read as a hint and no more.** The guard on the table sends
every such row here — a table in an older form carries `skipped: <reason>`, a
row written by hand a word that does not exist — and what the row becomes is one
of four:

- **Meant as `filled`** — `Filled`, or `filled` in backticks: prove the
  target red as step 5 does, then `filled`.
- **The text names a state of the project or of this machine**: where that
  state still holds, `skipped (state):` with it; where it no longer does,
  fill the class.
- **The text names a decision of the user's** — an install they declined, a
  class they did not want: `skipped (user):` with their reason.
- **The text does not say whose decision it was**: with the user there, ask
  them, in the form of the other questions of this skill — a choice through
  the harness's choice widget, in the user's language, alone in its call,
  every point in a field of its own, and no recommendation. In the header, a
  name for the subject, the check. In the question line: that the check, in
  ordinary words, is switched off, what the table gives as its reason, quoted
  as it stands, and whether they decided that. In the yes, label and line:
  it was their decision, and the check stays off until they change it — the
  row becomes `skipped (user)` with that text as its reason. In the no,
  label and line: it was not theirs, and the run sets the check up unless
  there is nothing in this project for it to check — the row is then decided
  as a judgement of the run, by the paragraph above: `skipped (state)` with
  the state where the class would find nothing here, and filled otherwise.
  With nobody there it becomes `skipped (user):` with the text as it stood,
  and the pull request names the row and says so.

**The cell is machine-read.** One line, plain ASCII, no `|` — the parsers split
the row on it by position. Where the reason needs more than a phrase, the phrase
goes in the cell and the long form under "What these checks do not cover".

## Step 2 — Propose, in plain words

Present what you would do, one point per class, in whole sentences: what it
would catch, which tool you would use, and where that tool lands: in the
project's packages, or, where it is missing on this machine, the command that
installs it, read as the rule on installs in step 4 says, and what that
install brings along of runtimes. Where that rule leaves the command to them,
a `sudo` in it, say that they get the command and why, and not that the run
installs it. How long a check takes to set up is said only where it can change
their answer: where much code stands already in which it will presumably find
much. For the ones that do not apply, say so with the reason.

Never name a class by its label alone. "secrets" means nothing to someone who has
not read the file; "searches the code and the git history for credentials that
were committed by accident" does.

**Their yes to a check is their yes to its tool**, in the project's packages
as on this machine: the point on the check named the tool and where it lands,
so step 4 enters or installs it without asking again. Where they want a
check and not this tool, propose another where one is left; where none is
left, the class becomes `skipped (user):` with their reason.

Ask which to do now: all of them, or some first and the rest after them. The
question is put as text, last in the message that ends the turn, the
proposal above standing before it in that message: one point per class with
what it catches and its tool, and the reasons of the ones that do
not apply, are what the answer is given on, and they do not fit the
harness's choice widget by the bound of the output style of devloop. Where
this skill was called whole for the classes still `empty` — from
`build-work` step 6 after a merge, or from step 4 of the entry point at a
start — that message opens with why the question comes now: after a merge,
that the work is merged but not every check is decided yet, so that comes
first; at a start, that the project is set up but not every check is
decided yet, so that comes first. Where no question is put here, it stands
in the message with which this skill's turn ends, before the merge
handover. "None" is not among the answers, and neither is a class left for
later without a reason. `empty` means nobody decided, and every step that
asks whether the suite is complete reads that word as undecided — the
mode's first precondition, the `check` target, the close of this skill, the
step after a merge, and the start of a session — so an answer that leaves
rows `empty` is asked again at each of them, which is the asking again the
paragraph below names. A class they do not want in this project is a
decision: it goes into the cell as `skipped (user):` with their reason, and
no run changes that row without them. It is not read again after a merge:
`build-work` reads it before a task is released, and only where the reason
says something about the project that can be checked; where that no longer
holds it asks them, and with nobody there the row stays. That
question belongs to a first setup, where what this project's check suite will
be is genuinely theirs to settle.

**A class that is only back because its state has ended is not that
question.** A `skipped (state)` is a judgement already made, with the state
written next to
it — no code yet, no entry point, no third-party dependencies — and a task is
what turns one of those false. Then there is nothing left to weigh: say which
state no longer holds, fill the class, and report it. Asking again hands back a
decision the user already made, with nothing new to make it on. A
`skipped (user)` is the other kind and is never filled that way: the class is
off by their word, and only their yes fills it.

**The reason has to be actually false, not merely older.** "No entry point
exists yet" still holds while the entry point is a stub, and filling a class
against a stub produces a check that proves nothing.

**Everything a class adds stands in the pull request that switches it on,
beside its red proof**: a tool in the project's packages, a tool on the
machine, a test case, a target in the task runner.

## Step 3 — Prefer tools that live inside the project

A tool declared in the project's own manifest travels with the repository and
works for everyone who clones it. A tool installed system-wide does not, and it
changes the user's machine.

This step decides, per class, which tool and where it lands, for the
proposal of step 2. It writes nothing and installs nothing: the answer to
that proposal is the last before the cut of the branch `devloop-checks`,
which is cut once it is given — step 8 asks again, on a branch of its
own — and the manifest line, the
install and the targets are step 4's, on that branch.

This step does not name the check commands to the person as something to
grant: the decision falls in Claude Code's own prompt, which offers to allow
a command permanently, and in auto mode no prompt comes.

## Cut the branch, after the last question and before the first write

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text cut-branch`

Not on the single-class route: there the branch is the caller's,
as the opening says, and this step is skipped — no branch of the name above is
cut, and the one the run was called on is kept. And not on the route from
`--auto`, which runs step 8 alone: that step cuts its own branch, under the
third of the names above.

## Step 4 — Put each class in place: its tool, its target, its findings in stages

First what the class needs standing. A tool inside the project goes into its
manifest here. A tool outside it that is missing on this machine is installed
here, as the rule below says.
The class counts as `filled` only once the tool answers.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-tool`

This is where it matters most: a check class is filled by naming a tool, so
this is the likeliest place in the whole workflow for a wrong path to be typed,
and the class counts as filled only once the tool answers.

A class is filled under its canonical names, and this is where its target is
made: in the task runner `setup-project` created, a thin target calling the
tool with its checking option — the whole target on every row, the per-file
target where the row has one, taking the path as `FILE=<path>` — and the same
for the two fixed targets that belong to a class, `test-one` for unit and
`fmt-write` for format, which stand as failing placeholders until the class
that owns them is filled here. A class with no tool gets no target.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text canonical-targets`

Turning a strict tool on a codebase that has never seen it produces hundreds of
findings at once, and fixing them in one commit makes the change unreviewable.

For each class, every run of a target here and in step 5 with ten minutes on
the call, 600000 milliseconds, as "When a command does not answer" says — a
run that does not finish inside it is not answered, and with nobody there
the task ends and not the run: an issue carrying the command, the message,
the path of the output file where the message names one, and that the call
did not finish inside its ten minutes, labelled `raised-here` and
`needs-human`, recorded as a blocker of the task whose branch this is; the
task put down, the caller takes the next; nothing closed from it, no second
start; the class as it stands:

1. Turn it on and see how many findings there are.
2. Fix what the tool can fix by itself, as its own commit.
3. Park what is left as narrow, commented exceptions, each naming what it defers.
4. Remove the exceptions one rule at a time, in later commits.

Only after the class is green does it become blocking.

Where `.github/workflows/checks.yml` stands — step 8 writes it — and a class
that becomes blocking here needs a tool that exists only outside a project,
enter that tool's installation line for the platform's machine in the
workflow file in the same commit, read as the rule above says. The file runs
`check`, so
the class runs there from this commit on, and without the line it would go
red on a tool that is not there.

## Step 5 — Every target renders a verdict and changes nothing

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text verdict-target`

It looks like protection and is none. Before writing `filled`, prove the target
can fail: break something on purpose, watch it go red, put it back.

**The break of the secrets class stands in an untracked file and never
enters the index.** The scanner ignores the documented example values, so
the break has to be a value that looks like a real key, and such a value in
the index is one commit away from the history the class exists to keep it
out of. So: a new file the tree does not track, the value in it, the target
run, the file deleted — and then the index read: `git status --short` prints
nothing for it and `git ls-files --stage` does not name it, an intent-to-add
entry included, which a `git reset` that fails without saying so leaves
behind. Where the target scans the history alone, so that a file in the
tree cannot turn it red, read whether the tool has a mode over the tree, and
that it scans the history alone stands in the proof line of the pull request
below and is not said; the break goes into no commit either way.

A target that needs an argument fails loudly when it is missing, rather than
quietly doing something else.

**And the red has to come from the broken code.** A target that goes red because
the tool is not installed, or because the command was refused before it ran,
proves nothing about the target — it exits non-zero either way. Read the output
before writing `filled`, and where the command did not run, say so with the
command and the message rather than recording a class as proven.

**The proof is written into the pull request that switches the class on**,
as what was installed is in step 4. One line per class: what was
broken, which target ran, what came back, and that it was put back. That is
step 7's pull request; the caller's where this skill was called for one
class, handed up to it with the class; and step 8's own where a class is
filled there. A row that turns `filled` with no such line in the pull
request that carries it reads as written by something else.

## Step 6 — Record it

`docs/agents/checks.md` is read by shell scripts that split each row on `|` and
go by position. Keep the column count and order exactly as they are — seven
columns, this header, one row per class:

    | Class | Per-file | Whole | Files | Duration | Blocking | Status |
    |---|---|---|---|---|---|---|
    | lint | lint-file | lint | src/**/*.py | <1s | yes | filled |

Both target columns hold bare target names — `lint`, not `make lint` and not
`` `lint` ``. The runner comes from the `runner:` line in the frontmatter. A `-`
means the class cannot work that way.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text status-forms`

Spelled exactly, with nothing else in the cell: the two guards on the table
name a cell in any other form — `Filled`, `filled` in backticks, the
`skipped: <reason>` of an older table — and no commit goes through while one
stands.

- `Status` becomes `filled` only after you ran the target and saw it fail on
  purpose. `skipped (state):` where you have judged that the class finds
  nothing here, with the state that keeps it off; `skipped (user):` where the
  user decided it, with their reason;
  `empty` only where you have not judged it yet. Having reasoned about a
  class is having decided it — never leave the reasoning in prose and the column
  at `empty`. Never guess.
- `Blocking` becomes `yes` only on rows that are `filled`, `no` on a filled
  row that must not block, and `-` on every row that is not filled — the one
  value for such a row, as `setup-project` writes it. A class whose result
  depends on a service you do not control is never blocking — an outage elsewhere
  must not stop work here. Keep it out of `check` and give it its own target.
- `Duration` from the run you just did, roughly.
- Rewrite "What these checks do not cover" from the table you have just written,
  rather than adding to what is there. Lines from an earlier pass describe an
  earlier table. Every line in that section has to be true of the table as it
  now stands, and a class you just filled has no line there at all.

`check` is `setup-project`'s target and this skill's to keep true: it runs the
whole target of every blocking class in sequence, and while any class is still
`empty` it must fail rather than pass, and say the suite is incomplete and
which classes are undecided — the failing line the setup wrote goes only when
no class is `empty` any more.

## Step 7 — Land the check suite on the main branch

Skip this whole step when this skill was called for a single class, from any
of the three things the opening names. That branch belongs to the caller, and
the caller lands it with the rest of its work, as the opening says.

Otherwise the branch cut before Step 4 has to reach the main branch now, before
anything else happens — at a first setup and on the route from the step after
a merge alike, where the tree stood on the main branch and this skill cut its
own branch, as the opening says. Everything from here on reads `checks.md` from the main
branch: the next task cuts its branch from there and would find no check suite
at all. Leaving it unmerged would rest on a run improvising the merge on its
own, which is not something to build on.

**Never merge yourself.** Open a pull request — its body carrying the red
proof of step 5 for every class it switches on, and what was installed, as
step 4 says — and arm the platform to merge it
once the gates pass, then prove the merge where it happens — `gh pr view --json
state,mergedAt`, `MERGED` with a time in it — before anything here stands on it.
A report of success is not evidence, and the git log immediately after arming is
not evidence either: the platform has not merged at that moment, so the log can
only carry it after a fetch, once the platform says it did. **This step does not
wait inside its answer**, because there is a person here: say what is still
outstanding rather than blocking the session. The wait that runs inside one
answer belongs to `build-work` step 6, where nobody is there to say it landed —
and a run that came here for a single class from a build has skipped this step
altogether, by the line at the top of it. Arming is a mutation of its own and
cannot merge:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text arming-command`

`gh pr merge --auto` is not a substitute: the tool drops that flag whenever the
pull request is already mergeable and merges on the spot.

The program reads `mergeStateStatus` once a second and arms in the pass that
reads `BLOCKED`, the state GitHub arms on — it moves within seconds of the
push, and a reading in one call with the arming in the next leaves room for
it to move; its last line says how it ended. `CLEAN`, `HAS_HOOKS` and
`UNSTABLE` mean nothing is outstanding and arming is refused —
but they cannot say whether that is because everything ran or because nothing
has started, and a branch pushed a moment ago is in the second. The program
arms on none of them and asks the branch: the head commit's
`statusCheckRollup` sees Actions check runs and older commit statuses alike,
since `StatusCheckRollupContext` is a union of `CheckRun` and `StatusContext`
(GitHub's live GraphQL schema), where `commits/SHA/check-runs`
sees only the first. The required names come from the two gate queries below —
`required_status_checks.contexts` for classic protection,
`parameters.required_status_checks[].context` for a ruleset — which it runs
itself and prints on its `gate:` lines. A required name with no entry, or an
entry whose `status` is not `COMPLETED`, or a status context still `PENDING`
or `EXPECTED`, means the check has not run yet: not a refusal case, so it
reads on, sixty seconds a call, and arms on the `BLOCKED` it moves to; where
it ends with `not started:`, call it once more, two minutes in all. Only every
required check `COMPLETED` makes this a pull request past its gate, `past its
gate:`. If the two minutes run out, say the gate is there and no check
registered in that time, rather than claiming the pull request is past it.
`UNKNOWN` is a missing answer rather than a state: GitHub computes
mergeability when it is asked for, so the program reads again a few seconds
later and uses that second value instead of making a case out of the first; a
second `UNKNOWN` is not read a third time but goes to the rollup. `BEHIND`
means the branch is behind the base and the required check ran against a state
that is not what would be merged, and the program ends with `behind:` — fetch,
three attempts, by the command under "When the main branch cannot be fetched
or fast-forwarded" above, and where the third fails too, stop as that section
says, opening with that the pull request has to be brought up to the latest
state of the main branch before it can be merged and that this is not possible
just now, nothing armed and no merge handed over; then rebase onto the base
and force-push, which lands nothing anywhere and is not the merge this step
may not perform, and call the program again, whose next reading is `BLOCKED`
with arming accepted.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text empty-read`

The same distinction holds one step earlier: a required name missing from the
rollup is an answer and waiting helps, a rollup query that did not answer is not
and waiting does not, and the program ends with `no answer:` where the second
did not answer either.

A value in none of those groups is put in none of them — the program names it
on a `cannot be placed:` line and arms all the same; name it as it read, say it
cannot be placed, and do not turn it into one of the three cases below.

If arming is refused there are three cases. Two come as the program's own
answer, since it arms on no mergeable value — `no required check:` and `past
its gate:` — and the first as GitHub's, `refused:`, or as `past its gate:`
where a gate stands and auto-merge is off, the program reading no setting.
`gh api repos/OWNER/REPO -q .allow_auto_merge` answers
only the first: auto-merge switched off on the repository, the field false; or
no gate for it to wait on at all; or a gate this pull request is already past,
auto-merge on — the required check green, nothing outstanding, so
GitHub will not arm what it would merge on the spot. The field cannot tell the
last two apart: it reads true in a repository with a required check and in
one without alike. At a first setup the field ordinarily reads false: the
setup asks about auto-merge only where a gate stands already, so a
repository without one arrives here with it off, and step 8 switches it on
where it sets a gate up; nothing here asks them to. That is the first case
only where a gate stands, as the handover has it: where none does, the
program answers `no required check:` at a mergeable value, and the case is
the second, whatever the field reads.
The state comes from `mergeStateStatus`, as the program read it last.
Whether a gate exists takes both `gh api repos/OWNER/REPO/branches/main/protection`
(classic protection; blind to rulesets, needs admin, and a 404 means none only
where the body says "Branch not protected") and `gh api
repos/OWNER/REPO/rules/branches/main` (rulesets; no special rights, blind to
classic protection). The program asks both and prints them on its `gate:`
lines where it reads a mergeable value; where it printed none — at `BLOCKED`,
at a value it cannot place, at a refusal with `BLOCKED` read after it — ask
both here. A gate found by either is a gate; where
neither query answered, say the rights did not allow finding out rather than
naming a case.
Then the handover, and do not go on to the next step on top of an unmerged
suite:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text merge-handover`

**Once the merge is proven, on either way to it: fetch, fast-forward the
local main branch and switch to it, and delete `devloop-checks` locally and,
by the rule below, on the remote** — as `setup-project` step 8 does
after its merge, and step 8 below after each of its own. The fetch is tried
three times, by the command under "When the main branch cannot be fetched or
fast-forwarded" above; where the third attempt fails too, or the
fast-forward fails, stop as that section says, opening with that the merge
has landed on GitHub and nothing is lost, and that only the local main
branch cannot be brought to that state, and build nothing on it — step 8 is
not reached. Everything after
this step then stands on the main branch as freshly fetched, where
step 8 cuts; and a later cut under
this name meets no landed branch, which a squash merge leaves with a commit
of its own and the cut would otherwise switch back to.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text branch-deletion`

**Step 8 follows now, at a first setup and on the route from the step after
a merge alike, once no class is `empty`.** The proven merge is what it
waited for, and nothing else decides it: not auto-merge being off, not the
main branch having no gate, not a record that does not say yes, since those
are what step 8 sets up or asks about; and not what the handover said,
since the handover says nothing of what comes after the merge.

## Step 8 — Offer the unattended mode

Only when no class is `empty` any more. While one is, the mode is unavailable
whatever the user answers, and asking would be a question with one possible
outcome. That is the one condition, and it holds at every first setup once
step 7's merge is proven, since the setup fills no class and this skill
decides every one: the three things below are read, and where they do not
all hold the question is put, with auto-merge off and no gate on the main
branch as much as with them — all but where GitHub offers no protection for
this repository, read before the question below, where the statement stands
in its place.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mode-set-up`

**Read the state before asking; never carry an impression of it.** Whether the
main branch is gated at all — both queries from step 7, since
`branches/main/protection` is blind to rulesets and `rules/branches/main` is
blind to classic protection, and a 404 from the first means none only where the
body says "Branch not protected" — whether that gate binds the account this runs
as, and whether auto-merge is on (`gh api repos/OWNER/REPO -q
.allow_auto_merge`). Binding is read per kind of gate: classic protection in
`.enforce_admins.enabled` together with `gh api repos/OWNER/REPO -q
.permissions.admin`, a ruleset in `gh api repos/OWNER/REPO/rulesets/RULESET_ID -q
.current_user_can_bypass`, with `RULESET_ID` off the rules `rules/branches/main`
returned — `never` binds, anything else does not, `pull_requests_only` included,
since that is a bypass at the merge itself. Reading only the classic field
reports a ruleset gate as missing, because that endpoint 404s where the gate is a
ruleset. A gate binds if either side binds. Protection this account can step over
is not a gate: count it as missing, not as present, and say nothing of it —
the yes of the question below says whether a protection is added. So the
gate binds where a side answered with a gate that binds, whatever the other
did — a ruleset that binds with the classic query unanswered, the case of an
account without admin rights — and it does not bind where none binds and
every query that could show one answered: the reading `build-work` gives
start condition 2 under "Unattended mode" and `libexec/devloop-start-conditions`
reads, through which the guard on the mark reads it, so that this step never
finds the mode not set up where the program finds condition 2 holding. Where
no answer showed a gate that binds and a query that could show one did not
answer — a side's own, the query of a ruleset its rules named, or for a
classic gate without `enforce_admins` the query for `.permissions.admin` —
say the binding could not be determined rather than reporting the gate either
way. Then the record, as the paragraph above reads it. Where the
mode is set up by all three, say that it is and skip the rest of this step.
A gate that is there and binding is not enough for
that: with a record that does not say yes, or with auto-merge off, the
question below is put all the same.

**Refuse to build a gate when no `filled` class is `Blocking: yes`,** and say
why. A required check that runs nothing green-lights everything, so an unattended
run behind it would have nothing whatever between a change and the main branch —
worse than not offering the mode at all.

**Read, before the question, whether GitHub offers the protection on this
repository at all, and ask nothing where it does not.** The query is the
second of the two above, `gh api repos/OWNER/REPO/rules/branches/<main
branch>`, which needs no special rights; what decides is its answer and not
its status alone, since a 403 comes from a GitHub CLI locked out of an
organization too. Three answers. `[]` or a list: the protection is offered,
and the question below is put. HTTP 403 whose body says "Upgrade to GitHub
Pro or make this repository public": no question is put. Say instead that
work without them is not possible in this project, because GitHub offers no
protection of the main branch for this repository; the two things that
change it — making the repository public, or keeping it private on the plan
GitHub names, GitHub Pro where `gh api repos/OWNER/REPO -q .owner.type`
answers `User` and GitHub Team where it answers `Organization`; and that
everything goes on with them as before. Then step 9, as after a no, except
that nothing is written: nothing is set up, no branch is cut and no section
goes into `docs/agents/environment.md`; where `--auto` brought the run
here, back to the place that called, which goes on with them. Nothing is
written since no answer of theirs was given; the record that says no with
the reason that the platform refused the protection, in the paragraph on
the record below, is for the other case, a yes of theirs that has landed
and a protection refused once it is set. Every other
answer — another status, another body, no answer — is a command that did
not answer, as "When a command does not answer" says: name the command and
the message, close nothing, and the question is not put.

**The question, in the form of the other questions of this skill**: a choice
through the harness's choice widget, in the user's language, alone in its
call, every point in a field of its own, and no recommendation. What it
decides: whether work
in this project may run alone at all — a permission for this repository,
which each piece of work is asked separately whether to use, at the end of
its sharpening, `--auto` being that answer given up front. Nothing stands
before the call: what no field carries is not said, since text there can
land in a collapsed note.

**Read before the question whether the repository is public**: `gh repo view
OWNER/REPO --json visibility -q .visibility`, a field `gh repo view --json`
offers beside `isPrivate`, in the manual of gh 2.89.0 and in `gh repo view
--help` of gh 2.96.0. Where the answer is not `public`, in capitals or not,
or where no answer came, the question field carries the line on the cost
below: on a public repository the check runs on GitHub's standard machines
free of charge, on a private one it counts against the free minutes of the
account, GitHub Docs, "About billing for GitHub Actions". Where no answer
came, `shared/command-does-not-answer.md` holds beside it, and the command
and the message stand in the question field under the line on the cost,
since they bear on it.

- **In the header: a name for the subject**, as telling as it can be, of
  twelve characters at most — that it is about work without them.
- **In the question field, each point on a line of its own, and after a
  blank line the question line.**
  - The course and its end: without them devloop builds the planned tasks
    one after the other, GitHub merges each as soon as the checks are green,
    and they see the result only at the end.
  - The cost, only where the reading above leaves it standing: the checks
    spend minutes of their quota on GitHub.
  - Keeping the machine awake: it has to stay awake as long as devloop
    works. On macOS alone, where `uname -s` answers `Darwin`, the same line
    goes on: under which conditions `caffeinate` keeps it awake, as long as
    it runs in a terminal of their own and the laptop stays open, and not
    what does not suffice. The backing: `caffeinate(8)` on that machine
    holds an assertion against idle sleep for as long as the process runs,
    and a closed lid is a different route into sleep. On every other
    system, and where `uname -s` does not answer, the first sentence alone
    and no command, backed or not. It is said here and not made a second
    question of: it is something they do outside the run, and a second
    question beside the real one blurs the real one.
  - The question line: whether devloop may work in this project without
    them.
- **In the yes, label and description: what a yes means.** The label: that
  they allow work without them, in which lies that devloop asks at every idea
  anew whether it is carried out without them, as the paragraph on what the
  question decides says above; no sentence of its own says so, the label
  carrying the point. The description: that devloop sets a check up on
  GitHub and protects the main branch, against their own direct pushes too;
  and that a run then works as long as this window is open. Where the
  protection stands already and binds, the first of the two sentences goes.
- **In the no, label and description: where a no leads.** The label: that
  everything runs with them, in which lies that every task comes to them for
  approval; no sentence of its own for it, for the same reason. The
  description: everything stays as it is; `/devloop:start-work --auto` sets
  it up later, the input named as they type it in Claude Code and never the
  flag alone.

At 80 columns, on macOS and with a private repository whose visibility
answered, these fields fill thirteen lines, inside the bound the output style
of devloop sets; where the command and the message of a visibility that did
not answer stand in the field as well, the fields may pass the bound, and the
question then goes as text at the end of the turn, as the output style says
of a question whose text does not fit. Not
said, in a field or before the call: the steps of a task, the issue for a
task that does not go green, a failed merge ending the run, that the run
does not start again by itself, that the review costs more without them,
that the run stands still until they write, and how `caffeinate` is ended.
Nor is it said that the run takes up the issues it raised against itself,
that there is no ceiling on the number of tasks, that the result reads as
the diff from the starting commit, how the run ends and how a standstill is
seen, or a word against a yes on a first project; that behaviour stands
where it is decided, `build-work` under "Unattended mode" and step 6, and
`plan-work` at the end of Stage 1.

**Two things change what is put.** Where the gate is already there and
binding and the mode is not set up, the question is put all the same, with
the first sentence of its yes gone, since no protection is added. And where
`--auto` brought the run here: with the gate there and binding, the flag is
their yes and the question is not put; with no gate yet it is put all the
same, since it is what says what setting one up costs.

**On a no, nothing is set up**, on the platform or anywhere else, and every
piece of work runs with them. The record below says so, with the reason.
Nothing more is said on the no: that typing `/devloop:start-work --auto`
where a piece of work starts sets the mode up then stands in the no's own
description already.

**On a yes — their answer, or `--auto` where the gate stands — the record
and, where the gate is missing, the workflow file land together in one pull
request, and after it the gate, in the order below.**

**The record of the answer about the mode.** A section of its own in
`docs/agents/environment.md`, one key
and one value per line, spelled exactly, ASCII only, so that a later run
reads the start of a line and not a sentence every run words differently:

    ## Unattended mode

    unattended-mode: no
    unattended-reason: <one line>
    unattended-answered: YYYY-MM-DD

`unattended-mode` is `yes` where they said yes to the question, or typed the
flag with the gate standing; `no` otherwise,
and then `unattended-reason` says in one line that they said no to work
running alone here, or that the
platform refused the protection once it was set, after their yes, or that the
checks do not pass on the platform, the workflow on the main branch red
from the code, which are no answer of theirs; the reading ahead of the
question, at which GitHub offers no protection, gives no answer and writes
no record, as that paragraph says. Under a yes there is no reason line.
`unattended-answered` is the date. The
record is written only where its answer changed or no record stood:
a no over a no leaves the file alone, and no pull request is opened for a
date. Where the file still carries the answer as a sentence rather than as
this section, that sentence goes with the first writing of the section.
What is recorded is that the mode is set up in this
repository, or that it is not — a permission, which the question at the end of
each sharpening presupposes and reads. It is not an answer for any piece of
work, and no stage reads it as one.

That section and the workflow file below are written with the editing tool,
by the rule the build carries for every file whose content is text about
commands:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text editing-tool`

**What this step writes lands through a branch of its own**,
`devloop-unattended`, the third of the fixed names under "Cut the branch"
above. After this step's last question and before its first write: cut the
branch by the cases there, which fetch, switch to the main branch and
fast-forward it before a fresh cut — step 7 has done so where it ran before
this step, and reached alone through `--auto` this step stands wherever the
run stood when the flag was typed. One pull
request, and a further one only where the order below names one of its own,
each landed the way step 7
lands one: armed where a gate stands, and handed to them to merge where none
does yet, since they are here, in the text step 7 hands a merge over with.
After every merge that is proven: fetch — three attempts, by the command
under "When the main branch cannot be fetched or fast-forwarded" above —
fast-forward the main branch and switch to it, as step 7 does, delete the
branch locally and, by the rule of step 7, on the remote, and only
then cut it again for the next pull request. Where the fetch fails on its
third attempt, or the fast-forward fails, stop as that section says, opening
with that the merge has landed on GitHub and nothing is lost, and that only
the local main branch cannot be brought to that state; nothing more is cut.

**Setting the gate up, in this order. Do not collapse it.**

1. Write `.github/workflows/checks.yml`. It installs before it checks: first
   the project's own dependencies, then every tool a blocking check needs
   that exists only outside a project, each with its vendor's installation
   line for the platform's machine, read as the rule on installs in step 4
   says. Then
   it runs `check` and nothing else, the target that runs every blocking
   class and that this skill keeps true, so that a class that becomes
   blocking later runs on the platform too. Land it on the main branch the
   ordinary way, through a pull request.
2. Wait until it has run there and gone green. A required check that has never
   reported leaves every later pull request waiting on something that will never
   arrive. A red that comes of a tool missing on the platform's machine is
   the workflow file being wrong and not the suite: correct the file, land
   it and wait again, as step 5 does not take a red that did not come from
   the code. Only a red from the code itself is the answer, and it is no
   answer of theirs: say what failed, and that once the checks pass on
   GitHub they can set the mode up by typing `/devloop:start-work --auto`,
   the input named as they type it in Claude Code and never the flag alone.
   The record of the answer then says that the mode is not set up, with
   that red as its reason: the yes has landed by now, so the change goes
   through a pull request of its own, as after a refused protection. The
   workflow file stays, since `--auto` needs it once the code is green.
3. Only then auto-merge, and the protection after it. Switch auto-merge on
   where it is off and read it back, `gh api repos/OWNER/REPO -q
   .allow_auto_merge`: a PATCH on it can answer `false` with exit 0, so the
   answer of the PATCH is not the state. Where it reads `false`, no
   protection is set, and it goes on as at a refused protection below, that
   reading as the reason. Where it reads `true`, set the protection,
   requiring that check, with `enforce_admins` on.

Where the gate was there and binding already, none of the three is done:
auto-merge is switched on where it is off, before the pull request above is
armed, since arming needs it, and read back the same way; where it reads
`false`, it goes on as at a refused protection below, that reading as the
reason.

**Never do this while a pull request is open.** A required check added underneath
an open one blocks it — the workflow never ran for that branch, so its result
never comes. Say so, merge what is open first, and come back to this.

**If the protection is refused,** say why in plain words — a private repository
on a plan that does not allow it is the usual reason — and say what would change
it, a public repository or a different plan. Offer to take the workflow file back
out, since it was added only for this. The attended mode is untouched and carries
on either way. The record of the answer then says that the mode is not set
up, with that refusal as its reason; it is no answer of theirs, so what is
said beside it is what would change it, and not that the flag sets it up.

## Step 9 — Close

Say how many classes are `filled`, how many `skipped` and why, and how many are
still `empty`.

Then say what happens next and do it, without asking first. More classes while
any is still `empty`: that is the rest of the answer given in step 2, not a
second question. Otherwise it depends on the route in: reached for a single
class, back to the caller and its task; reached from `--auto` for step 8
alone, back to the place that called, with the tree on the main branch as
freshly fetched — on a yes that place reads the conditions again and goes
alone, on a no it goes on with them; reached from the step
after a merge, back to that step's own next, the query in `build-work` step 7;
at a first setup, the first piece of work — where they have already said what
they want built, say the suite is done and carry straight on into planning it,
where they have not, ask what to build, the one real question here, and either
way the next stage is `plan-work`, never the entry point they came from. Say
what the state means either way — a class still saying `empty` is a record
that nobody decided yet, and the unattended mode stays unavailable until none
are.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
