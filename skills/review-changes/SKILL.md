---
name: review-changes
description: Review a change from several angles at once
context: fork
background: false
agent: general-purpose
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Review a change

**If `[shell command execution disabled by policy]` stands anywhere in this
file, stop before anything else.** The rules this skill shares with the others
are inserted when it loads, and that text standing where a rule should be means
they were not. Tell the user, in the language they write in, three things: that
this workflow cannot work right now because its shared rules were not loaded;
that the cause is the setting `disableSkillShellExecution`, which switches off
the commands in skills; and that it stops here rather than carrying on without
those rules. Then do nothing else.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rules-in-context`

You are an agent of your own. The session that called you waits for your last
message, reads that alone and decides what follows from it. So you review and
report: you repair nothing, commit nothing, file nothing, open no pull request
and ask nobody.

What the caller handed over, the path of a file: $ARGUMENTS

Read it first. It says which round this is, the branch, the task and the spec,
the `Guarded conditions` list of the build, the sentences the run has added to
the spec or the task since the build began, and in a later round the commit the
round before ended on and the harm found so far. Where no path stands there,
this is a first round over the branch that is checked out, and the task is the
issue its pull request closes; where there is none, the spec lens does not run,
and the report says so.

Then read `docs/agents/checks.md`, `docs/agents/standards.md` and
`docs/agents/issue-tracker.md`.

## Pin the target

Note what `git rev-parse HEAD` and `git status --short` print. Under review is,
in a first round, what the branch changes against the main branch, `git diff
origin/<main branch>...HEAD`, and in a later one the commits added since the
round before, `git diff <commit>..HEAD`. What is not committed is no part of it,
and nothing that changes meanwhile is.

**How small it is decides nothing.** The two lenses that always run always run,
and every other runs where the diff calls for it.

**A lens is one reading of the whole diff by a reviewer that has been given no
other lens.** One that carries two starts ranking them against each other, and
two lenses read by one reviewer are one.

## The two lenses that always run

**Standards.** Does the change follow this project's rules? `standards.md` is the
source, and a rule of the project beats a general one. Look for unneeded code in
the change: what can be deleted, or replaced by something the project, the
standard library or a dependency already there has, the whole repository searched
before anything is called unused. Beyond that: duplicated logic, names that
mislead, comments that restate the code instead of explaining it, inconsistent
error handling, silent failures, magic values, functions doing several things,
leaked internals, missing edge cases, and public interfaces that force the
caller to know how they work inside. Skip what a tool enforces, and look harder
where "What these checks do not cover" in `checks.md` says that nothing does. A
refactoring is proposed as a finding like any other.

**Spec.** Does the change do what was asked? Compare it with the task and its
spec: requirements not met, behaviour that contradicts a decision written there,
work nobody asked for, tests at seams the spec did not place, and tests that
would pass whatever the code did. Read the conditions of the task one by one
against the `Guarded conditions` list, which carries for each what was broken,
which target ran and what came back. A condition without an entry is a finding,
and so is an entry whose red came from somewhere other than the broken
condition: an import error, a missing fixture, a command refused before it ran.
Where the list is missing, that is itself the finding.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text seam-and-condition`

## The lenses that run when they apply

- **Security**: any input from outside, credential, permission, file path, or
  anything reaching a network or a database.
- **Data migration**: any schema or stored-format change.
- **Test quality**: any test added or changed.
- **Failure behaviour**: any error handling, fallback value, or default return.

Whether one applies is read off the diff and not off the description of the
task. **A lens that does not run is named in the report with the words of its
trigger, negated item by item**: "the diff contains no schema and no
stored-format change". Neither a judgement stands there, "no new attack surface",
nor a fact that is narrower than the trigger, "adds no new error handling" where
the trigger reads any. Where the sentence cannot be written so, the lens runs.

## Run them

**In a first round** start one agent per lens, all in one message, each of the
type `general-purpose` and each with its lens alone. Their reports come to you by
themselves: run no command to wait for them, and write yours once all are there.

**In a later round** start none. You are its one reviewer: read the rule on
findings by the command below, and do what it says of a round from the second on.

Each agent reads this file nowhere, so its prompt carries:

- its lens as it stands above, and for the spec lens the text on seams and
  conditions with it; and the command that prints the diff;
- the command on findings, as the next text has it;
- the path of the file the caller handed over, to be read before the diff; the
  task and the spec by their numbers, or the issue where the work has no spec;
  and the titles of the other open tasks of the spec, by the readiness query of
  `issue-tracker.md`;
- the findings on file, each by its title and its case: every open issue carrying
  `raised-here`, and every closed one that carries `wont-do` too, which the
  person answered by leaving it as it is:

      gh issue list --state all --label raised-here --limit 500 --json number,state,title,body,labels -q '.[] | select(.state == "OPEN" or any(.labels[]; .name == "wont-do")) | "\(.number) \(.state) \(.title)\n\(.body)\n"'

- that it changes nothing in the project, neither a file nor a commit nor a
  branch: what it tries out it tries in a copy under a directory `mktemp -d`
  makes, and it ends no process it did not start;
- what a refusal is and what may still run of a call turned down whole, by "When
  a command does not answer"; that it tries a refused call no second time and
  reaches its result no other way; and that its report gives the whole call word
  for word, the message, and whether it read its lens to the end without it;
- what its report carries: for every finding the kind, the file, the line, the
  lines of the diff it stands on and, for harm, the case and the sentence the
  rule on findings asks for; and where it finds nothing, the files it read.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text findings-command`

**A report that names neither a finding nor the files read is none**, and neither
is one that does not come. Start that reviewer once more; where that brings none
either, the report names the lens as one that did not run. A lens not read to
its end over a refusal is not started again: its section says so, with the call
and the message.

## The report

Read `git rev-parse HEAD` and `git status --short` again. Where they print
something else than at the beginning, the report opens with what has changed: a
reviewer has touched the project.

The report is in English and is your last message. It names the commit reviewed.
Then one section per lens, in the order above, and in a later round one alone:
the findings, numbered through the whole report, the worst of a section first,
each with everything its reviewer said of it, since the caller sees nothing
else; or that there is none, with the files read; or why the lens did not run or
was not read to its end.

**Then stop.** No ranking across the lenses, no verdict on the whole, no "looks
good", and nothing on what happens next: one lens finds what a general review
walks past, a ranking lets the loudest kind bury the quietest, and whether the
change lands is asked where the gate is.
