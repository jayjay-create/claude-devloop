---
name: build-work
description: Build the open tasks and merge them
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Build the open tasks

**If `[shell command execution disabled by policy]` stands anywhere in this
file, stop before anything else.** The rules this skill shares with the others
are inserted when it loads, and that text standing where a rule should be means
they were not. Tell the user, in the language they write in, three things: that
this workflow cannot work right now because its shared rules were not loaded;
that the cause is the setting `disableSkillShellExecution`, which switches off
the commands in skills; and that it stops here rather than carrying on without
those rules. Then do nothing else.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rules-in-context`

**One task at a time.** Two builds share the working directory, and one switches
the branch under the other. Agents run side by side for drafting and reviewing
alone.

Read `docs/agents/checks.md` and `docs/agents/issue-tracker.md` first.

**Steps 1 to 7 run in this order for every task, and none of them falls away**, but
for step 5 where nobody is there. Between them the run stops only where a step asks
something: no summary, and no waiting for a word to go on.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

## With nobody there

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

Every place in this skill that says "with nobody there" goes by the mark and not
by the conversation. The build subagent works in the same directory and reads the
same mark.

The stages and the checks are the same as with them there. What differs:

- **The green checks stand in for the answer to step 5.** The run builds the open
  tasks of the spec until step 2 hands out none, and passes over a task an issue
  of theirs blocks.
- **A choice inside a task that the spec did not make** goes as the rule on
  findings says of a finding with several solutions: the run takes the one that
  is most easily taken back, and names it in the pull request and in the last
  message.
- **A task that cannot be finished without them is put down**: an issue says why,
  carries `raised-here` and `needs-human` and is recorded as a blocker of the
  task, and the run goes back to step 2, which passes over a blocked task. Where
  the build subagent meets the reason, it raises the issue itself, and the main
  run raises no second.
- **A run of the checks that does not finish inside its ten minutes puts the task
  down.** The issue carries the command, the message, the path of the output file
  where one is named, and that the call did not finish in time. Nothing is
  concluded from the run.
- **A stop with the reason named ends the run, and the mark goes with it**, as
  "How the mark goes" says. That holds for every such stop in this file. What
  stops `setup-checks` on the branch of a task ends that task alone.

The run ends at the finishing sentence, which stands only where it is wholly
true, at a stop with the reason named, at the standstill of step 6, and where
they take over or say to stop. The mark goes at each of them and at none before.
The last message then names once every `skipped (user)` row whose reason step 4
found no longer holding, with the reason and what holds now.

## Going on alone

**This is read before step 1.** Where the mark names this session, the planning
went alone already, and nothing is read; nor where the planning of this session
went on with them because something stayed in the way. Otherwise the run starts
here, on a ready task, an issue they said to change or a pull request of its
own, and no question of theirs is left:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text go-alone`

## How the mark goes

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark-deletion`

## A guard's block, with nobody there

**After a refusal, by "When a command does not answer", the first question is
whether anything is missing without that call: from the change, its tests, its
review or its merge.** It is asked in either mode, in the main run and in every
subagent, of what is still missing once the run has done what the message of a
guard asks. The refusal itself stands: only a word of theirs lifts it.

- **Nothing is missing**: the work goes on. With nobody there the call as it was
  made, the message and what it was for stand in the pull request of the task,
  or in the issue that puts the task down where it gets none, and not in the last
  message. With them there one sentence says it in the next message that ends a
  turn.
- **Something is missing, with them there**: hand the refusal over, the call as it
  ran, the message, and why you hold it to be wrong where you do. Where they lift
  it, this goes on as soon as they say whether they do the act or the run does.
  Where they let it stand, say what that costs the task.
- **Something is missing, with nobody there**: put the task down, with the call,
  the message and what is missing in the issue. Where raising the issue or
  recording it as the blocker is itself refused, stop with the reason named, since
  step 2 would hand the same task out again.

**A subagent of the build** goes on where nothing is missing and names the refusal
in its report. Where something is, it stops with the task. With nobody there it
raises the issue, records it as the blocker and names both. With them there it
raises none: its report gives the whole call word for word, the message and what
is missing, and the main run asks. **An agent of the review** raises no issue in
either mode: its report names the refusal and whether it read its lens to the end,
and the main run decides, once where several met the same one.

**Where no task is in hand** — in step 1, at the queries of steps 2 and 7, after a
proven merge, at the deletion of the mark — the question is whether anything the
run does afterwards builds on the call. Where something does, a task issue left
open over its merge say, it stops with the reason named. Where nothing does, it
goes on and names the call and the message in the last message, with them there
in the next that ends a turn.

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## What holds in every step

**A statement about the repository or the platform rests on a command of this
turn**: which task is next, which blockers are open, whether something merged,
whether a branch is protected. What was read an hour ago may have changed since,
by somebody else or by this run. Before something is called missing it is
searched for, since that sets them to work.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text seam-and-condition`

