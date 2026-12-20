---
name: review-changes
description: Review a change from several angles at once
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

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text language-opening`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text skill-name`

Several reviewers run in parallel, each with exactly one lens. **Their findings
are never merged, ranked against each other, or reduced to a single verdict.**
That separation is the whole point: one lens looking for one kind of problem
finds things a general review walks past, and ranking across lenses lets the
loudest kind bury the quietest. That is the first round; a later one is the
single reviewer "Run them" names.

Read `docs/agents/checks.md` and `docs/agents/standards.md` first.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text seam-and-condition`

**A lens is one reading of the whole diff by a reviewer that has been given no
other lens.** The reviewer is inside the definition, not a detail of how one is
arranged: two reviewers carrying five lenses between them ran two lenses, and a
run reporting five has said something untrue about its own work. This is the word
everything downstream counts — one section per lens in the report, which is the
record of how many ran and is said to nobody, and the promise at setup that
every angle the change touches gets read; no number of lenses is said, "Run
them" below.

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## Pin the target

Establish exactly what is under review — the diff between the branch and the main
branch, at the current commit. Which commits it covers the pull request of the
gate names, and it is not said here. Everything below looks at that, not at the
working tree, and not at whatever changed since.

**How small it is decides nothing here.** A one-line diff gets the lenses its
content triggers, and the two that always run always run.

## The two lenses that always run

**Standards.** Does the change follow this project's rules?

`standards.md` is the source. **This lens looks for unneeded code in the
change in so many words**: what can be deleted, or replaced by something the
project, the standard library or a dependency already there has, the whole
repository searched before anything is called unused. Beyond that, look for:
duplicated logic, names that mislead, comments that restate the code instead
of explaining it, inconsistent error handling, silent failures, magic values,
functions doing several things, leaked internals, missing edge cases, and
public interfaces that force the caller to know how they work inside.

**Skip anything a tool already enforces.** Formatting and lint findings are noise
here — the check suite catches them. Read "What these checks do not cover" in
`checks.md`: where nothing is enforced, look harder.

A documented project rule always beats a general one.

**Spec.** Does the change do what was asked?

Compare against the task issue and the spec it belongs to. Look for: requirements
not met, behaviour that contradicts a stated decision, work nobody asked for,
tests at seams the spec did not place, and tests that would pass whatever the
code did.

**Read the task's conditions one by one against the `Guarded conditions` list
the build hands up** — the condition, what was broken, which target ran, what
came back. On a pull request that already exists, the same list is in its body.
A condition with no entry is a finding, and so is an entry whose red came from
somewhere other than the broken condition: an import error, a missing fixture, a
command refused before it ran. A missing list is itself the finding, not a
reason to skip this. This lens is where a check standing beside its condition is
caught; the list is what makes that reading cheap instead of lucky.

## The lenses that run when they apply

Add one reviewer per lens the change touches. Judge this from the diff, not from
the task description — if the diff contains it, the lens runs.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

**Unattended, a stated reason buys no exception, and the form of what may be said
instead is fixed.** Where the trigger is in the diff, the lens runs. Where it is
not, the one thing that may be written about the lens that did not run, where
the findings go and not in the conversation, is **the trigger's own words,
negated, item by item** — "the diff contains no schema and no stored-format
change" against a trigger reading "any schema or stored-format change". Not a
paraphrase of it, not a narrowing of it, and not what its absence means. Anyone
holding the diff can then check that sentence against the diff and against the
trigger printed above it. That is the point of the form: unattended nobody reads
it at the time, so it has to survive being read later by somebody who was not
there.

**A judgement is what this rules out first, and it is the easy half to see.** A
lens left out because there was "no new input, path or network surface" is one:
"surface" appears in no trigger, three of that trigger's items — credential,
permission, database — go unmentioned, and what a change means for whoever might
attack it is not a fact about the diff at all. Attended, a judgement like that
at least reaches somebody who can contradict it; unattended nothing separates a
lens correctly ruled out from one talked out of the way.

**The harder half is a fact that answers a different question.** "The diff adds
no new error handling" is a fact, it is about the diff's content, and anybody can
check it — and it is still not admissible, because the trigger reads "**any**
error handling, fallback value, or default return". A diff that changes an
existing default return makes that sentence true while the lens still applies. So
the form is the trigger's words rather than merely a fact: a true fact about the
diff is no answer to a question it was not asked.

- **Security** — any input from outside, credential, permission, file path, or
  anything reaching a network or a database.
- **Data migration** — any schema or stored-format change.
- **Test quality** — any test added or changed.
- **Failure behaviour** — any error handling, fallback value, or default return.

## Run them

One subagent per lens, in parallel, each given only its own lens, the diff
and what follows, since it reads this file nowhere. **In a later round it is
one subagent with no lens**, as the rule on findings says, given the commits
added since the round before, the harm the earlier rounds found, and what
follows; its report is one section.

- **What a finding is**: the command at the end of the rule under "What
  happens to a finding" below, and that it runs it and reads what it prints
  before the diff, and names for every finding its kind, and for every harm
  its case.
- **The spec and the task**, or the issue where the work has no spec, with the
  sentences the run has added to them since the build began named as such, and
  the titles of the other open tasks of the spec, off the readiness query.
- **The findings on file**, each by its title and its case: every open issue
  carrying `raised-here`, and every closed one that carries `wont-do` too,
  which the person answered by leaving it as it is:

      gh issue list --state all --label raised-here --limit 500 --json number,state,title,body,labels -q '.[] | select(.state == "OPEN" or any(.labels[]; .name == "wont-do")) | "\(.number) \(.state) \(.title)\n\(.body)\n"'

- **The rule on a refusal**: what one is and what may still run of a call
  turned down whole, by "When a command does not answer" above; that it tries
  a refused call no second time, reaches its result no other way and raises
  no issue, with the person there or not; and that its report gives the whole
  call word for word, the message and whether it read its lens to the end
  without it.

A reviewer that sees the other lenses starts prioritising across them.

**Start one reviewer for every lens that applies, and say neither number.**
Done right the two are the same number and say nothing; a reviewer that did not
start or did not return is the failure, and the paragraph below says it.

If a reviewer fails to return, rerun it; where the rerun does not return
either, state which lens did not run. Never present a comparison that is
quietly one lens short. A rerun that returned is not said.

**A lens not read to the end over a refusal is not a reviewer that failed to
return.** It is not rerun: its section of the report says that it was not
read to the end, with the call and the message, and a refusal a reviewer
read past stands under its lens the same way. What follows is decided where
this skill was called from, by "A guard's block, with nobody there" in
`build-work`.

## The report, said to nobody

The report is said to nobody: the findings reach the person at the close of the
step that owns the gate, as that step presents them, and go where "What
happens to a finding" below sends them. The report is what that is decided
from. One section per lens, in the order above. Under each: the findings, each
with its kind, worst first, and the single worst one named.

**Then stop, and stop means all three of these.** No sentence after the last
lens. No verdict over the whole thing — no cross-lens ranking, no "looks good
overall", and above all nothing about what happens next. **"No findings.
Merging." is the exact failure**: a reviewer settling something a reviewer does
not decide, one line above the question that was supposed to decide it. Whether
this lands is asked separately, by the step that owns that gate, and a report
that has already named the outcome turns that question into a formality. Do not
open the pull request here either — that belongs to the same step.

A lens that found nothing ends its section with that: a result, not an
absence. It goes no further than the report.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text restate`

## What happens to a finding

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text findings`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text finding-on-check-table`

**A finding against something the task issue itself asked for is never
repaired silently.** A condition the issue names, a test decision it records:
where one of those is missing or unmet, it is harm of kind c and is repaired
like any other, and it is named besides as a finding against the task's own
terms at the caller's close, where the findings reach the person; **it does
not go into the report above**, which still stops at the last lens. Repaired
silently, it reaches the close as nothing at all.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rule-not-written-down`

## Refactoring

This is where it belongs — not in the build loop, where a rewrite makes it
impossible to tell whether a test went green because of the fix or the rewrite.
Propose it as a finding like any other.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
