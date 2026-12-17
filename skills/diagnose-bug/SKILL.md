---
name: diagnose-bug
description: Find what actually causes a bug
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Diagnose a bug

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

A discipline for a failure that does not name its own cause. The steps run in
order.

**A step you skip has to be named out loud, to the user, with the reason.** Not
skipped quietly and not summarised afterwards as though it had run. A small
failure will genuinely not need all six, and saying "the case is one line, so I
am not cutting it down or ranking causes" is a fine thing to say. Saying nothing
is not: it leaves nobody able to tell a discipline that was applied from one
that was walked past, which is the only thing these steps are for.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## When this runs

Nobody asks for this by name. It starts on one of four routes: on three of
them a check goes red in one of three classes, **unit**, **integration**,
**end-to-end**, and on the fourth a person who can look at the thing running
says it behaves wrongly. Those three classes report where an expectation
broke, not what broke it.

The other six name their own cause: format and lint print the rule and the line,
types prints the line and the mismatch, secrets prints the file and the pattern,
dependencies and code-security print the package or the finding. Fix those
directly. There is nothing here to diagnose.

Three routes reach a red check, and all three come here:

- A build checks its base before starting, and the base is already red.
- A build runs the check suite before reporting done, and it fails.
- The turn-end gate catches a report that was already made.

The first of the three is the one where the cause is certainly **not** in the
work just done, because none has been done yet. That makes it the case where
reading your own changes first wastes the most time, and the case where the
suspects are already enumerated for you: whatever landed since the base was last
green. Treat those as the first ranked candidates in step 4 and reverting one as
a falsifiable prediction — a short suspect list is a head start on the
diagnosis, never a substitute for it.

A fourth route arrives when a person can look at the thing running and say it
behaves wrongly; the steps below already cover it, because the symptom they work
from is the one that was described, not the one that was convenient to
reproduce.

Before reading any code, read `docs/agents/domain.md` for what the words in this
project mean and which decision records cover the area, `docs/agents/standards.md`
for how it is written, and `docs/agents/environment.md` for how it runs. If one
of those files is missing, say so and say which command should have created it —
do not improvise a replacement.

## Redact before showing anything

This work has you show commands, their output, and captured artifacts. Replace
every secret with `<REDACTED>` first. Build the loop against environment
variables so the credential stays in the environment rather than in what you
show. Captured artifacts carry auth headers: quote only the lines that carry the
signal.

If what is left after redacting is not enough to diagnose the failure, say so
and stop.

## Step 1 — Get a command that goes red on this bug

**This is the whole thing.** Everything after it is mechanical. With a tight
pass/fail signal that goes red on *this* failure, you will find the cause;
minimising, ranking and instrumenting all just consume it. Without one, no
amount of reading code will get you there.

**A refusal is not a red signal.** A command blocked before it ran, or one that
came back with a message in place of output, exits non-zero exactly like a real
failure and has said nothing about the bug. Check that the red comes from the
code under test before spending step 2 on it, and report the refusal the way the
block above says.

When you arrived here from a red check, you already have it: the failing check
is the command. Say which one, and go to step 2.

When you do not, build one. In roughly this order:

1. **A failing test** at a place the bug reaches.
2. **An HTTP call** against a running local server.
3. **A command-line invocation** with a fixture input, diffed against a
   known-good snapshot.
4. **A headless browser script** that drives the interface and asserts on what
   it finds.
5. **A replayed capture.** Save a real request, payload or event log to disk and
   replay it through the code path in isolation.
6. **A throwaway harness.** Stand up the smallest subset of the system that
   exercises the failing path in one call.
7. **A property or fuzz loop.** For "sometimes wrong output", run a thousand
   random inputs and look for the failure mode.
8. **A bisection harness.** If it appeared between two known states, automate
   "start at state X, check, repeat" so bisection can drive it.
9. **A differential loop.** Same input through two versions or two
   configurations, outputs diffed.

Be aggressive about this and spend more time here than feels proportionate.

**Where the throwaway files live.** A harness, a fixture, a replay script and
any instrumentation go under a path that the file patterns in
`docs/agents/checks.md` do not cover. They are not meant to pass format, lint or
type checks, and the per-edit gate will block on them if they sit where it
looks. Step 6 deletes them.

## Step 2 — Tighten it

Treat the command as a product. Once you have one, make it better:

- **Faster.** Cache the setup, skip unrelated startup, narrow the scope.
- **Sharper.** Assert on the specific symptom, not on "it did not crash".
- **More deterministic.** Pin the clock, seed the randomness, isolate the
  filesystem, freeze the network.

A thirty-second flaky command is barely better than nothing. A two-second
deterministic one is the difference between finding this and not.

**When it only fails sometimes**, the goal is not a clean reproduction but a
higher rate. Loop the trigger a hundred times, run them in parallel, add load,
narrow the timing window, inject waits. A failure that shows up half the time is
workable; one percent is not, so keep raising the rate until it is.

**When you genuinely cannot get one**, stop and say so. List what you tried, and
hand it over in the form step 6 describes. Do not go on to guess without it.

Step 2 is done when you can name **one command you have already run at least
once**, showing the invocation and its output, that is:

- **Red-capable** — it drives the actual failing path and asserts the symptom
  that was reported, so it goes red now and green once this is fixed. Not "runs
  without erroring".