**The nine classes** are format, lint, types, unit, integration, end-to-end,
secrets, dependencies, code-security. What varies per project is which are
`filled`, which are `skipped` with a reason, and which are still `empty`.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text editing-tool`

## Step 1 — Check the base

**First read whose the open changes in the tree are**, `git branch
--show-current` and `git status --short`. On a branch `task-N-…` whose task has
not landed they are the unfinished work of that task: commit them there as they
stand. Where that task is built now, its branch is gone on with, rebased onto the
main branch, and every condition is proven anew; otherwise it waits for its task.
Anywhere else they are the person's: they stay in the tree as they are and go
into no commit of a task.

**Then bring the local main branch to GitHub's state.** Fetch, three attempts, and
compare, `git rev-list --left-right --count origin/main...main`, which prints how
far behind and how far ahead it is:

- Behind alone: fast-forward it and say nothing of it.
- Behind and ahead: the case "Commits of their own on the main branch" of the
  section above.
- Ahead alone: with them there say that their main branch carries commits GitHub
  does not have, and what would clear it, and stop until they say that the two
  agree. With nobody there it goes as the case before: their commits onto
  `my-commits`, the main branch to GitHub's state, and on.
- Where the fetch fails three times, or the fast-forward on what only they can
  clear, stop as that section says, opening with that the local main branch
  cannot be brought to the state GitHub holds and that nothing is begun here for
  that.

**Then run the checks on that base, before anything is cut.** Without it a red
check at the end does not say whether the task broke it. Where the run does not
finish inside its ten minutes, stop with the reason named: no task begins on a
base that could not be read.

**On a red base no task is begun.** Say which classes are red. A failure in the
unit, integration or end-to-end class goes to `diagnose-bug`; the other six name
their cause and are fixed directly. The commits since the last green run are the
first suspects. With nobody there the repair goes inside the task's own branch,
where the review reads it, and the pull request names it. With them there say
what it is and let them choose, with what each answer costs:

- **Undo the change that broke it**, with a revert commit: nothing is lost, and the
  base is green again.
- **Repair it inside the task's own branch**: it goes through review and merge like
  anything else, but the base stays red until then, and the diff of the task
  carries a change that has nothing to do with it.
- **Leave it to them**, and pick the task up once they say it is done.

## Step 2 — Pick the next task

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-issues-read`

Run the readiness query from `docs/agents/issue-tracker.md`. Ready means open, no
open blocker, **and no open pull request that closes it**: such a task is built
and waits to land, which the query says per task. Where it was the only one, say
that the spec waits for that merge, and which pull request it is. A query that did
not answer has not said that nothing is ready.

**Take the task that unblocks the most others, and on a tie the lowest issue
number**, in either mode, without asking and without saying which. Being wrong
costs the wait of one build, and they cannot rank tasks whose code they have not
seen. Where none is ready, say which task blocks which, and stop.

**A run builds the tasks of the spec and nothing else, and ends when none is
ready.** Those a review of this run put under the spec are among them. An issue
under no spec stays as it stands, and nothing is said of it here: the next start
asks about it or offers it.

**The one exception is an issue the person answered with changing it at the
start.** It is built before every other task, and stands in for the spec and the
task in step 3 and in the review. Where it is the blocker of a task, that task is
what is built, with the change in it, and its pull request closes both.

