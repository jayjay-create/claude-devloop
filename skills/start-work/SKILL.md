---
name: start-work
description: Take a piece of work from idea to merged
disable-model-invocation: true
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Start a piece of work

**If `[shell command execution disabled by policy]` stands anywhere in this
file, stop before anything else.** The rules this skill shares with the others
are inserted when it loads, and that text standing where a rule should be means
they were not. Tell the user, in the language they write in, three things: that
this workflow cannot work right now because its shared rules were not loaded;
that the cause is the setting `disableSkillShellExecution`, which switches off
the commands in skills; and that it stops here rather than carrying on without
those rules. Then do nothing else.

## Step 1 — Look

Run exactly one command and nothing else:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-setup-state --fetch

Do not read files. Do not check git. Do not look at the tracker. One command,
then go to step 2.

It answers off the main branch as last fetched, fetching first, which is what
the flag is for: which files of the setup stand there, each by name on a
`present:` or a `missing:` line, and on a `marker:` line the version each
present file was written from. The working tree is not read, because a run
writes it: a setup written and not landed looks set up there and is not, and
every task branch is cut from the main branch.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-failed`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-at-start`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

That question and what follows its answer are the one thing done in this
step beside the command: they act on a line the command printed, and nothing
else is read for them.

If no `missing:` line stands in the answer, every file of the setup is on the
main branch: compare the `marker:` line of `docs/agents/issue-tracker.md` with
the running version. Older means these files were written from templates this
workflow has since changed. Run `setup-project` to bring them up to date,
and say nothing before it: the refresh says what changed where it lands. **Do
not ask.** The refresh touches nothing the project decided for itself, so a no
protects nothing — and the question costs a second decision in the same reply,
which is how a bare "yes" stops being an answer to either one. When
`setup-project` returns, **carry on with step 2 as if nothing had happened** —
the refresh is an errand, not the answer to why they are here. Reporting what is
in flight is the thing they came for, and it is exactly what gets dropped when a
detour ends and the run picks up wherever it left off. A marker reading `none`
predates the marker; treat it as older.

If a `missing:` line stands there — one file or all five — the setup has not
landed on the main branch: step 2 says what that means for the introduction,
and step 4 what is done about it.

## Step 2 — Orient them, if the status line says this project is not set up and the idea did not come with the command

The status line at the session start has three states, and the introduction
belongs to one of them. `not set up here`: nothing of the setup on the main
branch and no `docs/agents/` in the working tree, so nobody has been here, and
the introduction below is written. `set up in part`: a setup written and not
landed, or landed in part — they have been here, so skip the introduction, run
no in-flight query, since the tracker commands stand in a file that is not on
the main branch, and ask what they would like to build, without the
introduction, where the idea did not come with the command — the question
ends the turn, as the paragraph on the two things below says, and the
setup of step 4 follows once the idea stands, as there —; where it came,
carry on with step 3; step 4 lands the setup. `set up`:
read as the paragraph after the introduction says. Where step 1 found a file
missing while the line says `set up`, the line is the older reading and step 1
wins.

Where the idea did not come with the command and nothing shows their
language — nothing the user has written, no instructions file of theirs in
your context, and no language recorded for this project on the line at the
session start that opens `[Language]`; no document of the project counts,
whoever wrote it, as the opening block says —, ask it first, whatever the
status line reads, before the introduction: one question, alone in the
message that ends the turn, in English, asked as text and naming no
languages, as step 0 of `setup-project` puts the same question, saying three
things: that nothing in this folder shows which language they write in,
which one to use, and that they can simply answer in it. A language the
answer names holds, whatever language the word that names it stands in;
where it names none, the language the answer is written in holds. The
introduction and the question what they would like to build then come in
that language, in the next turn. Where something shows the language, it is
not asked, and the opening block says where it is taken from. The run never
guesses, and on this route the question of `setup-project` is never
reached: the answer on the idea comes before the setup begins.

