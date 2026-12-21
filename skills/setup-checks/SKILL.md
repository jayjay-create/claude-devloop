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

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rules-in-context`

Turn every class in `docs/agents/checks.md` that still reads `empty` into `filled`
or into one of the two forms of `skipped`: `skipped (state):` with the state of the
project or of this machine that keeps the class off, or `skipped (user):` with the
person's own reason. Filling all nine is not the goal: a class that finds nothing
here costs time at every run, and `skipped` with its reason is a finished answer. A
state is read again before every task is released, a decision of theirs stands until
they change it.

**This skill works on the branch that is checked out, cuts none and lands nothing.**
Four ways lead here:

- **From `setup-project`**, in a project with code: every class that is `empty`.
- **From a build, for every class**, in the first task that brings code into a
  project set up without any, before its review.
- **For a single class**, on the branch of the work that called: that class alone is
  filled or its cell written, and the others stay untouched. A finding that names no
  class goes to the class whose row it concerns, and otherwise to the line `runner:`
  or the section on what the checks do not cover.
- **Typed by the person**: on a branch that is not the main branch the classes are
  decided there and land with it. On the main branch nothing is begun here: run
  `setup-project` for its section on where only the checks are open.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

## With nobody there

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

Only a build reaches this skill with nobody there, on the branch of a task:

- **The proposal of step 2** is not put. The run sets up what the spec of the task
  names, and where it names nothing what it would have proposed. The pull request
  names every class with its tool or its reason.
- **An install that does not go through** goes as the rule on installs in step 4
  says. Where it is the tool of `secrets`, the last message says: that the check for
  credentials committed by accident cannot be set up without them, and in plain words
  what is in the way; that the run never switches this check off by itself, and so
  writes an issue with the reason and goes on with the other tasks; how they install
  the tool, step by step, a terminal window of their own, the command with what it
  asks, `/devloop:start-work` typed in Claude Code; and that the run then closes the
  issue, sets the check up and goes on with the task, the command standing in the
  issue as well.
- **A refusal of anything else** goes as "A guard's block, with nobody there" in
  `build-work` says. A red nobody has seen, step 5, is something missing.
- **A run of a target that does not finish in its ten minutes** ends the task and not
  the run, by "With nobody there" in `build-work`. The class stays as it stands.
- **A row in none of the four forms that does not say whose decision it was** becomes
  `skipped (user)`, and the pull request names it.
- **A row that reads `skipped (user)`** is changed by nobody but them.

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## Step 1 — Judge every class that is `empty`

- **format, lint, types** apply to every project with source code. A language without
  a type checker, or one whose errors the tool of another class catches already, is a
  state to skip on: name that class.
- **unit** applies wherever there is logic to test.
- **integration** needs several parts that talk to each other, or something external.
- **end-to-end** needs an interface someone drives: pages, a network interface, a
  command line.
- **secrets** applies to every repository.
- **dependencies** applies as soon as there are packages of third parties.
- **code-security** needs a meaningful amount of the project's own code.

What the reading gives goes into the `Status` column, the one place that is read for
whether a class is settled, and never into prose alone:

- **A class that would find nothing here is `skipped (state)`**, also over a state that
  will end: no entry point yet, no packages of third parties yet. `build-work` reads
  every such cell before it releases a task and calls this skill once the state has
  ended. One that is merely inconvenient today is not skipped, and one that applies and
  has no target yet is work to do.
- **`secrets` is never skipped by a run.** No state switches it off, only a decision of
  theirs, `skipped (user)`.
- **A class stays `empty` only where it cannot be judged.** Then say which, and what
  would settle it: `check` is red over it, and nothing lands until it is decided.

**A row in none of the four forms is decided again**, `skipped: <reason>` of an older
table say, its text read as a hint:

- Meant as `filled`: prove its target red, as step 5 does.
- It names a state: `skipped (state)` where that still holds, and otherwise the class
  is filled.
- It names a decision of theirs: `skipped (user)` with their reason.
- It does not say whose decision it was: ask, through the harness's choice widget,
  alone in its call, every point in a field of its own and no recommendation.
  - **In the header**: the check.
  - **In the question line**: that the check, in ordinary words, is switched off, the
    reason the table gives, quoted as it stands, and whether they decided that.
  - **In the yes, label and line**: it was their decision, and the check stays off
    until they change it. The row becomes `skipped (user)` with that text.
  - **In the no, label and line**: it was not theirs, and the run sets the check up
    unless there is nothing here for it to check. The row is then judged as above.

## Step 2 — Propose, in plain words

**The question is put only with them there, and only where the checks have not been
named to them yet**: their yes to a spec that names the checks and their tools is given
already. It is text, last in the message that ends the turn, and that message carries,
in this order:

1. Why it comes now: in a project that is set up already, that not every check is
   decided yet, so that comes first; called by a build, that the task has brought the
   first code; in a first setup nothing.
2. A point for each class, in whole sentences and never by its label alone: what it
   would catch, "searches the code and the git history for credentials that were
   committed by accident" say, which tool, and where that lands: in the packages of the
   project, or by which command on this machine, with the runtimes it brings along.
   Where the rule on installs leaves the command to them, that they get it, and why. How
   long the setting up takes stands there only where much code stands already in which
   the check will find much.
3. The classes that do not apply, each with its reason.
4. Whether they are to be set up so, and that they simply name one they do not want.

**Their yes to a check is their yes to its tool.** Where they want the check and not the
tool, propose another; where none is left, or where they do not want the check, the
class becomes `skipped (user)` with their reason. Nothing is left for later: `check` is
red while a class is `empty`.

**A class that is back because its state has ended is not asked about**: say which state
no longer holds, fill the class and report it. The state has to have ended and not
merely aged: an entry point that is a stub has ended nothing. A `skipped (user)` is
filled on their yes alone.

## Step 3 — Prefer tools that live inside the project

A tool in the project's own manifest travels with the repository and works for whoever
clones it. One installed on the machine does neither. This step decides, for the
proposal, and writes and installs nothing.

## Step 4 — Put each class in place

A tool inside the project goes into its manifest. One outside it that this machine lacks
is installed:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-tool`