## Step 3 — Build it

Hand the task to a subagent with a fresh context. It reads this file nowhere, so
its prompt carries the task issue, the spec, the paths of the control documents,
the branch where one stands for the task already, the open changes step 1 found to
be the person's, where the mark stands, and these rules:

- what a refusal is and what of the call may still run, by "When a command does
  not answer", and what follows one, the question and the paragraph on a subagent
  of the build under "A guard's block, with nobody there";
- that every install and every run of the checks gets ten minutes, and what
  follows where one does not finish, by "With nobody there";
- that it changes no check target, neither in the table nor in what runs the
  targets, and names a needed change in its report, by the rule below this list;
- that a file whose content is text about commands is written with the editing
  tool, by the rule above step 1;
- that what it writes on GitHub or commits is English and names neither the home
  directory, the user name on this machine nor the machine's name, the home
  directory standing as `~` also in a call or a message given word for word; and
  that a body goes into a file and that file through the program before `gh` reads
  it, in one line: `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-body <file>`, then `&&`,
  then the `gh` call with `--body-file <file>`;
- the rule on installs, which it reads itself:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-tool-command`

The subagent:

1. Cuts a branch `task-N-…` from the current main branch, N the number of the
   task, or goes on with the one that stands for it. What is the person's goes
   into no commit. Before it writes any code it reads `docs/agents/standards.md`
   there and keeps to its rules. Where one contradicts the task or its spec, it
   builds what the task says and names the rule in its report; the review settles
   which gives way. Where the file is missing, it builds without it.
2. Works test-first at the seams the spec placed and at no others, one slice at a
   time: the failing test, then just enough code to pass it.
3. Proves every condition the task names, as the section below says: the check
   that guards it is seen red with the condition broken. A condition whose red
   nobody has seen is reported as unproven.
4. Repairs causes and not symptoms. A red check in the unit, integration or
   end-to-end class that is not the failing test of point 2 goes to
   `diagnose-bug`; the other six name their cause and are repaired directly.
5. Commits changes of behaviour apart from mechanical ones.
6. Runs everything `checks.md` lists before it reports done.
7. Installs a tool the task needs and this machine does not have, by the rule on
   installs.
8. Writes into `docs/agents/environment.md`, on this branch, what changed about
   running the project here: a dependency, a command, a service that has to be up,
   a setting. After the merge that file says what to pull.
9. Names in its report what it found beside the task, harm in code already there
   say, and repairs nothing outside it; and every choice the spec did not make,
   with nobody there with the solution it took, the one most easily taken back,
   with them there as the question the main run asks.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-tool`