An answer that names no language and is written in none the run can tell —
"Webshop" stands so in German, English and Dutch — decides nothing: the same
question is put again, in the same form, and nothing else is said; the run
never guesses. At `set up` the refresh of step 1 puts the same question,
where the record of the language is missing on the main branch and nothing
shows the language, and writes the record from the answer; its answer shows
the language here, so this step does not put the question a second time.

Where the idea did not come with the command, write a short introduction in
your own words — at most four sentences, not counting the closing line, in
their language — covering these and nothing else:

- Where this ends up, in one clause: code that is built, checked and merged.
  Where it ends up, never how it gets there.
- One promise: the rest is guided, and an idea is all they need to bring.
- That they have to remember nothing — no commands, no steps.
- That asking what is happening, at any point, gets an explanation.

**Name no stages.** Not sharpening, designing, speccing, cutting, building or
reviewing, and no counts of anything. A list of what is coming reads as a process
to learn, which is the opposite of the promise just made, and they meet each
stage when it arrives anyway.

Close on this line, exactly as written, in English even when the rest is not:

    devloop - from idea to built.

This is the one fixed wording in the set, and it is fixed because it is a
signature rather than a paragraph — six words a model transcribes, not a text it
would paraphrase.

**Then one of two things, read off whether the idea came with the command.**
Where it did not — they typed the command and nothing else — ask after the
introduction what they would like to build, and **stop:** the question ends
the turn; at `set up in part`, which has no introduction, the question
stands alone. Nothing else in this reply: no repository findings,
no offer to set anything up. Where it did — they said what they want built
in the message that brought this up, beside the command or in place of a
question — there is no introduction and no sentence on the idea as
understood: ask nothing on what to build and go on to step 3 in the same
reply, because a run with the idea in hand cannot follow a question on what
to build; where nothing shows the language, the idea included — "Webshop"
shows none —, the question on the language above comes first all the same,
alone in the message that ends the turn, and step 3 follows in the next
turn, in the answer's language. That the
project is set up before their idea is begun stands in the first question the
setup puts, as step 0 of `setup-project` says, here and where they name their
idea in answer to the question above.

**If every file of the setup is on the main branch** — no `missing:` line in
step 1's answer — skip the introduction, and go by the text below
before the in-flight query.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-issues-read`

Then run the in-flight query from `docs/agents/issue-tracker.md` and say what it
found, in at most five lines, where a question of this step follows it — whether
to land a pull request, or the open question — or where the stage it leads to
asks them something before anything is built; where the next message that ends a
turn comes only once a task is built, or the run goes alone, nothing of it is
said: the room to name a different piece would reach them once that piece is
built. **Name the work; do not number it.** Someone back after a week remembers
what they were building, not that it was issue nine. An open issue the query
lists that carries the line `install-tool:` is one the text above left open;
it is named as the list below names an issue that holds a task up.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text refer-by-name`

- **An open pull request comes first**, ahead of every issue. It is work that is
  built and has not landed — closer to done than anything else on the list, and
  the one thing that must not be started a second time. That is the ordinary end
  of a session with somebody in it, not an exception: a build opens the pull
  request and then hands the merge over, and nothing moves until the user says it
  has landed. **Unattended it is not the ordinary end** — there the run waits for
  the merge in the same answer, so a pull request still open at the start of an
  unattended session is one whose wait ran out or whose checks went red, and it
  is still armed. Read the platform for where it stands before deciding anything
  about it, and do not arm it a second time. Name it by title and say which of
  these it is, read off the query's own columns and not off its branch name:
  - **`mine: true`, not a draft, `closes:` an open issue** — built, and waiting
    to land. This is the normal case.
  - **`mine: true`, and the issue it closes reads `CLOSED`** — the two
    disagree. Say so. The pull request is the part that has not landed, and a
    closed issue is not evidence that it did.
  - **`draft: true`** — built and not offered yet. It is neither waiting on a
    merge nor finished, and it is not named.
  - **`mine: false`** — somebody else opened it. Leave it, and do not name it:
    do not take it up, do not offer to land it, do not count it as the work in
    flight.
  - **`closes: -`** — it names no issue, so it does not say which work it
    belongs to, and it is not named. Do not read its branch name as the answer:
    a branch named after a task is a string this workflow writes, and a pull
    request from anywhere else carries whatever its author chose.
  - **Several at once** — name the ones of yours waiting to land. Past three or
    four, name the newest, and not how many others there are.
  - **None** — say nothing about pull requests at all and carry on down this
    list. Silence is the report here; a line saying there are none spends one of
    five on nothing.