- **Deterministic** — same verdict every run, or a pinned high failure rate.
- **Fast** — seconds, not minutes.
- **Runnable without a person** — nothing in it waits for someone to click.

If you catch yourself reading code to build a theory before that command exists,
**stop**. Jumping to a theory is the exact failure these steps prevent.

## Step 3 — Reproduce, then cut it down

Run the command. Watch it go red.

Confirm all three:

- It produces the failure that was **reported**, not a different one nearby. The
  wrong failure gets the wrong fix.
- It is reproducible across several runs, or at a rate high enough to work
  against.
- You have captured the exact symptom — the message, the wrong value, the
  timing — so later steps can show the fix addressed it.

Then shrink it to the **smallest case that still goes red**. Cut inputs,
callers, configuration, data and steps **one at a time**, re-running after each
cut, keeping only what the failure needs.

This is worth the time twice over: it shrinks what is left to suspect in step 4,
and it becomes the regression test in step 5.

Done when removing any remaining element makes it go green. Do not go on until
you have both reproduced and cut it down.

## Step 4 — Rank the causes, then test them one at a time

Write down **three to five ranked candidate causes before testing any of them.**
Producing one and chasing it anchors the whole diagnosis on the first plausible
idea.

Each one has to be refutable: state the prediction it makes.

> If <this> is the cause, then <changing that> makes the failure go away, or
> <changing the other thing> makes it worse.

A candidate whose prediction you cannot state is a hunch. Sharpen it or drop it.

**Keep the ranked list and carry it out with you.** Nobody is watching while
this runs, so there is no point stopping to show it. It goes into the pull
request body instead, together with which one turned out to be right — that is
where a person reads it, at the point where they decide whether the work lands.

Then probe. Each probe maps to a specific prediction from the list, and you
**change one thing at a time.**

1. **A debugger or an interactive session** where the environment supports it.
   One breakpoint beats ten log lines.
2. **Targeted logging** at the boundaries that tell two candidates apart.
3. Never log everything and search the output.

**Tag every line of instrumentation** with a unique marker, for example
`[DEBUG-a4f2]`, so removing it later is one search. Untagged lines survive;
tagged ones die.

**When something got slower rather than wrong**, logs are usually the wrong
tool. Establish a baseline measurement first — a timing harness, a profiler, a
query plan — and then bisect against it. Measure first, fix second. There is no
check class for this today, so the baseline measurement is the command from
step 1.

## Step 5 — Write the regression test, then fix it

Write the test **before** the fix, but only where there is a place that can
carry it honestly.

Such a place exercises the real pattern as it occurs at the call site. Where the
only available one is too shallow — a single-caller test when the failure needs
several, a narrow test that cannot replicate the chain that triggered it — a
test there gives false confidence and is worse than none.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text seam-and-condition`

**The spec places where this work gets checked, and this failure happened
somewhere that list may not name.** The rule does not bend: the list grows. Add
the place to the spec's list — the path and the symbol, with this bug as the
reason — and say you did. A test at a place the spec does not name is a review
finding; a place named because a real failure happened there is not.

**If no honest place exists at all, that is itself the finding.** The structure
of the code is what is preventing this from being pinned down. File it as an
issue labelled `raised-here`, say why, and go on — it came out of this work, and
nothing else in the issue carries that.

Where one exists:

1. Turn the cut-down case from step 3 into a failing test there.
2. Watch it fail.
3. Apply the fix. Fix the cause, not the symptom — and if a second defect
   remains afterwards, that is its own defect with its own effect, not a
   leftover of the first.
4. Watch it pass.
5. Re-run the command from step 1 against the original, un-cut scenario.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text checks-owner`

## Step 6 — Clean up, or hand it over

Before this is done, all five:

- The original failure no longer reproduces — re-run the command from step 1.
- The regression test passes, or the absence of an honest place for it is filed.
- Every tagged line of instrumentation is gone. Search for the marker.
- Every throwaway harness, fixture and replay script is deleted.
- The candidate that turned out to be right is stated in the commit and in the
  pull request body, with the ranked list it came from, so the next person
  reading this learns something.

**When it is not done** — no command that goes red, no candidate that survived,
or the cause sits somewhere you cannot reach — stop and hand it over. Do not run
another variation of what already failed.

Hand it over in one of these forms, whichever fits:

- A command, as it runs from wherever they are — the change into the project's
  directory before it — with where they type it, by "Where the person types a
  command devloop hands them" above and the line
  `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-surface` prints before the handover:
  under `terminal` and under `desktop`, in Claude Code with `!` in
  front where it asks nothing and ends by itself, form A, its output then
  standing in the conversation, and under `terminal` with the sentence that
  has them type „fertig“ right after the command, directly before the last
  sentence; in the terminal that rule names for the situation where it asks
  something or does not end by itself, in doubt, and for every command under
  `panel`, `windows` and `unknown`,
  form B, the text naming which, in doubt what it may do, and asking them to say
  here what it showed — and what to look for in the output.
- A small script that collects the versions, paths and environment this needs,
  ready to run, handed over the same way.
- A script that walks them through the steps only a person can do — clicking,
  signing in — and reads their answers back, when the failure cannot be reached
  any other way; it asks, so it runs in the terminal of form B.
- A smaller case that shows the failure away from the rest of the project.
- A named question only they can answer, with what each answer would change.

Say what you were trying to do, what you tried, and what the failure actually
says. Then wait.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text finding-not-in-conversation`

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
