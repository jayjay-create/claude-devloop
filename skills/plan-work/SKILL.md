---
name: plan-work
description: Turn an idea into a specced piece of work
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Plan a piece of work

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

Four stages, each building on what the previous one established. Run them in one
session where you can. The issue tracker carries the state between them, so an
interrupted session costs the stage you were in, not all four.

The output is a spec in the issue tracker. No code is written here.

Run `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-setup-state --fetch` before anything
else. It reads the main branch as last fetched, fetching first, and never the
working tree.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-failed`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-at-start`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

Where its answer carries a `missing:` line, this project is not set up on the
main branch — never set up, or written and not landed, which the working tree
cannot tell apart. **Run `setup-project`, and say nothing before it. Do not
ask.** Why its questions come now stands in its first question, as its
step 0 says. There is nothing to decide: without a tracker there is nowhere
to put a spec, so the only other answer is to abandon what the user just
asked for. Do not improvise around it either.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

## Before anything: what is already built

**Run the in-flight query from `docs/agents/issue-tracker.md` — the whole
command, both halves.** Not only the label query below. An open pull request is
work that is already built and has not landed, and it is the one thing a fresh
plan must never be written on top of.

**And a query that did not answer is not "nothing is in flight".** An empty
result is an answer, and the planning goes on on it without a word; a command
that was refused or errored is not, and reporting it as an empty tracker is
the same duplicate-planning failure by another route. Name the command and the
message that came back instead, and do not open a planning issue on it.

Read it off the query's own columns, never off a branch name — a branch named
after a task is a string this workflow writes, and a pull request from anywhere
else carries whatever its author chose.

- **A pull request whose `closes:` names the issue this work is about** — the
  work is built, not unplanned. Name it, say it is waiting to land, and stop.
  Do not open a planning issue for it and do not plan it again. Offer to land
  it instead; on a no it stays open, nothing is lost, and say what you are doing
  next.
- **The same, but `draft: true`** — built and not offered yet, so there is
  nothing to land. Say that, and ask whether this is the same work before
  writing anything into the tracker.
- **`closes: -`** — it names no issue, so it cannot say what it belongs to. Ask
  whether it is this work. That question has no right answer to look up, which
  is what makes it one.
- **`mine: false`** — somebody else opened it. Carry on; it is not this work
  and not yours to land. It is named on the planning issue, as a comment once
  the issue stands, and not said.

## The planning issue

**At the start**, before Stage 1, there has to be a planning issue.

If the work already has an issue — someone filed it, a planning cut it out of
its scope — use that one rather than creating a duplicate. Copy its current body into a
comment first, so nothing anybody wrote disappears, then replace the body with
the placeholder. Otherwise create a fresh issue, titled after the work in the
user's own words.

**An issue that an open pull request already closes is not an issue to plan
into.** Its work is built and waiting to land, so replacing its body with the
placeholder buries a finished piece of work behind a line saying the spec is
still being written. Say what is there and stop, the same as above.

Either way the body is one line saying the spec is still being written, and the
label is `being-planned`. Nothing acts on a `being-planned` issue —
neither an agent nor a human — because it is not a suggestion and not an
instruction, it is unfinished. If the tracker has no such label, create it and
carry on.

**After each stage**, post that stage's output as a comment on the issue.
Comments, not the body: the body is where the finished spec goes, and someone
reading the spec should not have to wade through how it was reached.

**At the end**, Stage 4 writes the spec into the body and swaps the label. The
stage comments stay — they are the record of how the spec was arrived at.

### Picking up an interrupted plan