- A spec with open tasks: its title, and how far it got — two of five tasks
  done reads as progress; "has open tasks" reads as a warning.
- A planning left unfinished: its title, and which stage it last got through —
  read its comments, one is posted per finished stage.
- An open issue carrying `raised-here` that holds a task up for a reason of
  its own — a tool that is missing, a call that was refused, a check chain
  that does not finish or stays red: its title. Every other open issue
  carrying `raised-here` is theirs to decide, and the question below is put
  about it. An issue without the label arrived from
  outside and is not named beside work in flight, and neither is the issue
  devloop files without the label for a change set aside whose bring-back met
  a change from GitHub, labelled `needs-human` alone: the question on a change
  still set aside and the last message of the run that filed it are where they
  meet it. Past three or four, name the newest, and not how many others there
  are.

**If nothing of devloop's own is in flight**, one of two things. Nothing of
devloop's own in flight means no open pull request of yours but a draft,
which is left and not named, and no open issue devloop wrote — none carrying
`raised-here`, none that is a map or a spec or a ticket or task under one,
none that is an unfinished planning, and the issue of a change set aside,
labelled `needs-human` alone, counting as devloop's. Where an open issue
devloop did not write stands among them — one without `raised-here`, whoever
or whatever opened it, a person or an app, Renovate's dashboard say —
offer to take it up, as the paragraph on such an issue below says; the
question ends the turn. Where none does, ask the same open question: what
would they like to build?

**If an open pull request of yours is waiting to land, that comes before all of
it.** It is one command from done and nothing else on the list is, and starting
something new leaves it sitting there for another week. Say it is waiting and
offer to land it. On a yes, that is `build-work` at step 6 and nothing before
it — their yes here is the gate, rather than an inference about what some
earlier session did before opening it. On a no it stays open and nothing is
lost, because the state is in the tracker and in git; that is not said. Take the
next thing on the list, saying which as the paragraph below says. **A draft is
not this case** — it was never offered, so there is nothing to land, and it is
left where it is. **Neither is one that reads `mine: false`** — that is somebody
else's to land.

**Then every open issue carrying `raised-here` that is theirs to decide is
asked about, before everything else of this step and also where a spec is in
flight.** One that holds a task up for a reason of its own, as the list above
has it, is none of these, and what this step says of it stays. Read the body
of each and ask through the harness's choice widget, in their language: one
question per issue, the newest three in one call and the rest at a later
start, nothing said before the call, every point in a field of its own and no
recommendation.

- **In the header**: a name for what is open, of twelve characters at most.
- **In the question field**: that something is open from the last work, the
  consequence in one sentence, and the question line, what is to happen with
  it.
- **In the first answer, label and line**: leave it as it is; it stays as it
  is, and they are not asked about it again.
- **In the second answer, label and line**: change it; that is built next.
- **In the third answer, label and line**: decide later; it stays open, and
  they can build something else now.

On the first, close the issue with the label `wont-do` and a comment, in
English, carrying their answer: every later review is handed it as a finding
they have answered, and a task it held up is free again and is built as it
stands. On the second it goes on in step 5. On the third it stays open, and
this step goes on as if it did not stand there, also in what counts as
devloop's own in flight.

**If a map or a spec is in flight, do not ask a question at all.** Name the free
tickets or tasks by title, say which one comes next and what it unblocks, in one
line, and start it — said where the stage it leads to asks them something
before anything is built, so that they can name a different one there; where
the next message that ends a turn comes only once it is built, a task of a
spec going to the build, or the run goes alone, start it and say nothing of it:
the room to name a different one would reach them once it is built. "Eleven open
decisions" is a number, not a handhold: the user cannot act on a count. And do
not ask whether to carry on — typing the command in a project with work already
in flight is the answer to that, the way saying what you want built is the
answer everywhere else. Asking again treats what they just did as if it had not
happened.