Then the class gets its target in the task runner, a thin one that calls the tool with
its checking option:

The names are the same in every project, and a class is filled under them and no
others. A class without a tool gets no target.

| Class | Per-file target | Whole target |
|---|---|---|
| format | `fmt-file` | `fmt` |
| lint | `lint-file` | `lint` |
| types | — | `types` |
| unit | `test-file` | `test-unit` |
| integration | — | `test-integration` |
| end-to-end | — | `test-e2e` |
| secrets | — | `scan-secrets` |
| dependencies | — | `scan-deps` |
| code-security | — | `scan-code` |

A per-file target takes the path as `FILE=<path>`. **A target of this table renders a
verdict and changes nothing**: formatting runs with `--check` or its equal, and the
form that rewrites is `fmt-write`, which stands in no row and is called by no hook.
Beside them stand `check`, every blocking class in sequence; `test-one NAME=<name>`,
one test by name; and `services-up`.

`test-one` and `fmt-write` stand there as placeholders that fail, until unit and format
are filled. Every run of a target here and in step 5 gets ten minutes on its call. For
each class:

1. Turn it on and see how much it finds.
2. Have the tool repair what it can by itself, as a commit of its own.
3. Park the rest as narrow, commented exceptions, each naming what it defers, and take
   them out one rule at a time in later commits.
4. Only once the class is green does it become blocking.

Where `.github/workflows/checks.yml` stands, a class that blocks runs on GitHub from this
commit on. The same commit enters there, with the editing tool, what the class needs: the
install of the project's own dependencies where it is missing, and for a tool that lives
outside a project its vendor's line for GitHub's machine, one whose absence would only
skip tests among them.

## Step 5 — See every target go red

**Before a class reads `filled`, break something it has to catch, see its target go red,
and take the break back**, those lines alone, by an edit. The red has to come from the
broken code: read the output, since a tool that is not installed or a call that was
refused ends red as well. A target that needs an argument fails loudly without it.

**The break of `secrets` never enters the index**, from where it is one commit away from
the history. It is a new file git does not track, with a value that looks like a real key,
since the scanner passes over the documented examples. After the run the file is deleted,
and neither `git status --short` nor `git ls-files --stage` names it. Where the target
scans the history alone, use the mode of the tool that reads the tree, and say in the line
below that it scans the history alone.

**One line for each class goes into the pull request that switches it on**: what was
broken, which target ran, what came back, that it was taken back, and what the class added
to the project or this machine. Where another skill called, the lines are handed up to it.

## Step 6 — Record it

Shell scripts split the rows of `docs/agents/checks.md` by position. Seven columns, this
header, one line for each class, plain ASCII and no `|` in a cell:

    | Class | Per-file | Whole | Files | Duration | Blocking | Status |
    |---|---|---|---|---|---|---|
    | lint | lint-file | lint | src/**/*.py | <1s | yes | filled |

- The two target columns hold bare names, `lint` and not `make lint`, since the runner
  comes from the line `runner:`. `-` means that the class has no such target.
- `Files`: glob patterns with commas between them, `-` for everything.
- `Duration`: from the run just made, roughly.
- `Blocking`: `yes` or `no` on a row that is `filled`, `-` on every other. A class whose
  result depends on a service you do not control is never blocking.
- `Status`: a status is `filled`, `empty`, `skipped (state): <the state that keeps the
  class off>` or `skipped (user): <the user's reason>`, spelled exactly. A reason that
  needs more than a phrase stands at length in the section below the table.
- "What these checks do not cover" is written anew from the table as it stands now, and a
  class that is filled has no line there.

After every write and before its commit run
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-check-table`: it names every cell in none of the four
forms, which step 1 then decides, and otherwise prints nothing. The target `check` reads
this table and is not edited.

## Step 7 — Close

Called by another skill, say nothing to the person and go back to it, with what was filled
and what was skipped, each with its reason. Called alone, say how many classes are filled
and how many skipped, and why, in ordinary words, and that the checks stand on this branch
and land with its pull request. A class that could not be decided is named either way, with
what would settle it.