Then, still before Stage 1, ask the tracker for open issues labelled
`being-planned`. This is the second half of the stock-take and not the whole of
it — the label sits on a planning issue, so an empty answer says only that no
plan was left half-written, and says nothing whatever about work that is already
built. Reporting "nothing open" off this query alone is how work that is
already built gets planned a second time.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text refer-by-name`

- **None** — start fresh.
- **Exactly one** — name its title and ask whether this is the same work or
  something new. Do not decide that by matching words against the title.
- **Several** — list their titles and ask which one, or whether this is new.

If it is the same work, read the issue and its comments and continue at the
stage after the one last finished, saying nothing of which. Do not repeat a
finished stage. Stage 2's report is a summary, so re-read any code you need to
act on rather than trusting the summary to be complete.

**A plan picked up past Stage 1 goes on as the person chose for this
project**, by "Going on alone" below, before the next stage begins.

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## With nobody there

Planning can run alone from the point where the idea stands. Stage 1 stays with
the user, because it is the only part that needs something only they have; from
the end of it — the code, the drafts, the design choice, the seams, the spec, the
cut, the build, the merge — a run can go on by itself, because each of those has
something to be checked against: the design against the user stories and the
exclusions settled in Stage 1, the seams against the code, the cut against the
spec it follows from, the build against the check suite.

**The stages and their order are the same in both modes.** Alone or watched,
nothing is skipped and nothing is reordered; the order is either right or it is
not, and whether somebody is watching changes nothing about that. What differs
is what happens at a question the test above lets through, and at a prototype:
a question that needs something built to answer — a state model, a flow
that only shows its shape when it runs — is settled by building the throwaway
and reading what it does. With the user there, it is offered first, because it
costs real time and they are in the room to say no. Alone, the run builds it
itself, drives it itself, reads the result and records the question and the
answer on the planning issue; `build-prototype` says how, under its own
section for the case. A question that needs someone to *look* — what a screen
should feel like, which of two layouts reads better — is not this case, and
the end of Stage 1 makes sure none is open before the run goes alone.

**A question the test lets through, with nobody there, goes through this order,
and stops at the first step that applies:**

1. **Take the less committing option and record it** — in the spec, listed with
   the other decisions, marked as taken without an answer. Less committing is
   the option later work can walk back from most cheaply: the smaller interface,
   the thing not built, the setting left off.
2. **Where no option is less committing, cut the part that hangs on the question
   out of the scope**, raise an issue for the person for it, as the text below
   this list has one — the question as its case, what was cut as its
   consequence, the options as its solutions, and in so many words that it
   carries a question of the planning, by which the start sends it back here
   — and plan the rest — but only where the rest is still a result on its
   own, something someone could look at and say whether it works. Say in the
   spec what was cut and which issue carries it.
3. **Only where neither holds, record the question in the spec as undecided**
   and plan on it. That is the last resort and it is written down as one, so
   whoever reads the spec sees that the work rests on an open question.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text issue-for-the-person`

Where the whole of the work hangs on the question and no option is less
committing, the run stops, with the question named, the planning issue left
`being-planned` and the mark going, by the text below, which every stop of
this stage with nobody there ends on. A stop with a reason is allowed; a wait for
a person is not. The next session picks the plan up at the stage it reached and
asks the question with somebody there.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark-deletion`

**A refusal before the build goes through the same order, where the plan
rests on what the refused call would have settled**, and a refusal a
subagent of this skill names in its
report, a drafting or a checking agent of Stage 3 say, as one of the run's
own. None is tried again or reached another way. The thing the
refused call would have settled is the question, and the step the order
stops at records the refusal where it records the question — the call as
it was made and the message that came back, in the spec beside the decision, on
the issue that carries the cut part, or in the spec as undecided; where the
whole of the work hangs on it, the stop above, with the refusal named. Where
the plan rests on nothing the call would have settled, no step applies: the
planning goes on, and a comment on the planning issue names the call and
the message. In the build the question is what the task lacks without the
call, "A guard's block, with nobody there" in `build-work`; here there is no
task yet.

**Two places in Stage 3 are questions of this kind, and are answered here so the
stage does not have to.** A decision record whose ground no longer holds: alone,
the decision is neither extended nor remade — the part of the work resting on it
goes through the order above, most often its second step. And a design choice
where the check takes away the draft the comparison recommended, or leaves
nothing standing: Stage 3 says how the run goes on.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

The mark goes wherever the part without them ends, a stop with a reason, their
word to stop or the finish of a build, by the one text that stands at the stop
above and at the endings of the build. It carries no limit and enforces
nothing; it answers the one question a run cannot re-derive later, which is
why it may be a file where a count may not.

## Going on alone

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text go-alone`