Refactoring is not part of this loop. It belongs to the review.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text checks-owner`

**The call to `setup-checks` is the main run's**, on the branch of the task and
before step 4 reads the diff: for the class whose target the report says needs a
change, and, where the branch carries code while a class in
`docs/agents/checks.md` reads `empty`, for all of those, in either mode. The second
is the first task that brings code into a project set up without any.

### Proving a check guards its condition

**Break the condition, see the check go red, take the break back.** Taken back are
the broken lines alone, by an edit and not with `git reset` or `git checkout`,
which take uncommitted work with them, and `git diff` then shows nothing of the
break. Reading the check and judging that it covers the condition is no proof, and
neither is coverage, which says that a line ran and not that anything was asserted
on it. The proof is per condition: a check that guards two needs two reds, each
with its own condition broken.

- **The check is written in this task**: its red is the failing test of point 2,
  read for its cause. An import error, a missing fixture, a syntax error or a
  refused command is no red of the condition. A check that is green before the
  code exists is wrong itself.
- **A check that stood before covers the condition**: break the condition in the
  code, run that check alone, read the red, take the break back.
- **The condition cannot be checked at all**: say so in the task issue and at the
  gate, with the reason. Never fill it with a check that cannot fail.
- **The task names no condition**: that is a fault of the cut. Take the condition
  from the spec where its seams cover this ground, and say so; otherwise say that
  nothing here is proven and file it against the cut.

**One line per condition goes up with the report**: the condition, what was broken,
which target ran, what came back. The review reads it, and step 6 writes it into
the pull request. Where the project has no narrow target the whole suite runs, and
the proof is not dropped because that is slow.

### When the turn-end hook hands the problem over

`hooks/stop-checks.sh` runs the checks at the end of every turn, and where the same
classes are red three times running it asks once to hand the problem to a person.
With them there do that, in the form it asks for, and wait. With nobody there the
task is not buildable as cut: put it down, with the failing classes, their output
and what the hook asked to have handed over in the issue.

## Step 4 — Review it

**This step never falls away, in either mode and however small the diff is.**
That it is too small, or carries comments only, is a claim of the run whose work
is to be read. Which lenses apply, the review decides from the diff.

Commit what belongs to the task first, as step 6 says, since the review reads
commits. Then write into a file, as the rule on a body above step 1 says, what
the reviewers cannot know:

- the round, and in a later one the commit the round before ended on and every
  harm found so far, each with its case;
- the branch, and the task and the spec by their numbers, or the issue where the
  work has no spec;
- the `Guarded conditions` list the build handed up;
- the sentences the run has added to the spec or the task since the build began.

Then read `git rev-parse HEAD` and `git status --short`, and call
`devloop:review-changes`, named with its prefix, since Claude Code ships a
review of its own beside it, with the path of that file as its argument. It runs
as an agent of its own. Where the call comes back before its report, end your
turn: the one report over all its lenses comes by itself and starts the next.

**Nothing of this task goes on before that report is there**, no repair, no
question to the person and no pull request. It opens with `Reviewed:` and the
commit, and in a first round carries a section for every lens. What opens
otherwise is no report: where it says that the reviewers are still at work,
theirs are waited for the same way, and where nothing more comes, the review is
called again.

Then read the commit and the tree again, after every round: a reviewer changes
nothing, so where the two print something else, a commit gets a later round, and
what a reviewer changed in the tree is taken back alone, read with `git diff`
first, the person's own open changes staying as they are.

What a finding is and what follows from it:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text findings`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text finding-on-check-table`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text issue-for-the-person`

**A task or an issue that rule asks for is created in one call**, by the
commands under "Ordering work" in `docs/agents/issue-tracker.md`: the task
under the spec and blocking every other open task that is not in hand and has
no open pull request, as the readiness query lists them; the issue for the
person with its two labels, and blocking the task where the rule makes it the
blocker. A task blocked so is put down, and step 2 takes the next.

**Where the rule has the person asked about the consequence of a decision of
theirs**, it is a choice through the harness's choice widget, alone in its
call, every point in a field of its own and no recommendation:

- **In the header**: a name for what is open, of twelve characters at most.
- **In the question field**: the consequence in one sentence, and the
  question line, what is to happen with it.
- **In the first answer, label and line**: leave it as it is; it stays as it
  is, and they are not asked about it again.
- **In the second answer, label and line**: change it; it is changed in this
  task.

On the first the run builds what they decided, raises the issue for the
person and closes it at once with the label `wont-do` and a comment carrying
their answer, so that every later review is handed it. On the second it builds
the change in this task and writes the changed decision into the spec.

