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
filled without that question — for a single class, with nobody there, or
where the spec of the task has named the checks — gets the tool it needs as
the rule on installs in step 4 says.

**This skill decides every class that is `empty`, on the branch it is called
on, and lands nothing where another skill called it.** Four ways lead here:

- **From the setup of a project with code**, step 8 of `setup-project`, on
  its branch: every class is `empty`, all are decided here, and the setup
  lands them with the rest.
- **From a build, for every class**, in the first task that brings code into
  a project set up without any: on the task's branch and before its review,
  with the person there or with nobody. The build lands them with the task.
- **For a single class**, on the branch of the work that called: fill that
  one class or write its cell, and leave the others untouched. Three things
  call it that way. A build whose task created the target. Step 4 of a
  build: for a finding of the review about the table, for a state that has
  ended, or for what the user answered there about a class they had switched
  off — for the class it names, for the class whose row it concerns where it
  names none, and otherwise for the table, its `runner:` line or its section
  on what the checks do not cover. And any skill the turn-end hook sent here
  on its branch, for the row of the table it named.
- **Alone**, typed by the person or called by the entry point, where a
  project with code still carries a class `empty`. On a branch that is not
  the main branch the classes are decided there, and that branch's own pull
  request lands them. Only with the main branch checked out does this skill
  cut a branch of its own and land it, in step 7; where the main branch holds
  no code, the code standing on a branch of the person's, nothing is decided:
  say that the checks are decided on the branch that carries the code, and
  stop.

On the first three the branch is the caller's: stay on it rather than
cutting one, and skip step 7.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## With nobody there

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

This skill is reached with nobody there from a build alone, on the branch of
a task, for every class or for a single one. Step 7 is never reached that
way, so nothing of this skill's waits on a merge with nobody to say it has
landed. What would have been a question goes like this:

- **The proposal of step 2** is not put: the run sets up what it would have
  proposed, and the pull request names every class with its tool or its
  reason.
- **An install that does not go through** goes as the rule on installs in
  step 4 says. Where that is the tool of `secrets`, the run says, for the
  person who comes back: that the check for credentials committed by
  accident cannot be set up without them; in plain words what is in the way;
  that this check is never switched off by the run on its own, which is why
  the run writes an issue with the reason and goes on with the other tasks;
  how they install the tool themselves, step by step, by "Where the person
  types a command devloop hands them" above, in three steps: a terminal
  window of their own opened; the install command typed there, with what it
  asks where it asks — a password —, in doubt what it may ask;
  `/devloop:start-work` typed here in Claude Code; that the run then closes
  the issue, sets the check up and goes on with the task; and that the
  command stands in the issue as well.
- **A refusal of anything else** goes as "A guard's block, with nobody
  there" in `build-work` says: it ends the task where something is missing
  without the call, the red proof of a class counting as such, and where
  nothing is the work goes on and the pull request names it.
- **A row in no allowed form whose text does not say whose decision it
  was** becomes `skipped (user)`, named in the pull request.
- **A row that reads `skipped (user)`** is never changed without them,
  whatever the caller found. The less committing option is the one that
  changes nothing of theirs.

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
  place: `check` is red over an `empty` class in a project with code, so
  nothing lands until it is decided. Silence and `empty` look the same from
  outside.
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
its old text is read as a hint and no more.** The turn-end hook names every
such row and sends it here — a table in an older form carries `skipped: <reason>`, a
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
  them — a choice through the harness's choice widget, in the user's
  language, alone in its call, every point in a field of its own, and no
  recommendation. In the header, a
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

**The question is put only with the person there, and only where the checks
have not been named to them yet.** Where the spec of the task names the
checks and their tools, their yes to them is given already, and nothing is
asked. With nobody there the run sets up what it would propose, as "With
nobody there" above says.

