---
name: cut-into-tasks
description: Cut a spec into single tasks
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Cut a spec into tasks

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

Input is a published spec. Output is one issue per task, in an order that can be
queried. No code is written here.

Read `docs/agents/issue-tracker.md` first — it holds the exact commands for
creating, attaching and ordering issues in this project.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text seam-and-condition`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## With nobody there

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

This stage asks nothing that the test above lets through: the split follows from
the spec and from the rules below, and "Before you create anything" says so. So
the order a planning run follows at an unanswered question — under the section
of the same name in `plan-work` — is needed here for one thing alone: a refusal
goes as that section says of one before the build, with the thing the refused
call would have settled as the
question, tried no second time and reached no other way, and the refusal is
named where that section has it, the call as it was made and the message
with it. What this stage does fork on is the mode, in one place, at the end:
"After creating" says what follows on either.

## What a task is

**One session's work, demonstrable on its own.** Someone who does not know the
code should be able to look at the result and say whether it works.

Cut **vertically**: through every layer the change touches, so the slice does
something end to end. Not horizontally — not "all the database changes first",
because nothing can be shown until the last slice lands.

**One exception**, and it must be named as such: groundwork that installs or wires
something the later tasks need, and produces no visible behaviour of its own. Say
in the issue that it is groundwork and what it unblocks. Never use this to smuggle
a horizontal cut past the rule.

**A second exception**, for wide mechanical rewrites — renaming something that
appears in a thousand places. No vertical slice can stay green there. Cut it as:
add the new thing beside the old, move callers in batches, delete the old last.

## Each issue carries

- **Title** — what will be true when it is done.
- **Problem** — what is missing or wrong now.
- **Solution** — what to build, concretely enough to start. Interfaces and
  signatures where the spec fixed them. A task never says to write
  `docs/agents/checks.md`: only the check setup writes that file, and a class
  this work makes necessary is filled by it, before the task that needs it is
  released.
- **Test decisions** — which of the spec's placed seams this task is checked
  at, and the conditions checked at each, one line apiece. **A condition is
  written so that it can be false**: "rejects an empty input with an error", not
  "unit tests at the parser boundary". The second is a scope, and a scope cannot
  be broken — the build proves each condition by breaking it and watching the
  check go red, and a scope leaves it nothing to break. Where a condition belongs
  to this task and cannot be captured as a check at all, say that here with the
  reason, rather than leaving the build to discover it and fill the hole with a
  check that cannot fail.
- **Demonstrable as** — how someone sees that it works.
- **Out of scope** — what this task does not do, pointing at the spec or the
  task that does it.

Do not restate the whole spec in every issue. Reference it.

## Order

Create every task with one call, in the order it should be done: the command
under "Ordering work" in `docs/agents/issue-tracker.md` that hangs it under the
spec and names its blockers as it creates it.

Where one task genuinely cannot start before another has landed, that is a
**real blocking relationship**, named in that call. Not a sentence in the
body — a sentence cannot be queried, and the skill that picks up the next task
queries.

**Do not put a build label on a task.** Readiness is the blocker query and
nothing else: open, with zero open blockers. A label would be a second answer to
a question the tracker already answers, and nothing here reads it — so it would
sit going stale while the query stayed right. GitHub renders the blocking
relationship in its own interface, so a human sees what is takeable without one.

`ready-for-agent` keeps its meaning outside a spec: a standalone issue a human
has judged buildable as written. That is a decision, not something derivable, so
there it earns a label.

The spec itself never carries a build label either — nobody builds a spec. It is
the parent, not a task.

Do not invent dependencies. Two tasks that touch different files usually do not
block each other, and false blockers serialise work that could run in parallel.

## Before you create anything

Create the split — **do not ask whether the cut is right.** How to cut follows
from the spec and from the rules above it: vertical, demonstrable, one at a
time, real blockers. It is not a matter of taste the user holds and you do not,
and they cannot judge whether a task is too large without the code in front of
them. Asking hands them a decision they have nothing to decide it with.

With them there, the split, as a numbered list — title, one line each, and
which tasks wait for which — is said at the next message that ends a turn
with text, as what was created, and not before it is created; with nobody
there it stands in the tracker alone. No room to stop it is offered: the next
message that ends a turn comes only once the issues exist and, with them there,
once the first task is built, when re-cutting costs real effort.

## After creating

Query the tracker for what you actually created — do not report from what you
intended. The number of **tasks**, not the number of issues (the spec is an
issue too), and which one is ready first stand in the message the paragraph
above names, with the split, and not before it: with them there the one after
the first task is built, alone the tracker.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text refer-by-name`

Then run `build-work`, and say nothing of it before, with them or alone: it
takes one task at a time, each with tests, each reviewed before it lands. With
them there they see the result before anything is merged, at the gate at the
end of the build, and that gate is where the decision actually sits, so do not
ask permission first.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