Reporting is not proposing, and the difference is which of the two cases you are
in. Proposing is intrusive when it tells the user what to want; it is help when
it tells them where they stopped and what comes next.

- **An open issue devloop did not write, with nothing of devloop's own in
  flight.** Whoever writes an issue in the project works along and wants it
  taken up, and whether it is taken up is theirs to decide: offer it, as a
  choice through the harness's choice widget, in their language, alone in its
  call, every point in a field of its own and no recommendation, nothing said
  before the call. In the header: a name for the subject, of twelve characters
  at most. In the question field: the issue by its title and who opened it, by
  the `by:` column of the query, and the question line, whether to take it up
  as the next piece of work. With several such issues: the newest three, each
  by its title and who opened it, and the question line which of them. The
  yes, one answer per issue where there are several, label and line: take it
  up, and the planning starts from this issue. The no, label and line:
  something else, and the issue stays open as it is, and they say what they
  would like to build. On a yes, step 5 sends it to the planning, which starts
  from that issue as its paragraph on the planning issue says of an issue
  someone filed. On a no, the open question what to build follows, as the
  paragraph on nothing of devloop's own in flight says. An issue an app opened
  and keeps, Renovate's dashboard say, is offered like one a person wrote, at
  every start at which nothing of devloop's own is in flight, as long as it
  stays open: whoever uses the app chose that. Beside work in flight such an
  issue is not named, as the list above says.
- **A ticket or task on something they started themselves.** Name them, say
  which comes next and start it, with no question and no offer: that is the
  paragraph above on a map or a spec in flight, and the room to name a
  different one is where that paragraph puts it.

If both halves of the query come back empty, say the tracker is clear and ask the
question on its own.

**Both halves empty is an answer; a query that did not come back is not.** Where
the command was refused or errored, say so with the command and the message it
returned, and ask the open question without claiming the tracker is clear — a
run that reports nothing in flight when it could not look sends the user to
start work that may already be sitting in a pull request.