Where it is put, it is put as text, last in the message that ends the turn,
the proposal above standing before it in that message: one point per class
with what it catches and its tool, and the reasons of the ones that do not
apply, are what the answer is given on, and they do not fit the harness's
choice widget by the bound of the output style of devloop. It asks whether
to set them up so, and which of them they do not want. That message opens
with why the question comes now: called alone, that the project is set up
but not every check is decided yet, so that comes first; called by a build,
that the task has brought the first code into the project, so its checks are
set up before it is reviewed; called by the setup, nothing, the setup's
first question having said it.

There is no "some now and the rest later": `check` is red while a class is
`empty`, so every class is decided now. A class they do not want in this
project is a decision: it goes into the cell as `skipped (user):` with their
reason, and no run changes that row without them. `build-work` reads it
before a task is released, and only where the reason says something about
the project that can be checked; where that no longer holds it asks them,
and with nobody there the row stays.

**A class that is only back because its state has ended is not that
question.** A `skipped (state)` is a judgement already made, with the state
written next to
it — no entry point yet, no third-party dependencies — and a task is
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
proposal of step 2. It writes nothing and installs nothing: the manifest
line, the install and the targets are step 4's, after the answer to that
proposal.

This step does not name the check commands to the person as something to
grant: the decision falls in Claude Code's own prompt, which offers to allow
a command permanently, and in auto mode no prompt comes.

## Cut the branch, after the last question and before the first write

Only where this skill was called alone with the main branch checked out, as
the opening says, under the second of the names below. Everywhere else the
branch is the caller's or the person's, and this step is skipped.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text cut-branch`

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

Where `.github/workflows/checks.yml` stands — the setup writes it — it runs
`check`, so a class that becomes blocking here runs on GitHub from this
commit on. Enter into that file in the same commit, with the editing tool
and never from the shell, what the class needs there: the installation of
the project's own dependencies where the file does not carry it yet, and for
a tool that exists only outside a project its installation line for GitHub's
machine, read as the rule above says. A tool whose absence would only skip
tests is among them: a check that skips is green over what it did not run.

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
the caller's pull request where another skill called, handed up to it with
the classes, and step 7's where this skill lands a branch of its own. A row
that turns `filled` with no such line in the pull request that carries it
reads as written by something else.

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

Spelled exactly, with nothing else in the cell. After every write to the
table and before its commit, run
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-check-table`: it names every cell in
no allowed form — `Filled`, `filled` in backticks, the `skipped: <reason>` of
an older table — and prints nothing otherwise, and a cell it names is decided
again by the paragraph in step 1 before the commit. The turn-end hook names
such a cell as well, but a commit does not fail on it.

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
  must not stop work here — and its `no` keeps it out of `check`.
- `Duration` from the run you just did, roughly.
- Rewrite "What these checks do not cover" from the table you have just written,
  rather than adding to what is there. Lines from an earlier pass describe an
  earlier table. Every line in that section has to be true of the table as it
  now stands, and a class you just filled has no line there at all.

`check` is `setup-project`'s target and is not edited here: it reads this
table, runs the whole target of every row that is `filled` and `Blocking:
yes`, and is red while a class is `empty` in a project with code.

## Step 7 — Land the suite, where this skill cut its own branch

Skip this step wherever another skill called, and wherever this skill was
called alone on a branch that is not the main branch. It runs in the one
case in which this skill cut `devloop-checks`, and that branch has to reach
the main branch before anything else happens: everything from here on reads
`checks.md` from there. It lands the way the setup lands its branch, the
body of its pull request carrying the red proof of step 5 for every class it
switches on, and what was installed, as step 4 says.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text land-setup`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text wait-for-merge`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rerun-once`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text merge-handover`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text branch-deletion`

## Step 8 — Close

Called by another skill, go back to it and say nothing to the person: the
setup goes on with its step 9, a build with its review, and what was filled
and what was skipped, each with its reason, is handed up for the caller's
pull request and its close. Called alone, say how many classes are `filled`
and how many `skipped`, and why, in ordinary words; on a branch that is not
the main branch, also that the checks stand on this branch and land with its
pull request; and after step 7, once the merge is proven, go back to the
entry point where it called. A class this run could not decide is named
either way, with what would settle it: `check` stays red over it.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