**A finding against something the task's own issue asked for**, a condition it names
or a test decision it records, is harm of kind c, repaired like any other, and
named besides at the close in step 5.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rule-not-written-down`

**Then read the check table against this branch**, once the findings have gone
their ways:

- **A cell that reads `skipped (state)`** names a state of the project or of this
  machine: no third-party packages yet, no entry point yet, a tool that is
  missing. Read whether it still holds, on the branch or on the machine, a tool as
  the rule on installs reads it. Where it has ended, `setup-checks` fills that
  class on this branch. An entry point that is a stub has ended nothing.
- **A cell that reads `skipped (user)`** is theirs to switch on, and no run does it
  without them. Where its reason says something about the project that can be read,
  only two packages say, and that no longer holds, the row stays with nobody there
  and the last message names it. With them there ask, before the question of step 5
  and never together with it, through the harness's choice widget, alone in its
  call, every point in a field of its own and no recommendation:
  - **In the header**: a name for the subject, of twelve characters at most.
  - **In the question line**: the check they switched off, in ordinary words; the
    reason they gave; what holds now; and whether the run should switch it on.
  - **In the yes, label and line**: the run sets the check up now.
  - **In the no, label and line**: it stays off, and the run does not ask again.

  On a yes `setup-checks` fills the class on this branch, on a no it writes the
  reason so that it is not asked again.

Where the review and this reading find the same cell, that is one call of
`setup-checks`. After the round over what it commits the table is read once more.

**What is committed after the review gets a round of its own**, over exactly
those commits, after every round and before the pull request is opened: the
repairs of this step's own findings, what answers a red check at the end of a
turn or a no at the gate, and what `setup-checks` commits when this step calls
it. The gate decides whether work lands and does not make it read. A later round
that finds no harm is not said.

## Step 5 — Hand it to the user

With nobody there this step falls away, and what it would have said of a finding
against the task's own terms goes into the pull request in the same words.

**This is the gate**, the one place where they decide whether the work lands. That
they said to build the task was no answer to it.

What they read, in this order:

1. **What the change does, as they meet it**, shown by a run of it on this branch:
   the command, with an input made for it where it needs one, and what came back,
   as it came back. Where it shows on a page, what to open. Where they see nothing
   change, what stays the same and how that was checked.
2. The command with which they try it themselves, a file of theirs named as what
   they put in.
3. In one sentence what was checked, the checks and the review.
4. What stays as it is, each with its kind: every harmless finding left; every
   condition left unchecked, with the reason, which they guard in place of a
   check; every lens the diff calls for that did not run or was not read to its
   end, with the reason; what became a task or an issue; what went to the check
   setup and what it did.
5. A line of its own for each finding against something the task's own issue asked
   for: that the work came to the review without it, and that it was repaired.
6. The command that shows the diff, and not the code.

What else was repaired, removed or fell with its test stands in the pull request
alone.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text restate`

**Then one closed question, as text, last in the message that ends the turn:**
whether this should land. A yes lands it, and how it does so here: GitHub merges it
once the required check is green, or, where no check is required, this answer is
the whole gate. A no keeps the branch and takes what they want changed. Nothing
travels with the question: no verdict on the work, no word on what comes after, and
no pull request opened before the answer.

**Not while a tool the task needs is missing** and they have not said to go on
without it. Where a report says that the real tool did not run, a stand-in, a stub
or a skipped test, the rule on installs comes first: the run installs the tool and
builds on with it, and where it cannot, what came back and the command stand last
in the message instead of the question.

## Step 6 — Merge it

**Only after steps 4 and 5.** With nobody there the green checks stand in for the
answer to step 5. Nothing stands in for the review of step 4.

**The commit** is built from `git status --short`, less what step 1 found to be
the person's, each path added by name and never with `-A`.

**The body of the pull request** carries, each where there is something of it:

- `Closes #N` for the task, on a line of its own: the readiness query, the start
  and the planning read off this link alone which work a pull request belongs to;
- under the heading `Guarded conditions` the list of step 3, a line for each;
- what the build installed, each with its command, and the red proof of every
  class `setup-checks` filled on this branch;
- every finding of the report by its number, with its kind and what followed, one
  that fell with the test that stayed green; under the heading `Harmless
  findings` the lines of what was left; and every lens the diff calls for that
  did not run or was not read to its end, with the reason;
- with nobody there, each solution the run took without them, and every refusal
  the work went on past: the call as it was made, the message, what it was for
  and the part left out. One met once the pull request is open goes on it as a
  comment.

**Never merge yourself**, and not by `gh pr merge --auto` either, which merges on
the spot where nothing holds the pull request. GitHub merges, and this step arms
it. Where `gh pr view <number> --json autoMergeRequest` answers anything but
`null`, an earlier run has armed it, and what is left is the wait below. Otherwise
push the branch, and then open the pull request and arm it in one call. Where it
stands open already, call the last of the three alone, with its number:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-body <file> && gh pr create --title "<title>" --body-file <file> && ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-arm "$(gh pr view --json number -q .number)"