## Stage 1 — Sharpen the idea

Map the open decisions as a tree: every decision branches into the decisions
that hang off it. Work the tree in rounds. The frontier is every decision
whose prerequisites are already settled — the questions answerable now,
without guessing at answers you have not heard yet; a question whose answer
hangs on one still open belongs to a later round. Each round, settle only
what the rule on this interview below leaves to you, put it as the question
on the assumptions of the round that rule describes, first in the call and
ahead of the round's questions, and then ask every decision that is left —
numbered, each with your recommended answer so a single word can settle it,
through the widget on the answer as that rule says — at most three in a
round, and the rest of the frontier before anything the answers unlock. Say
roughly how many rounds you expect. Then wait. The answers open the next
round. After every round, post the settled answers as a comment on the
planning issue, so that a session which ends inside this stage leaves the
issue with what was settled and not empty.
Done when the frontier is empty — no question is answerable now, every
branch of the tree visited, nothing left silently assumed, the way the
interview of `untangle-idea` ends — the hard core of the user stories and of
what is out of scope is written down, and no question is left whose answer
somebody has to see something to give. Those three are what "the idea stands"
means everywhere in this file, and the run acts on it only once the user
has confirmed, at the question below, that a shared understanding is
reached. The empty frontier is a state of the tree that anybody holding the
tree can check, not the run's own reading; the cap of three questions in a
round changes how many rounds a frontier takes and not when the stage ends.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text three-questions`

**What the work needs of tools outside the project is read on this machine
before anything is said of it**: `command -v <tool>`, where that finds nothing
the folder its command installs into, and for a browser for tests the vendor's
own listing. What is missing stands in the assumptions of the round, with the
command that installs it at the build, what that install brings along of
runtimes, read off what the package manager prints, and that their yes to the
plan allows the install; at the latest it stands before the question whether
the idea is understood. The command is read off the vendor's page or off what
the package manager prints for that name, never written from memory. Where it
needs `sudo` or asks for a password, the build cannot run it: say that the
command is theirs and why, and where they type it, and go on with the
planning; where the run is to go alone, the program stands before it does,
since the build would stand still over it. What cannot be read yet, a browser for tests before its package
stands in the project, say, the plan names all the same, with its command. A
programming language that stands on the machine in a version the project does
not carry is a question to them with two answers: they update it themselves,
or the plan goes by the version that is there. A tool that shows only in a
draft or in the spec stands in the spec and, with them there, in the next
message that ends a turn; otherwise in the last message.

Two things are not the user's job:

- **Facts.** Anything in the repository, the docs, or on the web you look up
  yourself. If the answer needs a primary source you do not have, run `research`
  in the background and carry on.
- **Terms.** When a word contradicts the glossary, or means three things at once,
  say so and propose a precise one. What gets settled goes into the glossary
  immediately, not collected for later. `docs/agents/domain.md` says where this
  project keeps its glossary and its decision records — read it before writing
  either, rather than guessing the location.

If a question cannot be settled in conversation because it needs something
running, tell two kinds apart before offering anything. **One can be measured**:
a state model pushed through its awkward cases, a flow that only shows its shape
when it runs — the throwaway is built, driven and read, and the answer is a
fact. **The other has to be seen**: what a screen should feel like, which of two
layouts reads better — the throwaway is built and somebody looks. Either way,
with the user there, stop and offer to build it, and say which kind it is; do not
start one unasked, it costs real time and they are in the room. That is
`build-prototype`. On a no the question is still open: either settle it on their
word and record that it was decided without seeing anything, or carry it into
the spec as undecided. Do not quietly pick one and move on. **A question of the
second kind is settled before the idea stands**: seen, or decided on their word.
Alone, the run would meet a question nobody present can answer, so only under
`every` may it go into the spec as undecided.

When a decision is hard to reverse, would surprise someone without the reasoning,
and came out of a real trade-off, offer a decision record. Only then.

**Before the last round closes, write the hard core down**: the user stories any
design has to carry — the ordinary path and the failures that were settled here,
one line each — and what is out of scope, the things someone might reasonably
expect and that were decided against or put off. Short, and only what was
actually settled; Stage 4 writes the long list. This is the list Stage 3 plays
every draft against, so it is written before the drafts exist and not read back
out of them. Show it to them as written, in the question below: in its
question field, before the question line, where the hard core and the
question fit the harness's choice widget together by the bound the output
style of devloop sets; where they do not, the hard core is not cut to fit —
it stands as written in the message that ends the turn, and the question
stands last in that message, as text, with the same two answers.

**Under it stand the checks and the programs**, where a class in `checks.md`
is `empty`: which checks this project gets, each in ordinary words with its
tool, and which it does not, with the reason. In a project without code the
language and the framework are settled by then, as questions of a round like
any other; on these and on the entry points the checks are judged as
`setup-checks` judges them in its steps 1 to 3, read in
`${CLAUDE_PLUGIN_ROOT}/skills/setup-checks/SKILL.md`. With them, whatever the
classes say, every program outside the project the work needs and this machine
does not have, as read above. Their yes to the idea is their yes to these too:
nobody asks about them again.

**With the hard core it is settled whether the work gets drafts**, read off the
idea and the code and not asked. It does where one of these holds, each
answered by a line of its own in the comment below:

- a new project, or a new part that stands on its own and that others build
  on, and not one more function or file in a part that stands;
- data stored or exchanged in a new form;
- an interface other programs use, where the idea leaves its form open.

**Then ask whether the idea is understood, in a call that carries this
question and no other**, with the hard core shown in it — a choice through the
harness's choice widget, in their language, every point in a field of its own
and no recommendation, or the same as text where the hard core does not fit.
In the header: a name for the subject, as telling as it can be, of twelve
characters at most. In the question line: whether the idea is understood so, as
the hard core puts it, and, where checks or programs stand under it, whether
it is to be checked and installed so. In the yes, label and line: yes, it is
right so; and what follows on it: where the run goes alone from here, the line
"Going on alone" above gives; under `design`, where the work gets drafts, that
they get them to choose from next; otherwise that the run plans on that
ground. In the no,
label and line: no, something is still missing, and the run asks on until it
is right. On the no the frontier is not empty: ask what is missing, and the
answer opens the next round. Only on the yes does the idea stand.

Under `idea`, and under `design` where the work gets no drafts, this is the
last question that is theirs: whether the run can go alone is read before it
is put, and the mark is written on the yes, as "Going
on alone" says.

Post the hard core as a comment on the planning issue before moving on, with
the three lines on drafts under it — the settled answers went there after
every round.

## Stage 2 — Read the code

Read-only. Change nothing, commit nothing.

Establish what actually exists where this work will land: the modules involved,
their current interfaces, how similar things are already done here, what the tests
around them look like. Verify at the code itself — a summary of a summary
occasionally inverts what the code does.

Skip this stage if there is no code yet; that it was skipped is the
comment this stage posts on the planning issue, and is not said.

Write what you found in at most fifteen lines. This is input to the next stage,
not a deliverable.

Post it as a comment on the planning issue, and nowhere else: it is not said
in the conversation.

## Stage 3 — The design

**Where the work gets no drafts, the run settles the design itself, in both
modes, and asks nothing.** It takes the first of these that carries every user
story: what the project already has, used or extended the way the code around it
does it; the standard library or the platform; a dependency already there; as
little new code as works. The structure the code has is kept, its layers,
interfaces and conventions. The design is held against every line of the hard
core and against what Stage 2 found, and then the stage goes on at the seams
below. Where Stage 2 shows that one of the three lines holds after all, the
work gets drafts, by the rest of this stage.

**Where it gets drafts**, first write the problem space down: the hard core from Stage 1 — the user stories
any design has to carry and what is out of scope — together with what Stage 2
found a design has to respect, what it depends on, and a rough sketch so the
constraints are concrete. This is one list, not a second one: what Stage 1
settled is not restated in other words here. It is not given to them to read
while the drafting runs.

Then draft **three or four designs in parallel, each under a different
constraint**:

- the smallest possible interface
- the most flexible
- optimised for the most common caller
- cleanest separation between the parts that change and the parts that do not

Each draft returns the same five things: the interface, an example of using it,
what stays hidden behind it, how it handles its dependencies, and its trade-offs.

**Every agent this stage starts is handed two things more, since it reads this
file nowhere**: where the mark stands that says which mode this run is in —
not this conversation — and what a refusal is and what follows one, by "When
a command does not answer" above. It is reached no
other way, is tried no second time where the mark says the run is alone, and
is named in the agent's report with the call as it was made, the
message that came back and whether a second attempt went through. That holds
for each drafting and each checking agent and for each rerun; the build subagent
is handed the same for the same reason.

**Then check every draft, each by an agent of its own, as a question of fact.**
One agent per draft, given that draft, the hard core from Stage 1 and what Stage
2 found, and beside the two things above nothing else — not the other drafts,
since an agent that sees them starts ranking across them, which is the hazard
`review-changes` names for its lenses. Each answers three lists, item by item:
which user story this draft does
not carry, which exclusion it builds anyway, which constraint from the code it
breaks — every answer in the words of the item, so anyone holding the list can
check it against the draft. Not "which is best": a ranking gets a plausible
reason for whichever draft it is handed, which is no check at all. A draft that
fails an item is recorded as failing it; no agent decides what follows from
that. **If a checking agent fails to return, rerun it; where the rerun does not
return either, state that the draft is unchecked** — with the user there
among the verdicts before the design question, alone in the comment of this
stage — and never present a draft as having passed a check that
did not run. A rerun that returned is not said. A refusal a checking agent
names in its report is said beside the verdict on its draft — the call as
it was made and the message that came back — with the
user there among the verdicts before the design question, alone in the
comment of this stage and by the order for a refusal before the build under
"With nobody there"; what it kept from running is a check that did not run.

Present them one after another, then compare them in prose — on how much behaviour
each hides behind how small an interface, on how localised a future change would
be, and on where each puts the seams.

**End with one recommendation, not a menu.** The user wants a strong read.
**Where the drafts differ in nothing that would be expensive to change later**
— the parts, the form of the data, the interface others use —, the
recommendation is taken with the user there too, and the question below is not
put; under `design` the run goes alone from there, and the next message that
ends a turn says so with the line "Going on alone" gives.

**With the user there, ask which design, as text, last in the message that
ends the turn, and put nothing else beside it or after it.** Before it in
that message stand what it needs — the drafts, the comparison, the verdicts
and the recommendation above — and what else this turn owes them. Beside it
and after it: not the seams, not the next stage, not a second question of
any kind. This is
the largest decision in the plan, and anything travelling beside it gets waved
through with it — a run that proposes the seams in the same breath has not asked
the design question, it has answered it. The reply also has to be answerable by
what the question offers: which design, not "does this fit". The verdicts stand
in the message, so that they choose knowing which draft carries what; they may
still choose a draft that failed an item, and the spec then records that item as
knowingly given up. **Write nothing until they have answered.** Under
`design` this is the last question that is theirs: whether the run can go alone
is read before it is put, the line "Going on alone" gives stands before the
question in that message, as what follows on their choice, and the mark is
written once they have chosen.

**Alone, the recommendation is taken where it passed every item**, and the
comment of this stage below says which draft was taken and that it carried
every story, built nothing excluded and broke no constraint; no message
does. Where it failed an item, the comparison is made again over the drafts
that passed every item, and its recommendation is taken. Where none passed,
the drafts are made once more, each agent handed the items the first ones
failed, and checked the same way. Where none passes then either, what hangs on
the failed items leaves the scope by the second step of the order under "With
nobody there", and the draft that carries the rest is taken; only where the
rest is no result on its own is it a stop with the reason named.

If a drafting agent fails, rerun it; where the rerun fails too, state that the
comparison is one design short, as the paragraph on a checking agent says
where. Never compare silently around a missing draft. A rerun that returned
is not said.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text restate`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text seam-and-condition`

**The seams come next, in the comment of this stage and then in the spec's
Test decisions, and not in the conversation** — the places where this work
will be checked. Prefer seams that already exist to new ones, and use the
highest one that still catches what matters. **Each is placed, not
assumed**: name the path and the symbol where it stands, or, where the
chosen design creates it, the line of the interface above that does; that
is what the cut and the build read. They cannot be settled earlier because
they follow from the design.

**The ground under the decision records** this design leans on: each record
carries a line saying what would make it invalid. Check those lines. If one no
longer holds, say so and do not extend a decision whose basis is gone. With the
user there, stop: say what it would take to go on — that decision has to be made
again, now, on what is true today — and offer to do that here rather than leaving
them stranded. Alone, the part of the work resting on it goes through the order
under "With nobody there".

Post the design, the reasoning for it, and the placed seams as a comment
on the planning issue — **and, where there were drafts, those not chosen, with every
verdict**, each draft at least as its interface and its trade-offs. A comment
holding only the winner leaves the verdicts pointing at nothing, and alone that
comment is the only thing anyone can check the choice against afterwards.

## Stage 4 — Write the spec

No new questions. Write down what was decided, in these sections:

- **Problem** — from the user's point of view, not the code's.
- **Solution** — from the user's point of view.
- **User stories** — a long list, one line each, covering the ordinary path, the
  edges, and the failures. It grows out of the hard core from Stage 1 and keeps
  every line of it: a story the design was checked against does not disappear
  here.
- **Implementation decisions** — the design that was chosen, the modules built or
  changed, their interfaces, schema changes, contracts. Taken from Stage 3, not
  invented here. Every tool outside the project that the work needs stands
  here with the command that installs it and what that install brings along
  of runtimes, a programming language named as one and a tool missing on this
  machine named as missing: the build reads here what the plan named. So do the
  checks the person agreed to with the idea, each class with its tool or the
  reason it is off: the check setup reads them here and does not ask again.
- **Test decisions** — the placed seams and what gets checked at each.
- **Out of scope** — what someone might reasonably expect and will not get,
  starting from the hard core of Stage 1 and adding what the design and the
  seams put out of reach.
- **Missing checks** — every class in `checks.md` this work would need and that is
  not `filled`, each with where it stands: for `skipped (state)` the state that
  keeps it off; for `skipped (user)` that the user switched it off, and why;
  for `empty` that the checks agreed to are set up in the first task that
  brings code. A missing class is filled by `setup-checks` and never by a task as
  work of its own, in both modes: where a task ends a state, the build fills
  the class before that task is released, at the end of its step 4. Planning
  does not call `setup-checks` and raises no issue for a class — an issue
  would be built as a task whose own work is the filling.

Write it into the body of the planning issue, replacing the placeholder line, and
remove the `being-planned` label. Put no build label in its place: nobody builds
a spec, and readiness for the tasks under it is a blocker query. The commands are
in `docs/agents/issue-tracker.md`.

## Close

Report the spec by its title, its number riding inside the name as "Refer to
everything in the tracker by its name" says, and one line on what it covers.

Then cut it into tasks — run `cut-into-tasks` — and say nothing of it before:
what the cut created reaches them where it is said. Do not ask permission
first. The decision here is the split itself, and it follows from the spec
rather than from anything only they know — so it gets presented and created,
not put to them as a question.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