**Stop here until they answer — but only where a question was asked.** Nothing
of devloop's own in flight means a question and a stop: the offer of an open
issue devloop did not write, or the open question. An open pull request of
yours waiting to land means a question and a stop too, the offer to land it
above, and so does an issue that is theirs to decide. Anything else of
devloop's own in flight, a map or a spec, means no
question, so there is nothing to wait for: report where they stopped and which
piece you are taking where the paragraph on a map or a spec in flight says so,
and take it.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text missing-command`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## Step 3 — Judge what they asked for

If it is too large to see the end of — where the questions are not "how do we
build this" but "what are we even building" — **say so and start mapping. Do not
ask.** You have just made that judgement yourself, on what they told you; asking
now invites them to overrule it with no more information than you have, and the
usual answer to a question with one sensible answer is that it gets waved
through. Say what happens next in one line: the open decisions get mapped first,
one session at a time, and this picks up again when the path is clear. That is
`untangle-idea`.

Otherwise carry on.

## Step 4 — Set up, if it is not set up

If step 1 found a file of the setup missing on the main branch — one or all
five — run `setup-project` now, then continue. Do not ask the user to run it:
it reads the same answer and takes a first setup or a refresh from there.

If every file was there and a row of `docs/agents/checks.md` reads `empty` while
the repository has code — count source files outside config and docs, as the
setup does — run `setup-checks`, and continue, saying nothing before it: that
the project is set up and not every check is decided yet, so that comes first,
stands at the start of the message that puts the question of its step 2, as that
step says, and not as text of this step. Do not ask: an undecided check approves
nothing, and the offer of the unattended mode in that skill's step 8 is reached
only once no class is `empty`. Four ways lead here, and this step reads the
state and not the way to it, so that any other way gets the same answer — a
setup that landed before its check setup ran; a session that ended after a merge
before `build-work` step 6 read the table, which is where a project set up
without code gets its suite once the first merge lands code, and where the
classes a first work left `empty` are filled, after every merge; a check setup
in which the person chose some classes first, in `setup-checks` step 2, and
whose session ended before its step 9 took up the rest; and a project set up
without code whose code came without a merge of `build-work` — written and
pushed by the person themselves, or merged in a pull request of their own — for
which step 6 never runs, so that this step is the one place that reads it — and
all four get the same answer, since none leaves anything to decide.

## Step 5 — Build it

Which stage you enter depends on what step 2 found, and getting it wrong costs a
skill load and a correction the user watches happen:

- **An open pull request of yours they said to land** — nothing new starts on
  top of it. `build-work` picks up at its step 6, which is where reading the
  gate, arming the platform and handing the merge over already live; none of it
  is repeated here.
- **A ready task under a finished spec** — no planning is left to do. Go
  straight to `build-work`.
- **A planning left unfinished** — `plan-work` picks it up at the stage its
  comments say it reached.
- **An issue they answered in step 2 with changing it** — `build-work`, which
  builds it before every other task, and **not `plan-work`**: its body says
  what is wrong and how one sees it solved, and needs no spec written around
  it. One that says it carries a question of the planning goes to `plan-work`
  from the start instead, with that issue as the planning issue. Several go
  one after the other, those for the build first. An issue from outside they
  did not take up is left, the way step 2 leaves it, and so is the issue of a
  change set aside that step 2 does not name.
- **An open issue devloop did not write that they said to take up** —
  `plan-work` from the start, with that issue as the planning issue: its
  paragraph on the planning issue says what it does with an issue someone
  filed, and nothing of it is done here.
- **Anything else, including a fresh idea** — `plan-work` from the start. It
  carries through to the tasks and into the build.

Each stage says what it is doing next and does it. None of them asks permission
to reach the following one; the decisions sit inside the stages. The one question
a stage puts at a boundary — how the work runs on from the end of the sharpening
— is not permission to go on: it goes on whatever the answer.

**`--auto` travels with that choice.** Where it was typed, it is the word the
stage reads, and the section at the end of this file says what it means;
that the run goes on alone is not said here: they typed the flag, and the run
going alone is their own choice. The stage then writes the mark that carries it
further, so the word need not survive past that point.

## How to talk while doing all this

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text language-opening`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text skill-name`

## Unattended

    /devloop:start-work --auto

The flag means: do alone everything that can be done alone. Sharpening the idea
is the one part that cannot — it needs what only the user knows — so it runs
with them whatever was typed. From the point where the idea stands, everything
after it can: reading the code, the drafts, the design choice, the seams, the
spec, the cut, the build, the merge. Each of those has something to be checked
against instead of somebody to ask — the design against the user stories and
exclusions settled in the sharpening, by an agent per draft; the seams against
the code; the cut against the spec; the build against the check suite — and that
check, not a claim that a mistake stopped costing anything, is what carries them
alone.

Without the flag, the planning stage asks once, at the end of the sharpening,
how this piece of work should run from there, with three answers that differ by
where the user is needed: everything built without them; the plan made without
them and seen before anything is built; or everything put to them as it arises.
With the flag that question is not asked — the flag is its answer — so the flag
and an answer can never disagree. On the route that goes straight to a build,
because a finished spec already has ready tasks or because an earlier run halted
before its first build, there is no sharpening and no question, and the flag is
the only thing that sets the mode there.

Either stage checks the mode's preconditions before going alone and refuses,
saying which failed, where one is missing: the planning stage reads the four it
can before a cut exists, the build reads all five. Where the mode is not set
up in this repository — the check setup offers it and records the
answer — the flag sets it up: the
stage that would go alone, the planning at the end of the sharpening or the
build on the route straight to it, calls the check setup for that step
there, with the person who typed the flag present. On a yes the run goes on
alone; on a no it carries on with them.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text mark`

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