`devloop-arm` reads the pull request for sixty seconds, arms it as soon as GitHub
accepts that, and cannot merge. Its last line says how it ended:

- `armed:` — go on at the wait.
- `not started:` — no required check has registered on this commit yet. Call the
  program once more. A second one: hand the merge over, saying that a check is required
  and none has appeared in two minutes, or, where the line says so, that the
  required checks are not known. It is not a pull request whose checks are
  through.
- `behind:` — fetch, three attempts, rebase the branch onto the main branch,
  force-push it and call the program again. That lands nothing and is no new
  round of step 4. Where the fetch fails, stop as "When the main branch cannot be
  fetched or fast-forwarded" says, opening with that the pull request has to be
  brought up to the main branch before it can be merged. A second `behind:`: hand
  the merge over, saying that the main branch moves faster than the check
  finishes.
- `past its gate:` — the required check was through before GitHub could accept
  the arming. Where `gh api repos/OWNER/REPO -q .allow_auto_merge` reads `false`,
  auto-merge is off: hand the merge over with that. Otherwise restart the check,
  as the text below this list says; and where the program then ends the same way
  again, or carried no `rerun:` line, hand the merge over, saying that the check
  was through before GitHub could accept auto-merge, even after a restart or
  because it comes from a service devloop cannot restart, and that devloop never
  merges itself.
- `no required check:` — nothing on the main branch holds a pull request: hand
  the merge over with that.
- `refused:` — GitHub refused. Where `allow_auto_merge` reads `false`, hand the
  merge over with that, otherwise with GitHub's answer as it came.
- `no answer:` — a reading did not happen: hand the merge over with the command
  and the message of the line before it, and with no reason beside them.

A line `cannot be placed:` names a state of GitHub's the program does not know,
and is said as it read.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rerun-once`

A restart after which GitHub merges is said nowhere, in either mode.

**Handing the merge over** is with them there the text below, and none of these
endings is a fault. With nobody there it is a stop with the reason named: the
mark goes, the reason stands in the first group of the last message, and the
merge in the second. A call of this step that Claude Code or a hook turned down
is no ending of the program: it goes as "A guard's block, with nobody there"
says, and what is missing is the merge.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text merge-handover`

**Then wait for the merge in this answer**, in either mode: nothing wakes a run
whose answer has ended.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text wait-for-merge`

**Where the wait runs out, nothing has failed.** Say which check was still
outstanding. The pull request stays open and armed and lands by itself. Go on at
step 7, whose query leaves its task out.

**A check that comes back red is a finding like one of the review.** Read the log
of the run that failed, `gh run view <id> --log-failed`, and repair the cause.
What is committed for it gets its round of step 4, and only what that round has
read is pushed, with them there only what step 5 has shown them. Then wait again.
The pull request stays armed through all of it, and the rounds have no cap as
long as this answers something else than the round before:

    gh pr checks <number> --json name,bucket -q '[.[]|select(.bucket=="fail")|.name+":"+.bucket]|sort|join(",")'

**The same answer in three rounds is standstill, and ends the run**, not the task
alone, since every further task would be cut from a main branch without this one.
Say what stood still and what was tried, and leave the pull request open and
armed. The mark goes as "How the mark goes" above says.

**Once it has landed:**

- Fetch, three attempts, and fast-forward the local main branch, saying nothing
  of it. Where either fails, "When the main branch cannot be fetched or
  fast-forwarded" says what follows, opening with that the merge has landed on
  GitHub and nothing is lost. Nothing below is built on it then.
- Delete the merged branch locally and, by the rule below this list, on GitHub.
- Read which issues the pull request claimed, `gh pr view <number> --json
  closingIssuesReferences`, and close by hand each that still stands open: the
  keyword does not always close it, and step 2 would hand the task out again.
  Where every task under a spec is closed, close the spec without asking, and say
  so.
- Say what to pull locally, by `environment.md`: a new dependency means install, a
  schema change migrate, a new setting check the configuration, server code
  restart, the page alone a hard reload.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text branch-deletion`

## Step 7 — Back to step 2

Query again before you say anything about what is left: the merge has changed it.
Step 2 then decides what follows, and this step decides nothing.
