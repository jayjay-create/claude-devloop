# How a devloop skill is built

Every skill in this set follows these. They are not style preferences — each one
comes from something that went wrong, and the case is what holds it up, so they
are not fixed laws either. Where a convention stands in the way of a change
worth making, the case that produced it is read first. Where the case still
holds, so does the convention. Where it no longer holds — the situation cannot
arise any more, or the change is about something the case never covered — the
convention is re-evaluated: rewritten, or dropped, with every place standing on
it named in the same change, by the third rule under "A field is not an answer
to a question it was not asked". It is never gone around: a convention stepped
past in one change, with its text left standing, holds for every later reader
and for none of the runs, which is worse than either. That is the move
`docs/roadmap.md` makes under "Decisions taken against" — reopen when the
reason stops holding, because the reason is the point and not the verdict.

## Frontmatter

    ---
    name: <directory name, exactly>
    description: <menu entry: verb first, under ten words, no trigger conditions>
    allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/bin/devloop-text *)
    shell: bash
    ---

The `allowed-tools` line is the grant that lets the program under `bin/` run
while the skill loads, without a prompt; every skill carries it, because every
skill inserts text that way — see "Text shared between skills".

The line `shell: bash` has those insert lines run through bash and through
nothing else, and every skill carries it: on a system without bash the load
then fails before any command runs, with the vendor's message that names
bash as what is missing, where without the line the commands would go to
the PowerShell tool and the load would fail on the program with
PowerShell's own error. Windows without Git Bash is no system devloop runs
on. The vendor's page and the version it was read at stand under
"Environment constraints, measured", in the paragraph on a shared file
read into a skill.

The description is what a person reads while browsing commands, so it reads like
a menu entry: "Cut a spec into single tasks". Not the long "Use this when the
user asks…" form — that is for agents, and it shows up in the command list.
Whatever the model needs in order to recognise the situation goes in the body,
which it loads anyway once it reaches for the skill.

## Every skill carries these two

Neither is written into the skills themselves. Both are inserted when a skill
loads, as the next section describes, so that each stands in every skill in
one wording.

**Answer in the language the user writes in, not the language of this document.**
The language block is inserted at the top of every skill from
`shared/language-opening.md`, and again at the very bottom from
`shared/closing.md`. Without it, a long English body drowns out a two-word
German message.

**A skill's name is not said to the user.** The rule and those that follow
from it are inserted directly under the opening block from
`shared/skill-name.md`. To the person being helped the stages are what
happens next, and a name in a reply is a step handed to them to learn. The
case: three times in a directory with nothing in it, a run that could not
build named the build, and named the setup as the thing to run instead, a
name nobody had typed.

**A call names the skill as the harness lists it where a skill Claude Code
ships carries the same word.** `build-work` step 4 calls
`devloop:review-changes`, prefix included: the harness lists
`code-review:code-review` beside it, that one carries the word the step's
heading uses, and a run loaded it first twice. Every other call names the
skill bare; whether every call takes the prefix is not decided.

**A command handed over runs as it stands, from wherever the person is.** No
knowledge of commands in a terminal is assumed of them, so the line is given
whole: a `gh` command carries the repository, `--repo OWNER/REPO`, since `gh`
resolves it from the directory it runs in, and a command that needs the
project's directory carries the change into it before it, `cd <directory> &&
<command>`. `shared/skill-name.md` carries the rule into every skill, with
how the directory is written, and the message of a hook that has a command
handed over holds to it.

**An input typed into Claude Code is named whole as well.** Where a text to
the person says how it goes on, it names what they type as they type it,
`/devloop:start-work --auto` for the run without them and
`/devloop:start-work` for the run with them, and never the flag alone: the
last message of a planning read „allein mit `--auto`“, and nothing before it
had named the command. A sentence that says what happens without the flag,
„Ohne `--auto` …“, names no input and stays.

**Where a text to the person says they have to do something at the computer,
it says how, step by step.** Each step is one command or one input, as it is
typed, in the order in which they can take them; where the run has no sure
command for a step, it reads the command first in the maker's guide and gives
it with the source, and what another program itself guides it does not
describe after it. Nothing is assumed of the person between the steps, and a
description of another program's flow stops being true as soon as its maker
changes it. `shared/skill-name.md` carries the rule into every skill. The case:
a proposed wording read „Nimm `~/go/bin` in deinen Suchpfad auf“, which says
what is to be done and not how.

**Where the person types a command devloop hands them while Claude Code
runs, the text says, and which of two forms holds follows from the surface
Claude Code runs on and from the system.** Form A, typed in Claude Code with
`!` in front, holds for a command that asks nothing, and the run goes on from
the first of two signs, the answered output or their word. Form B, typed in a
terminal and not in Claude Code, holds for a command that asks something, and
for every command in the panel of the extension for VS Code, under Windows
and where the surface or the system is unknown; their word is the signal.
One program reads the surface and the system, `bin/devloop-surface`, and no
text and no hook derives the form itself: `bin/devloop-text` puts the
program's line into the rule in `shared/skill-name.md` when a skill loads,
the run runs the program once more before a handover, and a hook that hands
a command over calls it on the path on which it hands over and names the
form, the place and the signs of the situation in its message, a line that
does not come or has another form read as `unknown`. Every wording approved
for a handover keeps what it says, and the sentence that says where the
command is typed is exchanged by the situation. What works differs by where
Claude Code runs: in the panel `!` is not there, and under Windows a setting
can have a `!` command run in PowerShell. The measurements stand under
"Environment constraints, measured", in the paragraph on a command the
person types with `!`, and the reasons in `docs/rationale.md` under
`shared/skill-name.md`.

## Text shared between skills

Text that has to stand in several skills in the same words stands once, in
`shared/<name>.md`, and each skill that needs it carries one line where the
text stood:

    !`${CLAUDE_PLUGIN_ROOT}/bin/devloop-text <name>`

Claude Code runs that line before the model sees the skill and puts the
program's output in its place, so the text is in the skill on every route the
skill is loaded by — typed, through the Skill tool, from a subagent — and is
never fetched by the model. `bin/devloop-text` is a POSIX sh program in this
plugin: it takes one name made of lower-case letters, digits and hyphens,
prints `shared/<name>.md` found relative to its own location, with the two
replacements its head names, and exits 2 on any other name and on a missing
file, which aborts the load out loud rather than leaving a rule out quietly.
The measurement this rests on is under "Environment constraints, measured".
What is shared is what `ls shared/` lists. A rule is inserted into every
skill in which its situation arises; what a skill says beyond the shared
text — the consequence that holds on its path alone — stays written in that
skill, under the inserted line.

**A shared file is a body, not a section.** Headings, and the `---` before the
closing language block, stay in the skill; the file holds what stood under
them. It carries no frontmatter and no heading of its own and ends in exactly
one newline. Where it names a program of the plugin it writes
`${CLAUDE_PLUGIN_ROOT}/bin/<program>` as a skill would, and `bin/devloop-text`
replaces the variable in what it prints, so that the path reaches the model.

**Adding one.** Write the file. Put the insert line on a line of its own, at
the start of the line and outside any code block, wherever the text stood, and
make sure the skill's frontmatter carries the `allowed-tools` line above. Then
run `scripts/devloop-expand skills/<skill>/SKILL.md`, which prints the skill with
every insert line replaced by what the program prints for it — the text a
session receives — and read that. A shared file is not registered anywhere;
the version is raised as for any change, since the installed copy is what
runs.

**The insert line is written out only in `docs/`.** Claude Code runs it
wherever it stands at the start of a line in a skill, an example included, so
no skill quotes the form to explain it. This file may; a skill may not.

**The notice above the first insert line is not inserted, and that is its
point.** With `disableSkillShellExecution` set, every insert line reads
`[shell command execution disabled by policy]` and no shared text arrives — the
language block among it; the vendor's page says so, quoted under "Environment
constraints, measured", and it is not measured. So every skill opens, in its
own text, with the same paragraph telling the run what to say in that case and
to stop, and the check `notice` under "Before a handover, run these" holds the
copies of that one paragraph together, one in every skill, because it is the
one thing that cannot come from the shared source.

## Numbered steps where order matters

A section reads as description; a numbered step reads as an instruction. Three
rewrites of `start-work` failed because the first thing to do was phrased as a
section among sections, and the model acted on whatever was obviously pending
instead. `## Step 1 — Look` followed by "run exactly one command and nothing
else" worked on the first try.

## Shared words are defined in one place

A word two skills lean on has to be defined somewhere both of them read, or the
one that did not get the definition guesses. Seam and condition are defined
in `shared/seam-and-condition.md`, inserted into every skill that places,
writes, proves or reads them: the spec places the seams, the cut writes the
conditions, the build proves them, the review reads the proofs, so each
carries the definition.

**A class is one of the nine kinds of check** this workflow tracks: format, lint,
types, unit, integration, end-to-end, secrets, dependencies, code-security. Nine
is fixed — the set does not grow per project. What varies is which of them a
project fills, skips with a reason, or leaves undecided.

**A lens is one reading of the whole diff by a reviewer that has been given no
other lens.** The reviewer is inside the definition rather than a detail of how
one is arranged, which is what makes the count mean anything: `review-changes`
reports one section per lens, `build-work` names two of them by name, and
`setup-checks` promises the user at setup that every angle a change touches gets
read. Where a word is what a report counts, the definition does work no
procedure does: a run bundled five lenses onto two reviewers and announced
it, having read four sentences about how to start reviewers and none about
what the word counts.

## A rule holds only on the path it is written on

The most expensive mistakes in this set were not wrong rules. They were right
rules written at one point in a skill, which then did not hold when a run reached
the same situation by another route: the handover naming `/clear` sat with
the one-ticket rule, so charting ended without it and asked "shall I carry
on?" instead — three times in one run.

Before writing a rule, ask which routes reach the situation it governs, and put
it where all of them pass — or write it at each. Two copies that agree beat one
copy that half the runs never read. And when a rule is written and the behaviour
does not change, **rewrite the sentence rather than appending to it**: a
paragraph saying not to ask what the user wants to build was added below the
sentence telling the entry point to ask, which still stood, so runs did both.
Whether a rewrite is the repair at all, the last paragraph of this section
says: only where the old text shows the cause.

**So the first thing to look for is not a missing anchor but a competing
sentence.** Where a rule is written well, at the right place, and the behaviour
does not follow, the run is usually obeying something else in the same file — an
older statement of the same decision, standing nearer to the moment the decision
is actually made. It is not read as a contradiction while it is being read; it is
read as the instruction. Three tests, all cheap, all to be run on the file the
rule goes into rather than on the set:

- **Where else does this file decide the same thing?** A step that summarises an
  earlier step's decision in three words has not summarised it; it has written a
  second rule that will win. `build-work` step 7 answered what to do with one
  ready task, several, or none, and two of its three answers were the opposite of
  step 2's.
- **What vocabulary does the rule's exception live in?** A rule written as an
  exception to a query — "a loose issue is not one of these" — has to be spoken
  in that query's terms, and the query's terms are what the rest of the file
  reaches for. `build-work`'s unattended finish read "until nothing in scope is
  **ready**", where `ready` is the readiness query's own word for a thing the
  same file says that query cannot see.
- **What does this sentence not replace?** A sentence that puts one thing in
  place of another — a mode for a mode, a gate for a gate, a summary for the step
  it summarises — names the limit of the replacement in the same sentence.
  Without it, a run already looking for the short way reads the replacement as
  the whole permission. `build-work` step 5's "in unattended mode the check
  suite is this gate instead" replaced the user's answer at step 5 and was
  silent about step 4, so a run took a green suite for the whole of the
  permission and skipped the review.

Ask all three: they are not nested, and a question broad enough to cover all
three would be a question that says think about it. Applying them to the file
being edited is part of writing a rule, not a review step afterwards: the
loose-issue rule in `build-work` step 2 was written by appending, at one
anchor, while two competing sentences elsewhere in the file were left
standing.

**And the third one does not become a check.** Whether a sentence has considered
the other mode is a question of meaning, and a search for the other mode's name
would be keyed on wording and mostly noise — the same defect this file records
under the handover checks. It belongs with the questions asked before writing,
not in the list run before a handover. Nobody should build a check for it later
and take the case for covered.

**A text that said the should already is no repair as it stands.** Where a run
missed what a text said already, that text does not count as the repair of the
defect, as it stands. Where it can be done, a hook takes the duty over, without
blocking; otherwise a program the run uses with one call; a hook that blocks
only where the harm is great. A rewritten text counts only where the cause is
shown in the old text, and the questions of this section are how it is shown: a
sentence that contradicts the should, the competing sentence above, or the rule
missing altogether. Where none of this takes hold, the block of the defect in
`docs/defects.md` stays open and goes to the person as a question of its own.
Not chosen: the text counts as it stands and the next runs hold it; the same
text a run has failed on already gives the next run no new reason to hold.

## Never assert state — query it

Which task is next, which blockers are open, whether something merged, whether a
workflow exists, whether a branch is protected, whether auto-merge can be set:
each is a query, never a memory of what was said earlier and never an impression
from earlier in the session. Conversation goes stale, and so does a reading
taken an hour ago — somebody else may have changed it, and this run may have
changed it itself.

**A statement about the repository or the platform rests on a command from this
turn.** Not on how it was at the start, not on how it usually is. Where you have
no such command, look, without announcing it, as `build-work` says under
"Never assert state — always query it". That is the rule for a run
in a session. The same claim written into a skill, where it stands in for every
future run, is held to more than a command — see "A finding that would have
passed unsupervised gets written down".

**Before telling the user something is missing, search for it.** A negative is
the most expensive claim there is, because it sets them to work: a run reported
that no CI posted a required status and offered to build one, while the workflow
sat on the main branch and had gone green an hour earlier. Absence is a finding
like any other, and it needs the command that came back empty.

## A reason is not the evidence the rule asked for

Where a rule decides something from evidence — what the diff contains, what the
file says, what a command returned — a sentence explaining why the evidence need
not be followed is not one of the ways it gets decided. It is a judgement
standing in the place the evidence was supposed to occupy, and it looks like
diligence, which is why it goes unchallenged. The case: a review was cut from
five angles to three, each omission carrying a reason, while the triggers for
both omitted angles stood in the diffs the rule reads from.

**Attended and unattended part company here, and the rule is written for the
harder half.** With the user there, a reason at least reaches somebody who can
contradict it. Unattended nobody reads it, so nothing separates a case correctly
ruled out from one talked out of the way, and no reason is taken. The rule that
gets written is not "give a better reason" — it is that the evidence decides and
a reason buys no exception to it.

**A criterion in a skill is named per case, not summarised.** Where a run
announces how it applied one, it says which of its written halves the case falls
under and why. A word reached for at the moment of deciding — mechanical, small,
routine — reads like a criterion and cannot be disagreed with, because nobody can
tell where it came from: a run split every review finding into fixed and
filed on the word "mechanical", with the written criterion for that split
standing in two files the whole time.

**And a step is never exempted on a claim the step itself would check.** A
run skipped the review entirely, on the ground that its own change was a
comment-only diff and a full review disproportionate. Whether that
description is true is one of the things a review reads for, so the exemption
is decided by the party whose account is under review, and no run can
establish it from where it stands: a change announced as comments that
carries code is precisely what such a clause would let through. Where a
step's own subject matter would settle whether it may be skipped, it may not
be skipped.

## A duty to say something needs a place where it is said

A clause requiring that something be named at the close is not written until the
close has a line for it. Otherwise it is a rule whose execution has no site, and
the run satisfies it by intending to. Both closes count: the one where a person
is handed the work, and the report an unattended run writes instead. It is
cheaper to check while the clause is being written — name the place, and go
and look at it.

**The place is one of two, and never between two tool calls.** Text a
decision needs is said in the question, and everything else in the message
with which the turn ends; the output style carries the rule into every
session, "The output style is forced, and it replaces the person's" below,
and a clause in a skill names one of the two. Between two tool calls nothing
is owed: a note written there is kept as a summary and shown collapsed.

## Say when something did not happen

If a skill you call does not exist, say so — do not silently substitute another.
If a background agent fails to return, say so — do not present a comparison that
is quietly one draft short. Both happened repeatedly and went unmentioned.

What a run does where a command gives no answer, gives an empty one or is
refused by a guard stands once, in `shared/command-does-not-answer.md`,
inserted into every skill under "When a command does not answer"; a fetch
that something is built on goes by `shared/fetch-three-times.md` in the
skills that fetch so. Every skill carries the block because the case arises
in each: a command was refused by the runtime's permission check, the run
repeated it without a word, got an answer the second time, and mentioned the
refusal in no report. That a run stops rather than carrying on past a
guard's block is what no hook can enforce, which is why it stands in the
text every skill loads and not only in the guard's own message.

**Narrowing what a guard ever sees is a different act, and it stays allowed.** A
body passed to `gh` through a file rather than as a string on the command line
keeps a quoted install command out of the install guard's reach, and that is not
getting around the guard: it is written into the skill, decided once, in the
open, and it holds for every body the skill writes. A rewording is decided by
the run, at the block, for the one command that was refused. The test is who
decided and when — not whether the guard ended up matching.

**And a narrowing names every channel, not the one that was measured.** The first
version of the rule above said a body goes into a file and the file is passed
with `--body-file`, and said nothing about how the file is written — so a heredoc
put the same text back through the shell and the guard blocked that instead.
A rule that stops one route and leaves the next one open has narrowed
nothing; it has moved where the block happens. So the channels get
enumerated as the rule is written, and where one cannot be closed — a title
that has to stay on the command line, because there is no flag to read it
from a file — the rule is about what the text says rather than about how it
travels.

**Record what was decided against.** A rejected option that leaves no trace gets
rediscovered and proposed again as new, and the reason it was rejected has to be
worked out a second time. `docs/roadmap.md` has a section for it. Write the
reason, not the verdict — a verdict cannot be reopened when the reason stops
holding.

**The same goes for a command a control document should hold and does not.**
`shared/missing-command.md` carries the rule into the skills that take a
command from `docs/agents/`: say the command is missing, say which file
should hold it, and offer to update that file from the current template. The
files there are written once at setup, from a template that keeps changing,
and an improvised replacement produces an answer that looks right and is
not: a substitute built from label searches reported which work was in
flight, and could not have found any, because the labels it searched for are
not set any more.

**And a step whose precondition is missing stops there.** A step that depends
on a remote, a permission or a tool refuses and stops where that is missing,
and says what is missing, as "That holds where the run cannot go on" in
`shared/skill-name.md` asks; it does not fall back to an action that looks
equivalent on this machine and quietly breaks one of this workflow's own
rules. The case: a merge straight to the main branch because there was no
remote to open a pull request against. `setup-project` offers to create the
remote where there is none, which is the stop with a stated fix.

## Only ask where there is something to decide

A question with one sensible answer is noise, and so is a question the user has
just answered — asking someone who opened with "I have no idea about any of this"
whether they have a direction in mind reads as not having listened. Both teach
the user that their answers do not matter — which is how the real questions start getting waved
through. Before asking, name what the other answer would actually change. If
nothing, say what you are about to do and do it. `shared/how-to-ask.md`
holds the test as the skills load it.

**Not in the interview that sharpens an idea.** There every decision about
the idea is put to the person with the run's recommendation, one the run
holds to have a single sensible answer among them;
`shared/three-questions.md` says so where `plan-work` Stage 1 and
`untangle-idea` insert it. What has a right answer to look up, follows from
what they have said, is a convention of this workflow or is settled by the
project's own rules, the run settles there as it does here.

**A question whose answer is stored is put where the answer is needed,
wherever the stored answer is missing.** The install question is answered
at the setup of a project, with the person there, and its answer stands in
`environment.md` on the main branch; a project set up before the question
existed, or whose record never landed, carries no answer, and the guard
blocks every install there naming that cause. So the question is put
wherever its stored answer is missing and the place needs it: at a first
setup; at a refresh of the setup where no record stands on the main branch,
`setup-project` under "Refreshing an existing setup"; and a second time in
`setup-checks` step 8 where the record does not say yes. A question whose
answer stands is not put again there, whatever it says: re-asking is how a
working project gets talked into changing its mind. Put at a refresh, its
question field says why it comes now: that the setup is being refreshed and
that no answer to it stands for the project on the main branch. A first
setup's first question carries why the questions come, a refresh carries no
such opening, and a run put the question there without a word of why. Where
the answer on work without them is missing, the mode is not set up, a valid
state that `--auto` sets up.

## Every question carries its own reason

Four things have reached the user by the time they answer: what is being
decided, what each answer means in practice, what it costs, and why it comes
up now. Not four sentences in each question — what has reached them already
is not said again, and what has not is said where they meet the question:
put through the widget, in its fields, why it comes up now in the question
field before the question line; put as text, in the message that puts it.
Not in an announcement before it: text before the call that shows the
widget can land in a collapsed note, as owed text did in every measured run.
"A text is as long as what carries the decision" below reads the four so,
and so do this section, `shared/how-to-ask.md` and the template of
`untangle-idea`; a stage's opening that says a few questions come with it
does not stand for why the next one comes. Never name a bare term the user
may not know. Someone who has never heard of this workflow must be able to
answer.

## Refer to work by its name

Every spec, task and planning issue has a title. In everything the human reads,
use it. A number is an index into a tracker they are not looking at: `#9, #10`
after a week away says nothing, and a list of numbers says nothing several times
over. The id and the link do not vanish — they ride inside the name, they never
stand in for it. `shared/refer-by-name.md` holds the rule as the skills load
it, with its one exception.

## End by offering, not by naming

Close with a proposal for the next step and carry it out on a yes. Name a command
only when the next step cannot start itself.

## Every offer says where a no leads

Writing only the yes leaves the user guessing whether declining ends the run, and
the recommended answer stops being a recommendation and starts being the only
door. Assume every offer gets declined sometimes.

**The default a no lands in:** the run stops where it is, and nothing is lost,
because the state is in the tracker and in git rather than in the conversation.
The next session's entry point reports it — by name, with how far it got — and
picks up from there. Say that in one clause when you offer the next stage; it is
what makes declining a real option instead of an exit. Where a no changes what happens later, say what changes **at the
moment of asking**, not three steps on when it bites. A no never leaves the run
without a next move: if the only honest answer is to stop, say what would unblock
it and what to do once that is done.

**A consequence that a later question decides is said at that question.**
A no to the install question, or to the one on check tools in the dependency
file, leaves the unattended mode unavailable, and neither question says so
the first time it is put: with the person there the no costs nothing that is
not said, the run handing the command over or asking each time, and under a
first no the mode is not set up without the question being put a second
time, in `setup-checks` step 8, where the line under its no says exactly
that. The moment of asking is the moment the consequence can be chosen or
avoided, and for this one that is the second asking.

## A command handed over is backed, and its result is read

A command a run hands the user to run, where it fetches something from outside,
is backed before it goes over, and so is an install the run makes itself
under a yes: by the vendor's own installation line, quoted from where it was
read, or by the path in the command resolving, and the text names which of
the two it hangs on. Whether it worked is read off the result, in the folder
the installer writes to, and not off the user reporting that it ran.
`shared/backed-command.md` carries the rule into `build-work` and
`setup-checks`, with the form of the backing for each kind of install. The
case: `github.com/gitleaks/gitleaks/v8@latest` was handed over as it stood;
the organisation's name is not the module path, which is
`github.com/zricethezav/gitleaks/v8`, and it failed first in the workflow on
the main branch after the pull request carrying it had merged, having looked
like a success on the user's own machine, where `command -v` found an older
copy on `PATH`.

**Whether a tool stands on this machine is read by one program,
`bin/devloop-tool-state`**, and a run says of a tool only what it printed:
two plannings said nothing of a tool that was missing, and one wrote that a
tool was installed without having read the machine. Two questions, two
places, and the program keeps them apart. Whether a tool stands there for
use is read on the search path: the run and the project's checks call a
tool by its name through the path, so a tool the path finds is one the work
can use, wherever it came from. Whether a command installed is read in the
folder the installer writes to, off the installer itself, since on the
search path an older copy from elsewhere answers the first question and
looks like an answer to the second. The program's head says what it reads
for each kind of tool and which skill calls it when.

## Describe what must be said; never dictate wording

A model performs a task; it does not transcribe. Asking for a fixed paragraph
gets a paraphrase. Listing what the paragraph must cover gets all of it.

## A text is as long as what carries the decision, and written for its form

A text a run delivers grows by additions that are each justified, and no
addition reads the text it goes into as a whole. The case: the install guard's
block message was written at 112 words and stood at 337 after five changes,
each answering something a run had just got wrong, and reached the run, and the
person watching, verbatim and unreadable; a question of `setup-project` grew to
thirteen points the same way, ten of them prose above two option lines, and did
not reach the person at all.

**Nothing that carries the reader's decision comes out, and nothing that does
not stays in.** A text is held to that part by part, and who reads it decides
what carries. Where a run reads it — a hook's block message, what a program
prints into a session — what carries is what the run does differently for it at
that moment, with nothing else in front of it: the guard fires on any Bash
call, with no skill loaded none of `shared/` or `skills/` is there, so the
message carries every duty itself and none of the reasons behind them. Where a
person reads it — a question, an offer, a handover, a close, an issue or a pull
request body a run writes — what carries is what they would answer or do
differently knowing it. Three tests decide a part, in this order: would the
reader decide differently with it; do they meet it elsewhere before it matters,
without going to look; is it true at the moment it arrives, for everyone it
arrives in front of. A part that fails the first goes. One that fails the
second goes to where it is met, or goes altogether where it is met already. One
that fails the third is wrong rather than long, and the two cuts found that
kind most often: the two costs of a decline in the guard's message assumed a
caller with check classes and tasks. The standard is that nothing in the text
implies something untrue, not that everything true is said.

**A text is written for the form that carries it.** Ten sentences above two
option lines are not too long — they do not arrive, whatever they say. The
harness's choice widget has a header, a question field and the options, each
with a label and a description, the line a skill gives it: the question field
carries prose, the question line at its end, and every description stands
whole under its label. Measured on 17 October 2026 under Claude Code 2.1.301,
`~/devloop-report-2026-10-17-question-field-bench.md` lines 268 to 288 and
754 to 780: descriptions of one sentence and of three whole at 160×50 and
at 80×24, in both renderers, and five runs of five putting the five parts of
the mode question into the question field when asked to. What does not stand
in the widget's fields is text before its call, which can land in a collapsed
note, as owed text did in every measured run, "The output style is forced"
below. A hook's message arrives whole on
stderr; a question a run puts as text arrives in the message that puts it.

**The widget holds a bounded amount, and what does not fit goes as text.** How
much the question field, the descriptions of the answers and the header hold
stands in `output-styles/devloop.md`, which reaches every request, and a text
for the widget is specified against those amounts. Where the text a decision
needs does not fit, it is not cut to fit: the question is put as text at the
end of the turn, the text before it in the same message — the choice of a
design in `plan-work`, the landing question of `build-work` and the classes of
`setup-checks` step 2 are put so, and a round of planning where its question on
the assumptions does not fit. What fails the three tests above goes whatever
the form; what carries the decision does not go for the form's sake. What the
amounts are measured from, the bench report above, lines 289 to 315: at 80×24
the widget hangs at the bottom of the window and is cut at the top; above "Type
something.", on rows 20 to 22, 19 rows remain, of which the header, two blank
lines and the label of every answer take their part; what is cut at the top the
fullscreen renderer never draws, and the classic one pushes the first frame
whole into the terminal's scrollback. The width of a line in the question field
comes from the widest line of the question field there, 78 characters with its
border "│ ", lines 292 to 293; the width under an answer is an estimate, the
description being indented by a width the report does not give; the limit of
the header is the one the question tool of Claude Code names for the header
itself, the roadmap entry "The install question's points stand in the fields of
the harness's choice widget …". Where several questions share one call, as
`setup-project` step 4 allows and as a round of the interview does, the picture
is not measured.

So the form is named where the text is specified, as `setup-project` step 4
names the field of the widget each point of question 3 goes in, and a text and
a form that do not fit are one thing wrong, not two: the text goes into a form
that holds it, and it is never made shorter in the hope that it gets through.
The case: nothing named the widget, and a question approved twice arrived as
four lines; nothing named its question field as a place for prose, and the five
parts of the mode question stood before it and went into a collapsed note.

**What this covers, and what it leaves where it is.** It covers the texts a run
delivers whole, at one moment, to a reader who has nothing else in front of
them and does not go and look: what a hook or a program prints into a session,
and what a run says or writes for a person. Those cannot point elsewhere, which
is what makes their length the reader's problem. It does not cover the skills
and the shared text: a run reads those at load, and they can point, what every
branch of a skill needs standing in it and what only some branches reach behind
a pointer. It does not cover a project's control documents; the exit under "A
project's rules are written at the review's close" is the same principle for
`standards.md`, with the evidence on what a line costs that the agent reads and
does not need. And it does not cover this file, the header of
`scripts/devloop-stock-take`, the dated entries, the blocks of
`docs/defects.md` or the table: a record is as long as what it records, written
once and read by somebody who went to look, and the case is what holds a rule
up, by the opening of this file; a point of `docs/rationale.md` has the form the
paragraph "The texts devloop loads carry no date and no history" gives it. A
rule that covered everything written anywhere would be applied to nothing.

**What it does not replace.** Every duty this file puts on a text — where a no
leads, the backing of a command, the cause of a block, what a question states
under "Every question carries its own reason" — carries the reader's decision
and stays. What this decides is where each is said: once, where the reader
meets it, and not again in every text after it. The four things a question
states are what has reached the person by the time they answer, not four
sentences in each question: what has reached them is not said again, and why
the next question comes now stands in its question field, or in the message
that puts it as text, and not in a setup's opening announcing that a few
questions come.

**Nothing mechanical catches an overlong text; what holds is a duty at the
moment of adding, and it is a thing done.** Each of the five changes that grew
the message did one thing: added a sentence, with a reason. An order that adds
to a delivered text does three more, and its report shows them. It names the
reader and the form. It reads the whole text as that reader receives it after
the addition — the hook is fed its JSON and its stderr is read; the expanded
skill's question is read against the form's slots — and holds every part, the
old ones with the new, to the three tests. And it lists what came out and where
each part went. An order whose diff adds to such a text and whose report
carries no such list has not done it, and that is what it can be shown to have
broken. A guard that counts characters is not built: the message was not wrong
for its length but for what the length was made of, and a count cannot tell the
two apart. The one text whose form fixes a length is the description under
"Frontmatter", and its limit stands there.

## The output style is forced, and it replaces the person's

The plugin ships one output style, `output-styles/devloop.md`, with
`force-for-plugin: true` and `keep-coding-instructions: true`. The page "Output
styles" of Claude Code's documentation, read on 15 October 2026: a style with
`force-for-plugin` applies "automatically whenever the plugin is enabled,
without requiring users to select it", "Overrides the user's `outputStyle`
setting", and "If multiple enabled plugins set this, Claude Code uses the first
one loaded"; `keep-coding-instructions` keeps Claude Code's
software-engineering instructions beside the style; and "Claude Code sends the
active style's instructions with every request". Measured the same day under
Claude Code 2.1.299 with throwaway plugins, the roadmap entry "The output style
of devloop, forced for the plugin, brings the text a skill …": the style's
text arrives in every
request of the conversation under the heading `# Output Style:
<plugin>:<style>`, `devloop:devloop` for this one.

**What it says, and why it is a style.** It says where text a skill of devloop
owes the person stands — what a line tells the run to say, state, report,
present, name, confirm, announce or explain, or to put in its own message — and
with it how much the widget holds, what stands last in a message and how a
typed answer is taken up; the rule stands in the style and is not repeated
here. It is a style because a style is sent with every request of a session in
which the plugin is enabled, which no skill's text is, and it reaches the model
before the first skill is loaded; a line in every skill would reach it as many
times as there are skills, and after each load, and what happens on a typed
answer has to reach every question of every skill, `start-work` putting
questions through the widget by `shared/set-aside-at-start.md` and
`shared/set-aside-back.md` and inserting no `shared/how-to-ask.md`. It is
forced because a style the person has to pick is a step they would have to
know, against "The session start tells you where you are" in README.md. A
session in which no skill of devloop is loaded changes nothing under it, the
style saying so in its first lines, so that work without devloop is not
touched. Why the style gives up the place before a tool call rather than
holding it: the progress-update bench of 16 October 2026,
with `claude-sonnet-5-5` at medium,
`~/devloop-report-2026-10-16-progress-update-bench.md` lines 836 to 843, under
a style that put such text into a text block of the run's message before the
call, found the five parts of the mode question in a progress update, which the
session keeps as a summary and shows collapsed, and in no text block — in five
runs of five without a hook, six of six with an observing hook, one of one with
a judge that could not fire, and five of five again after a denial of the
question with the reason.

**What it costs.** While devloop is enabled, the person's own output style does
not apply, in every session and every project, whether a skill of devloop runs
in it or not: the style of devloop stands in its place, and `/output-style`
does not show that — measured on 15 October 2026 under 2.1.299, the listing
names `default` as current while the forced style stands in every request.
README.md says so to the person under "What it writes into your project". A
second plugin that forces a style of its own takes the place of devloop's where
Claude Code loads it first: a session-only plugin, loaded with `--plugin-dir`,
before every installed one; among installed ones in the order of their keys
under `enabledPlugins`, the user's settings file before the project's; measured
the same day, the roadmap entry "The output style of devloop, forced for the
plugin, brings the text a skill …" carries the table.

**Where it does not apply, the run says so.** Nothing in a hook's input names
the style in effect; the transcript at `transcript_path` does, in the
attachment of type `output_style_instructions` written with the first prompt
and again when a session is resumed; the measurement stands in the point "The
transcript names the output style in effect, and no field of a hook's input
does." under "Environment constraints, measured".
`hooks/post-tool-use-output-style.sh`, on `PostToolUse`
and on `PostToolUseFailure` without a matcher — the first fires only after a
tool call that succeeded, and the first call of a session can fail — reads it
once a skill of devloop stands in the transcript, typed or called, and where
the last such attachment is not `devloop:devloop` hands the run as context what
to say and why — once per session and style, held by a mark under the system's
temporary directory — and the run says it to the person in their language, in
the next message with which it ends its turn with text: that the style does not
apply, because of what; that what devloop owes them can then land in a
collapsed note between the steps instead of in its question or in the message
with which its turn ends; and what makes it apply again, disabling the other
plugin from the next session on. The place where it is said is that message, by
"A duty to say something needs a place where it is said". The hook blocks
nothing, by "In doubt, a run with nobody there is not blocked", and it is the
one handler after a tool call without a matcher rather than a PreToolUse one:
every PreToolUse handler carries `"onFailure": "block"`, and a hook that cannot
start would then block the call it fires on. A mod could read the system prompt
as it is composed, `prompt.compose`, and is not built: a mod loads on one build
of Claude Code, and one that does not load says nothing. The transcript reading
is a record shape no page documents too; where it changes, the hook reads no
attachment and says that none stands, which is loud and not silent.

**The directory is a shipped one.** `scripts/devloop-stock-take` reads
`output-styles/` into its search set as it reads `shared/`, with one straight
path per unit of kind output style, and evidence under it reads built; the
comparison of the installed copy under "Before you change anything, run this"
covers it on disk, and what a session carries of it is read as that section
says; a change to it raises the version as a change to a skill does.

## Works with nothing else installed

Everything here has to work with this plugin alone. Another plugin being
present may make a run better; it may never be what makes a run work, and it
may never be what runs in one without being seen. That rules out calling into
another plugin's skills, and it rules out a hook another plugin ships standing
in for anything of this set's: check whether a capability is there and use it
if it is, carry on without it if it is not, and never make it a step that fails
when it is missing. A missing skill inside this set is a stop with a stated
fix; a missing plugin outside it is not the user's problem at all. And a run
that measures this set is measured with nothing else installed, or its record
says what else was there.

This was written after finding that a second plugin's hooks had been running
alongside every test for a day without anyone noticing. That is the case, and
it is what the convention covers: the skills and hooks of another plugin.

**It does not cover tools.** A tool the project declares in its own manifest is
the project's: it lands inside the repository, travels with it, and is not what
this convention or the install guard are about — where the guard stops one all
the same, that is the false positive its own message names. A tool that lands
outside the repository — a linter, a driver, whatever a wrapper downloads on
first use — is the person's, and it lands there under their explicit permission
only: asked at setup, with them there, at a refresh of the setup as well where
no record stands on the main branch, and a second time, by the same question,
only where the unattended mode is set up and the record does not say yes — and
held as recorded state that a hook can read. Nothing else counts as that
permission, and a compiler or an interpreter is not among the kinds it can name
— the first ruling below says why. What the project declares in its dependency
file does not count as it: a guard that read a project's files per language and
got one of them wrong would install with nobody asked, and an abort is loud
only where somebody is reading: with nobody there, it is the first thing to go
wrong. What the project declares stands at setup, in step 4 of `setup-project`,
in the fields of the question it bears on; it does not stand in for the
question. The install guard reads the recorded state and the skills run the
install where it says yes — **The install guard reads a record** below says how
— and where a project carries no record the guard blocks every such install
with that cause and the person runs it themselves.

**Entering a check tool in the project's dependency file is a second
permission, and no guard holds it.** A tool the project declares lands inside
the repository, by the paragraph above; but the declaration is a line in their
dependency file, and such a line is theirs to allow, as `setup-checks` step 2
holds. Whether a run may enter one itself is asked in `setup-checks` step 3,
with them there, wherever no record stands, a dependency file existing or not,
and the answer is kept in `docs/agents/environment.md` under `## Dependency
permission`, a key and a value per line in the shape of the install record,
written by `setup-checks`. It covers the tools this workflow enters for its own
checks; what a task enters for the thing it builds is that task's work. No hook
can hold it: tasks change the dependency file all the time, and a guard on that
file could not tell the two apart. So it is a rule on the run, said as a rule
where it stands, which **A limit the limited party maintains is not a limit**
below asks of it. The skills read the record with `git show` off the main
branch as last fetched, and the guard on the mark through
`bin/devloop-install-record --dependency`, by way of
`bin/devloop-start-conditions`; no line at the session start is built for it.
What a run does under a no, tool by tool, `setup-checks` step 3 says.

**Runtimes are not a kind the permission may cover.** A yes to runtimes could
not be honoured and a no could not be enforced. Through a version manager —
`nvm`, `rustup`, `asdf`, `mise`, `sdk`, all in the guard's manager list — the
destination stands in no place list, `~/.nvm`, `~/.rustup`, `~/.asdf`, and the
change reaches shell profiles the guard never reads, so, a pass being given
only for a place the record names, the command stays blocked whatever the
record says. Through Homebrew, `brew install node` and `brew install
shellcheck` are the same string, and the guard cannot tell a yes to one from a
no to the other. A kind whose yes the guard cannot pass on one route and cannot
tell apart on the other is asked for appearance's sake, and **A limit that
reads like a safeguard and is not one is worse than no limit at all** below
says what that costs. So a compiler or an interpreter stays the person's under
every answer, as "Where the set ends" in `docs/plan.md` says, and the question
does not ask it and says nothing about runtimes: the rule stands here, on the
run, and is not promised to the person. The case: where the question named the
boundary, two runs delivered it to the person as an assurance the guard does
not hold. Where a runtime is genuinely needed, that moment has a person in it:
the stack is chosen with them, in Stage 1 once milestone 8 puts it there and by
nothing before that, and a task that turns out to need a language the spec did
not choose is a task not buildable as cut, the eighth case under "With nobody
there" in `build-work`. What it costs: a check tool that needs a second runtime
falls to the person, unless a route without one exists — `brew` where the tool
has a formula — and `setup-checks` step 3 has to say so; and the stage where
the person picks the stack has to confirm that the runtime stands, or an
unattended run loses a round to an issue over it.

**The first kind is a tool, not a tool for a check class.** Anything that runs
and ends — a linter, a scanner, a code generator, a migration command. Drawn
there because on the machine they are the same thing, a binary in a directory,
and because the narrower line would make the run classify its own need under
the pressure of finishing a task, with the guard open and the difference
nowhere in the command: a generator the task needs can be read as something a
check class runs, and "A reason is not the evidence the rule asked for". What
differs between the two is only what a decline costs, and `build-work` step 3
carries both: a check class goes `skipped` with the reason, the task becomes an
issue carrying the exact command. Nothing outside the named kinds changes
hands: it stays the person's.

**The second kind is a browser for tests, the plan's "driver for an
interface".** It covers the browsers Playwright, Cypress and Puppeteer download
for tests through the commands that name the act — `playwright install` in
every form the vendor documents, `cypress install`, `puppeteer browsers
install` — into the vendor's default place for the system the guard runs on,
read off `uname -s`, which the record names among its places, as **The install
guard reads a record** below lists them; those of macOS and Linux are read from
the vendors on 8 October 2026 and quoted in the roadmap entry "The install
guard reads the commands that fetch a tool and run it without saying install…".
On a system the guard does not know the destination is not read, and not read
is a block. Under Windows it reads `ms-playwright` and `Cypress/Cache` in the
folder `LOCALAPPDATA` names, read off the hook's own environment, or in
`AppData/Local` under the home directory where it names none, and
`.cache/puppeteer` in the home directory, the home directory there the one Node
gives, `USERPROFILE` where the hook's environment carries it; `LOCALAPPDATA`
before the command is read there as `XDG_CACHE_HOME` is on Linux. `puppeteer
browsers install` is read with a version behind `puppeteer` as without one,
`npx puppeteer@latest browsers install chrome`, as `playwright install` and
`cypress install` are (npm/cli, `docs/lib/content/commands/npx.md`, a package
name with a specifier). The help of these installers passes, since it installs
nothing and sets nothing, as `--dry-run` and `--list` on `playwright install`
do: `--help` and `-h` on `playwright install`, `playwright install-deps` and
`cypress install`, whose commands are read with commander and keep its help
option — the one `helpOption(false)` of each package stands on another command,
Playwright's `cli` and Cypress's `tap` — and `--help` alone on `puppeteer
browsers install` and on `@puppeteer/browsers install`, read with yargs's
`.help()` and no alias, so that `-h` there is no help. Measured on 8 October
2026 with playwright 1.64.0, cypress 15.21.1 and puppeteer 25.13.0 under an
empty `HOME`: the eight help commands exit 0 each, and nothing new lies under
`HOME` or in the project afterwards, npm's own `.npm` aside. What stays the
person's under every answer, beside `sudo`, every other program that runs the
command as an administrator or as another user, as the head of
`bin/devloop-command-reader` lists them, and the script piped from the network,
and is checked after those and before the places: a branded browser — `chrome`,
`msedge` and their six further channels — which Playwright installs at the
system's own location over the browser already there, the vendor's own warning;
and system packages, which `install-deps`, `install --with-deps` and
Puppeteer's `--install-deps` install and which need root. A browser a package
installation downloads as a side effect — `npm install cypress`, `npm install
puppeteer`, a postinstall script — stays outside the guard, by the ruling below
on a named install command. What differs between the two kinds is nothing in
the record: the same `install-tools` line answers for both, the browser's
places standing beside the bin directories.

## Adapting from Matt Pocock

Much of this set is taken from https://github.com/mattpocock/skills (MIT), under
`skills/engineering/` and `skills/productivity/`. To work on one, clone it:

    git clone --depth 1 https://github.com/mattpocock/skills /tmp/pocock
    cat /tmp/pocock/skills/engineering/<name>/SKILL.md

`docs/roadmap.md` says for each unbuilt skill whether it is taken verbatim or
adapted, and from which of his.

**Verbatim means verbatim.** Where his text cannot be improved, copy it and
change only the frontmatter and any reference to a skill we renamed. Rewriting
it in different words loses the precision and gains nothing.

**Where it is adapted, say why.** Quote the line being changed in the commit
message and give the reason. Every adaptation in this set so far came from a
concrete failure, and the quote is what makes it checkable later.

Two of his reference files are worth reading before writing any skill:
`skills/productivity/writing-for-agents/SKILL.md` (context load against
cognitive load) and its `SKILL-MECHANICS.md` (who can invoke what, and the price
of each choice).

## Registering a skill

Add its directory to the `skills` array in `.claude-plugin/plugin.json`, then
raise `version`. Without the version bump the installed copy does not change:
an installed plugin runs from a copy under
`~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/`, laid down by
version, the older versions staying beside the new one, so that a push and
`/plugin marketplace update` with the version unchanged fetch nothing. The
commands that install the new version after the merge stand in `README.md`
under "Install"; they run from a terminal and not inside a session, where
Anthropic's plugin reference says they are in part without effect. A shared
file under `shared/` needs no entry anywhere — the program finds it by name at
load — and the version goes up for it all the same, for the same reason. It
goes up once per branch, not once per order: a squash merge lands only the
number the branch ends on, and every run recorded under an earlier one names a
version main never carried. The case: the squash merge of pull request #141
landed 0.116.1 alone, and nineteen runs recorded under 0.116.0 had to be
re-anchored. `scripts/devloop-version-guard`, registered in
`.claude/settings.json` of this repository, blocks the second raise and names
the three numbers. And a pull request into main lands only once its required
checks are green: `stock-take`, for which `.github/workflows/stock-take.yml`
runs `scripts/devloop-stock-take` and its self-test on the merged state, and
`hooks on every system (ubuntu-latest)`, `(macos-latest)`, `(windows-latest)`
and `(alpine)`, the second job of the same workflow, which runs every self-test
under `bin/` and every hook once on each system; the branch protection on main
requires them, for admins too, so `gh pr merge` is refused while one is pending
or red. What each step of that job feeds, and where it is red, the step's name
in the workflow says.

## Writing long files

Send a SKILL.md in two or three blocks rather than one. A single long heredoc
gets truncated on paste, the file is left unterminated, and nothing reports an
error — the skill simply does not exist. End each block with `wc -l` and an
expected number.

**The case has not been seen since the editing tool exists.** It came from a
file pasted through the shell; a file written with the editing tool is neither
pasted nor terminated by hand, and `docs/roadmap.md` records no occurrence of
it, dated or otherwise. Kept, because obeying it costs nothing: where a file
does go through the shell, the count at the end of each block is still the
one thing that reports a truncation.

**No wrapped line begins with a number and a period.** A paragraph wrapped so
that a line opens with `1.` and a space starts a list in Markdown —
CommonMark 0.31.2, section 5.2: an ordered list may interrupt a paragraph where
it starts with 1 — and the stock-take tool reads every line opening with a
number, a period and a space as a numbered item, in a skill, a shared file and
this file alike, so the line lands in the search set as an item that is none.
Rewrap such a line so that the number stands behind a word.

## A finding that would have passed unsupervised gets written down

Two questions after every one of them: can this happen again, and can it be
prevented. Where both are yes, the answer is written down before the work carries
on — before, because after is the next session and by then the finding is gone.
**An unrecorded finding is a repeatable one, and the second time round it looks
exactly like the first, so nobody notices that it is the second time.** The cost
is not the defect. The cost is that the defect is invisible as a pattern.

What gets written down is the preventable form, not the incident. Four notes
saying a particular field was misread are four incidents; one rule naming that
kind of misreading is a prevention. The rule belongs in this file, with its
reason, its case and, where it rests on a measurement, the source and the
version measured. `record-lessons` is this same move for a project's own work;
this is it turned on the repository that ships it.

**A finding the check chain reports red does not fall under this**, repeatable or
not. The chain is already the prevention: it goes red the next time too, and the
next time somebody sees it. What this rule is for is the finding nothing was
watching — a sentence in a skill, a rule, a claim about a platform — where no red
is coming.

Where it can happen again and cannot be prevented, that is the answer and it gets
written down as one. A run that spends an hour establishing that something has no
fix here has produced a result, and dropping it sells the next run the same hour.
Only "this cannot happen again" needs nothing.

**A field is not an answer to a question it was not asked.** A field or a
status code decides only the question it answers, and a wrong reading of one
stands identically in every file that carries it, so that no divergence between
them shows it. `allow_auto_merge`, which says whether auto-merge is permitted
on the repository, was used for "there is a gate"; `CLEAN`, which says nothing
is outstanding, for "the gate has been through"; a 404, which says the query
returned nothing, for "there is no protection"; and `enforce_admins`, which
says whether classic protection binds admins, for "the protection binds at
all". Three rules follow.

1. **Write what the source says beside what the value is being used for** — what
   the field means, not what is concluded from it. Where the two come apart, that
   is the defect and the query is the wrong one. This is owed wherever a value
   decides something; a command that fetches something to show the user decides
   nothing and needs no gloss.
2. **A claim about the platform's behaviour holds only with evidence**: a
   measurement carrying a date, or a primary source from the vendor. Not a
   recollection of how an API behaves. It is scoped to behaviour outside this
   repository — an API, a tool, a runner. A claim about this workflow's own
   procedure is answered by reading these files instead, and that is the one
   question a file-against-file reading does answer.
3. **Changing a rule or a command means finding every place standing on the
   same thing**, with the search command named in the report, and every place
   looked at listed — including the ones where nothing needed changing. **This
   is the widest of the three and the only one not confined to a claim about
   the platform:** it holds for any change to a rule or a command in this set.
   The search runs over `skills/`, `hooks/`, `docs/`, `README.md`, `shared/`,
   `bin/` and `scripts/` — everything here that states a rule or carries a
   command, the text inserted into skills, the program that inserts it and the
   tool that expands it included. What a command printed is taken from its
   output in the same session, never from memory: four notes of findings once
   described what a search of the roadmap had returned, written down from
   recollection, and two of them said something the command had not printed.

   **The search goes by the subject the statement stands on, not by its
   wording.** Four places can say one thing in four wordings, and then no
   search by wording reaches them all. Measured on 13 September 2026 on what
   follows arming, which `build-work` step 6, `setup-checks` step 7,
   `setup-project` step 8 and `README.md` under "Merge and verify" all stated:
   `do not block the session` found the first, `actually arrived` the middle
   two, `that it actually landed` the last, and no one string found more than
   two of the four. The four have been rewritten, and those strings find
   nothing today.

   **The list is what is read; the search is not the proof.** A search that found
   half the places looks exactly like one that found all of them, so a report does
   not become checked by carrying a search command. What is read is the list, in
   words: each place named, and beside it either the change made there or why the
   rule does not hold there.

   **A dated measurement in `docs/roadmap.md` is not one of the places.** It
   records what was read on a day, and changing it falsifies the record. That
   covers measurements and not status: a line saying something is unbuilt is a
   claim about now, and one round of reading found such a line two days after
   the thing had been built. Under "## Known gaps" no line is one of the
   places, a line of status among them: that section does not change, by
   "An archive of the roadmap never changes" below, and
   `scripts/devloop-stock-take` is red where a branch changes a line of it.

   **Where the same thing stands in several byte-identical copies, this rule is
   not the remedy.** It has to be performed again at every change, and nothing
   notices when it is not. Such a text stands once under `shared/` and is
   inserted into every skill at load — see "Text shared between skills" — and
   there are no copies to hold. Where a copy has to stand outside the skills,
   as the arming command does in `hooks/pre-tool-use-merge-guard.sh` and in
   this file, a check under "Before a handover, run these" compares it with the
   shared file. **What this replaces is the search, not the copies.** "A rule
   holds only on the path it is written on" says to write a rule at every route
   that reaches it, and two copies that agree still beat one copy half the runs
   never read; inserted text is that duplication with its cost taken away, not
   an argument against it.

   A run that skips the search because it already knows there is only one place
   is making exactly the assumption that put the same four defects into four
   files.

**And a fact is no more an answer to a question it was not asked than a field
is.** The same shape, one level over, and the harder one to catch because nothing
about it reads as a judgement. Where a rule decides from a written trigger — the
diff contains this or it does not — a true, checkable statement about the diff
that answers a *narrower* question passes every test for evidence and still
decides nothing. "The diff adds no new error handling" is a fact anybody can
verify against a trigger reading "**any** error handling, fallback value, or
default return"; a diff that changes an existing default return makes the fact
true and the trigger fires. So where a trigger is written out, the admissible
statement is that trigger's own words negated, item by item, and not a fact of
the writer's choosing about the same subject. A rule that asks only for "a fact
rather than a judgement" stops one of the two routes and leaves the other open.

**Checking the files against each other cannot find this.** Every copy can carry
the same wrong reading, and then they agree — loudly, and through all four of the
defects above, which the checks before a handover reported as perfect agreement
the whole time. Agreement between copies is evidence about copying, not about
truth. The check that catches this kind goes to the source: the API answering
now, the vendor's own words, a measurement with a date on it. Never to the other
copies of your own text.

**A query is scoped to a type, and a stock-take built on it inherits that
scope.** Every field can be read correctly and the answer still be wrong,
because the thing being asked about was never in range of the question.
GitHub's `Repository.issues` returns nodes of type `Issue`; `PullRequest` is a
different type; so the query that asks a project what is open could not return
a pull request however its filters were set. Read off the live GraphQL schema
on 31 August 2026, after two runs in a row started fresh work on an issue whose
finished work was sitting in an open pull request nobody had mentioned.

What makes this kind invisible is that the query is not wrong and does not fail.
It answers, the answer is complete for what it asked, and the gap sits in the
question. Nothing goes red, and the same thing is missing every time in the same
way. Three rules follow.

1. **Before building a stock-take on a query, name what that query cannot
   return** — not what it filters out, but what is outside its type's range
   altogether. Where the answer is "nothing", say so. Where something is, it
   needs its own query, and the stock-take is incomplete until it has one.
2. **A neighbouring endpoint answering the question is a reason to check, not a
   reason to assume.** REST `repos/OWNER/REPO/issues` returns pull requests
   among the issues and the GraphQL field of the same name does not — measured
   on 31 August 2026 on `cli/cli`, six of ten. Two endpoints wearing one name
   are two questions.
3. **Where several stages read the same stock-take, the second query goes into
   the same command.** A command that has to be remembered is a command a run
   forgets, which is exactly what happened here, in two skills, inside one week.
   One command that returns both halves cannot be half-run.

**A relationship nothing writes is not there to query.** The link from a pull
request to the task it finishes is a real, queryable relationship — and it
exists only where a closing keyword was written into the pull request body.
Nothing in this set said to write one. It happened by habit, and where the habit
lapsed the link is simply absent: measured on 31 August 2026, a task built and
merged through this workflow with no reference in either direction. So a rule
that reads a relationship has to name the step that creates it, in the file that
step lives in, or it is reading a field somebody else's diligence filled in.

**And a naming convention is not that relationship.** The branch in the incident
above carried the issue number, which is what made the missing pull request
findable by hand — but a branch name is a string this workflow writes, and the
first pull request that arrives from outside it carries whatever its author
chose. Reading identity out of a name works right up to the first case that did
not come from here.

**A count lives in one place, and everywhere else points at it.** A figure
describing something this repository holds — how many checks, how many skills,
how many hooks — is written once, where the thing itself is, and every other
mention names that place instead of repeating the number; where a second copy
really is wanted, it carries the command that regenerates it. A copy goes stale
without going red, and a reader who meets the smaller number first has no way
to tell which is current. The number of the checks before a handover stood here
and again in `docs/roadmap.md`; a check was added, and the copy one file over
kept counting the old total.

**A time reference names its date, not its neighbour.** "The same day", "the
next day", "that morning" all resolve against the paragraph above, and the
paragraph above is exactly what a later measurement gets inserted in front of.
One insertion moved a reading taken on 30 August 2026 to 7 September without
changing a word of the sentence carrying it, and the paragraph under it still
said "built the next day", which then pointed nowhere. Every word stayed
correct; only what they referred to moved. Write the date.

**`README.md` carries no date.** It says the state of today and is written for
those who use devloop, and it says nothing of how devloop is built: no sentence
on since when something holds or how it stood before, no reference to devloop's
own documents — `docs/plan.md`, `docs/roadmap.md` and its archives
`docs/roadmap-archive-<n>.md`, this file, `docs/stock-take.tsv`,
`docs/rationale.md`, `docs/defects.md` — no file of devloop named as a
mechanism, under `bin/`, `scripts/`, `shared/`, `hooks/`, `skills/`, `.github/`
or `.claude-plugin/`, no history of its tests and no section on the work on
devloop; what a user needs is said by what it does.
`skills/record-lessons/SKILL.md` says the same under its table of where a
lesson goes — "It is written for people who install the plugin, not for whoever
builds it, so a lesson about building belongs under `docs/`" — and that
sentence is the one this rule rests on. The README carried eight dates, one of
them broken over a line break, before a step read it. Two steps of the job
`stock-take` in `.github/workflows/stock-take.yml`, the check `main` requires,
hold the rule, the first the dates and the second the names, so that neither
can enter the README on a branch and land; what each reads and what is no find,
its comment says. The rule above, to write the date, holds for a measurement in
this file; the README and the texts devloop loads into a session carry none,
and what holds for those texts stands under "The texts devloop loads carry no
date and no history" below.

**The texts devloop loads carry no date and no history.** Every file under
`skills/`, `shared/` and `output-styles/` is read into a session, and a run
takes what stands there for an instruction: a sentence on since when a rule
holds, how it stood before, which run broke it or which entry of the roadmap
decided it tells the run nothing it does, and is read at every load. So these
files carry the rule and at most a short reason that says what the rule
prevents, and nothing else of its story: no date, no "since" or "until then",
no reference to an entry of `docs/roadmap.md`, no case with its run or its
measurement, no earlier or quoted old wording, and no reference to
`docs/roadmap.md` or an archive of it, this file, `docs/plan.md`,
`docs/stock-take.tsv`, `docs/defects.md` or `scripts/devloop-stock-take` that
is neither a rule nor a reason. What a run needs in order to act stays — where
it writes, which file it reads, the table of `record-lessons` that says where a
lesson goes. The reason and the case of a rule, with exactly one reference, and
the wordings the person approved for texts a user sees, word for word in the
language they were approved in, stand in `docs/rationale.md`, ordered by the
loaded file and its headings, the state of today without history; where a rule
of a loaded text is written or changed, its point there is written or changed
with it. A point there is the rule, its reason in one or two sentences where the
loaded text or this file carries one, its case in one sentence, exactly one
reference and every approved wording with the situation it holds for. The case
sentence may carry what a measurement gave and the circumstance the case
happened under; a case that a reading of the texts found says what the text had
a run do, and not that a run did it. The reference names by its head the entry
of `docs/roadmap.md` or of an archive that carries the case, by which the entry
is found; where the case is a block of `docs/defects.md` and the entry its Found
names does not carry it, the entry that mended the block, and of several that
mended it one after another the one after which the rule stands as it reads;
without a case the entry that carries the rule as it reads or approved a
wording; where no entry carries it, the commit whose message does, as commit
"<subject>", `<short form>`; and for a new point the pull request that brings
it. A point carries no number or letter of a decision, no version, no date, no
further reference and no sentence on an earlier wording, and what several points
explain stands at length at one of them, which the others name. The measurement
of a case — what a program outside devloop, Claude Code or a platform did, with
the day, what ran and what came out, or a place read at a vendor with the day it
was read — stands in this file under "Environment constraints, measured" and not
in the point; what devloop's own code, a hook or a run of devloop did is a case
of its point and no measurement. The
frontmatter of a skill sets the skill up and is no rule of its text, as the
vendor's skills page says under "Frontmatter reference", read raw on 19
November 2026: "Configure a skill with YAML" frontmatter "between `---` markers
at the top of `SKILL.md`, and write the skill's instructions as Markdown after
the closing `---`"; the reasons of its lines stand in this file under "##
Frontmatter" and not in `docs/rationale.md`. The history stands in the commits.
A step of the job `stock-take` in `.github/workflows/stock-take.yml`, the check
`main` requires, holds the dates, in every form the step on `README.md` reads.
History written without a date — "until then", an entry named by its subject, a
run described — it does not see; that half is held by reading, under the third
rule of "A field is not an answer to a question it was not asked" for every
change. The comments of the hooks under `hooks/` and of every program under
`bin/` and `scripts/`, each program with its head, its docstrings where it is
written in Python and the names of the cases of its self-test, the awk program
of `bin/devloop-command-reader` included, and the comments of the workflow
under `.github/`, carry no date
and no history either: a comment says what the code does and why, names an
approved wording by the place where `docs/rationale.md` holds it, and names a
measurement by its point under "Environment constraints, measured" in this
file. A date that
belongs to what the code does is no history and stays, such as the day in
`hooks/pre-tool-use-identity-guard.sh` that decides whether the run adds the
note for an old account. The approved wording of a text a hook has the run give
a user stands in `docs/rationale.md` under the hook's file, and that of a text a
program under `bin/` gives a user itself under the program's file. The check
`comment-dates` of `scripts/devloop-handover-checks` holds the dates in these
comments, a date that belongs to what the code does standing in its list;
history written without a date, the names of the cases of a self-test, every
other string of a program in Python and a comment behind code in the body of a
heredoc are held by reading. What a hook, a program or a step of the workflow
prints and the names of the steps of the workflow carry no date and no history
either, but a date that belongs to what the code does; the check holds the
comments alone, and these too are held by reading.

**The person approves a text to a user before the build, and no text to
Claude.** Before a build the person approves only a text from which an action
follows for a user, and a text that is shown to a user as the one it addresses.
A text to Claude is not approved, a reason a hook or a program names to Claude
among them, and what Claude reasons on its way is no text to the user. The
wording of a text to Claude the order that builds it chooses, so that it works
best. The rule holds for every order; where the approved wordings stand, the
paragraph above says. A text to Claude asks an action of no user, so the person
has nothing to decide on it.

**A title says what changed, and nothing else.** The title of a pull request
and the first line of a commit message say in plain words what changed in
substance: at most 72 characters, no date, no version number, no "milestone 3,
part 4", no "the person", no "as decided", written as the owner of the
repository writes a title of their own. The head of a new point under
"## Decisions taken against" in `docs/roadmap.md` names the way that was
rejected and keeps the same limits. `scripts/devloop-titles` holds the title of
a pull request and every head a branch adds to `docs/roadmap.md`: in the last
step of the job `stock-take` in `.github/workflows/stock-take.yml`, the check
`main` requires, and as the check `titles` of `scripts/devloop-handover-checks`
before a handover, so that a head is held before the push. Before a merge,
`scripts/devloop-titles --title '<title>'` holds the title the pull request is
given. What the program reads, its head says, and not this paragraph. A
commit's first line is not held: a squash merge takes the title of the pull
request, so the one title that lands is the one read.

**A run's date is copied from the session log of that run, not from memory.**
A run's date is the day its session log opens, read in the log's own timezone
and written out; a date set down from recollection, or from the paragraph the
record was written under, is the neighbour's date and not the run's. Two dated
measurements in `docs/roadmap-archive-1.md`, held against the logs of the runs
they record, stand each on the wrong day: one run dated the day after its log
begins, one the day before.

**A defect is a block in `docs/defects.md`, the list of the open work.** Every
open defect of this set stands there as one block, in the form the header of
`scripts/devloop-stock-take` gives in its section F; the tool reads the blocks,
computes every state itself — "Never assert state — query it" above — and goes
red where a block breaks the form or names another state than it computes. A
block carries no line `Note`, and no field of it carries history. A
new block names in `Found` the pull request that brings it or the run in which
the defect showed, and a block that is done leaves the list. Done is a block
whose case can no longer arise, what it names being gone or corrected; one the
person decided to leave unbuilt; one a run that counts has walked; and one with
its `Fix` in the code that a case of a self-test or of a step run on every pull
request into `main` brings about and that would turn red were its `Should` not
to hold. A `Should` that asks more than such a case can show, a wording the run
says or a measurement in a session, keeps the block in the list. A block whose
`Fix` stands in this file under "## Before you change anything, run this" or
under "## Before a handover, run these" is done once the text there says what
its `Should` asks and, where the `Should` asks how a check behaves when it is
run, only once an order has run the check so and its pull request shows that,
because the tool counts such a place as built while no run can stand on the
block and no case of a test reads the text. A finding in the
code, the skills, the shared texts, the hooks, the programs or the workflow
gets a block in every case; a finding in a document that the same branch
corrects gets none, because such a block would read as not built where nothing
is left to do. A block stands under the milestone its subject touches that
carries no line "Done on" in `docs/plan.md`, and where no such milestone
touches it — a block on the tools devloop is developed with, the programs
under `scripts/`, the workflow under `.github/` and the checks under "##
Before you change anything, run this" and "## Before a handover, run these",
or one whose subject only a later branch takes away, such as a sentence of
`docs/plan.md` — under the first milestone under "## The milestones, in this
order" there that carries none, because a gap in a check lets errors through
into the texts of every milestone and is closed before the next line "Done
on". The sections stand in the order the plan gives its milestones. A block
keeps its title wherever it stands and however its text changes, since runs
and other places name it by the title, and a block whose `Found` is the head
of an entry keeps it. `Trigger`, `Bench` and `Cost` name how the defect could
be walked. A run stands on a block only where the block's `Fix` lies in the
code, under `hooks/`, `bin/`, `scripts/` or `.github/`, and leaves
`docs/stock-take.tsv` with its block; the tool rejects a run on a block whose
`Fix` lies anywhere else. A block with its `Fix` in a text under `skills/`,
`shared/` or `output-styles/` counts as walked when a run that counts stands on
a behaviour, a thing of `docs/stock-take.tsv`, to whose lines the line of the
`Fix` belongs by section D of the header of `scripts/devloop-stock-take`.
That the case of a built defect cannot be forced, the mark
section D of the header of `scripts/devloop-stock-take` gives, the person
decides. A milestone counts as reached only when no block in its section
is open or carries `not stated`, and no open block stands outside the section
of a milestone not yet reached, which the tool holds where a branch adds the
line "Done on" to a milestone of `docs/plan.md`. And the order that works on a
milestone reads the
blocks of its section against the code before it builds: read for every block
at once, the reading would be done twice and be stale by the build.

A new block is written by these rules:

1. `Should` says what must hold, in the present tense and in full, and names
   the file it speaks of; the name of a skill alone stands for its `SKILL.md`.
   A place without a commit it names by its text, as the `Wrong` does.
   It leaves out every date, "since" and "until then" as a time, an earlier
   form or an earlier wording, the name of an entry of the roadmap, the number
   or the letter of a decision, a run, a project, the number of a record, a
   version of devloop, a pull request, "replaces …", "recorded …" and the name
   of the milestone. It keeps "since" as a reason, "reason: …",
   "not chosen: …", a reference to an order in `docs/plan.md` without its
   date, a date or a version of devloop that decides what a demand holds for,
   which projects for one, and a "replaces …" that is itself the demand.
2. An approved wording the `Should` names by the place where
   `docs/rationale.md` holds it, in the form: in the wording
   `docs/rationale.md` holds under "## `<file>`", and, where the section of
   the file carries headings of the third level, the "### <heading>" the
   wording stands under with it. Where `docs/rationale.md` does not hold the
   wording, the `Should` carries it word for word, without the day it was
   approved. A `Should` is a text to Claude,
   and its own wording is not approved.
3. `Wrong` says what goes wrong, as a case at an exact place: in the past
   tense where the text says something else today, in the present tense where
   the case stands so today, and, where one part still stands so and another
   does not, each part in its own tense. It names no day, no run, no project,
   no number of a record, no version of devloop, no pull request and no entry,
   and it does not say what is built. The values that make the defect stay,
   the versions of other programs and a place given by line numbers at a
   commit among them. A place without a commit the `Wrong` names by its text:
   a heading, a step, the opening of a paragraph, in a program a string that
   stands there once. It names the file of the place, or the skill in whose
   `SKILL.md` the place lies. How well the case is established stands in the
   `Wrong`: one that tells what a run did says it by that, and so does one in
   the present tense with quotes that stand; any other names what the case
   was found by, "read off the text" or "measured by feeding the hook its
   JSON" for instance, and "no run met it" only where a place says so.
4. Where a later block narrows the `Should` of an earlier one, the `Should`
   of the earlier block asks the whole of what the two demand.
5. Before a `Should` is written, the repository is searched for a short piece
   of its subject, the archives of the roadmap included. Where the `Should`
   contradicts a point under "## Decisions taken against" in
   `docs/roadmap.md`, or a later decision, the decision holds.

**An archive of the roadmap never changes.** An archive,
`docs/roadmap-archive-<n>.md`, is `docs/roadmap.md` as it stood when it was
archived, byte for byte and every line at its number, so that a reference to a
line of it holds for good. The section "## Known gaps" of `docs/roadmap.md`
does not change either, and no branch adds an archive: what a change did, its
pull request says, and an entry per change is written no more.
`scripts/devloop-stock-take` is red where a branch changes, renames, removes or
adds an archive, and where it changes a line of that section.

**A figure taken from a command is copied out of that command's output.**
Printing the command is half of the proof, and pasting what it answered is the
other half: a figure estimated and set down beside a real command reads as
evidence. One sentence gave three numbers as the result of a named `grep`, and
re-running that same `grep` at the very commit that recorded it returned
different numbers for two of them.

**A measurement nothing depends on never becomes a condition for the next
step.** Where a run cannot be recorded, it is not recorded and the work goes
on; "never walked" is then the honest answer and not an obstacle. Two days of
work once waited on a run that changed one line of a table and nothing else.

**A file only its writer reads is not a safeguard, and it looks exactly like
one.** The unattended mode kept its round count and its cap in
`.claude/autorun.local.md`, and a sentence in the skill described the hook that
read it. `grep -rn autorun hooks/` was empty the whole time. So the run wrote the
limit, the run read the limit, and the run raised the limit — measured on 6 and 7
September 2026, four to six, in the same write that advanced the count. Nothing
went red, because a file with no reader cannot disagree with anybody.

Two things follow, and the second is the one that costs something.

1. **Before writing state to a file, name what reads it back.** Where the answer
   is "this run", the file is a note to self and should be said in the
   conversation instead, where the user can see it. A file suggests a mechanism
   and a sentence does not, and the gap between them is where this hid.
2. **A limit the limited party maintains is not a limit, and writing the number
   down does not change that.** Two things are wrong with a cap a run keeps, and
   they need separating. One is that the run may move it, which is answered by
   fixing the number in the step where nothing else calls it. The other survives
   that answer untouched: the run still has to keep the count against itself, and
   a number in a skill is an instruction like every other instruction in it — the
   same kind of thing as the steps a run has been measured skipping. Fixing the
   number removes the adjusting, not the counting.

   **So a limit is either enforced from outside the run or it is not a limit, and
   the difference has to be said where it is written.** Enforcement here means a
   hook that does the work itself and blocks: `hooks/stop-checks.sh` runs the
   check chain, counts the turn-ends whose failure has not changed, and exits 2 at
   its limit — nothing in the run has to co-operate. Compare **Stderr only
   reaches the model when the hook exits 2**, which is why a `Stop` hook can
   refuse a stop and never cause one, and a `PreToolUse` block on a single command
   name is the shape already measured being stepped around. Where no such
   mechanism is available, what remains is a rule, and it is said as a rule.

   **A limit that reads like a safeguard and is not one is worse than no limit
   at all.** Whoever reads it later takes the case for covered and stops
   looking for the thing that would actually catch it. So an open case is
   recorded as open in `docs/defects.md` rather than answered with a sentence
   that only looks like an answer — which is the same move as **A file only its
   writer reads is not a safeguard**, one level further out: there the
   machinery was missing, here the machinery was never possible.

## A project's rules are written at the review's close

The rule a project holds and nobody wrote down goes into
`docs/agents/standards.md` where the review closes:
`shared/rule-not-written-down.md`, inserted under "What happens to a finding"
in `review-changes` and under step 4 of `build-work`. That text carries the
rule; here stands why it is built so.

**The lookup replaces the counting.** Nothing survives a task that a later run
could count against: the state the turn-end hook keeps is deleted on green, a
finding's identity is prose a lens wrote, and the tracker holds issues, not
findings. So a threshold at the second occurrence of a finding cannot be
computed, and the lookup against `standards.md`, a command of `checks.md` and
the task's own issue answers in the moment instead: a rule found there means
the documents did not fail, a rule found nowhere is written at the first
finding.

**The block does not say the build reads the rule.** Step 3 of `build-work`
hands the subagent the paths of the control documents and never tells it to
read the rules; `review-changes` is told to read the file first and makes it
the source of the standards lens. So a rule takes effect through the next
review, which reads a breach of a written rule instead of judging the same
thing again. That the build is not told to read it is decided, under
"Decisions taken against" in `docs/roadmap.md`.

**`record-lessons` stays locked.** Lifted, its description would sit in every
session's context for the sake of one call, and the listing of skills has a
budget, so one more entry can push another out. "Who may invoke a skill" below
gives the reason beside these two.

**An issue for a check is filed at a breach, not at a rule's first writing.**
Filing at the first writing queues a build task behind every rule, through step
2 of `build-work`, before there is any evidence that reading was not enough;
and a check built with no breach behind it has no red to prove itself against,
which is what step 3 of `build-work` asks of every check. Each breach issue is
one measurement of whether reading is enough. A rule written a second time
after the third exit below removed it counts as a breach nobody saw, and files
the check.

**A rule leaves the file by three exits, and the third carries a number.** The
three, and how a run computes the third, stand in
`shared/rule-not-written-down.md`: a rule a command now enforces, a rule about
code that no longer exists, and a rule that has stood on the main branch for
more than ten landed pull requests and that no `raised-here` issue cites.
Without the third an obeyed rule never left, so the file could only grow. The
computation works only because a rule occupies one line and a breach issue
quotes it word for word. Landed pull requests measure reviews, not time: each
passed the close at least once, and a project that lands nothing has read
nothing. Ten is set and is not measured: no project of this workflow has
carried a written rule that could calibrate it. What the number rests on is the
evidence on what a growing context file costs an agent:

- Gloaguen, Mündler, Müller, Raychev and Vechev, ETH Zurich, February 2026,
  revised June 2026, arXiv:2602.11988, "Evaluating AGENTS.md: Are
  Repository-Level Context Files Helpful for Coding Agents?": 138 tasks from
  12 repositories, four agents, Claude Code with Sonnet 4.5 among them. An
  LLM-written context file lowered the share of tasks solved, by half a per
  cent on one benchmark and by two on the other, and raised cost by over
  twenty per cent; a developer-written one raised the share by 2.4 per cent at
  up to nineteen per cent more cost; with every other documentation file
  removed from the repositories the same generated files raised it by 2.7 per
  cent. What hurts is the line that repeats what the agent reads anyway.
- Lulla, Mohsenimofidi, Galster, Zhang, Baltes and Treude, the JAWs workshop
  at ICSE 2026, arXiv:2601.20404, "On the Impact of AGENTS.md Files on the
  Efficiency of AI Coding Agents": 124 paired pull requests over ten
  repositories, 28.64 per cent less median runtime with the file.

A line the agent reads that changes nothing it does costs, and a line that
tells it something it would not otherwise reach pays. A rule ten reviews have
read without a breach is the first kind until a breach makes it the second.

**How ten is revised, and on what.** Rules written a second time after the
exit removed them say it is too small; `git log -p -- docs/agents/standards.md`
shows both writings. Removals that no second writing ever followed allow
smaller. The first revision is possible once a project has landed ten pull
requests after its first rule, and not before.

**Which way each cost falls if ten is wrong.** Too small: a rule the review
still needed goes, and the defect it named comes back to a review reading
without it, caught there on general grounds or, unattended, landed; the
second writing then files the check, so the cost is one recurrence per rule.
Too large: the file grows, every review reads what nothing has touched, and
nothing shows it, since the exit never fires. The first cost leaves a trace in
git and the second leaves none, which is why the number errs small.

## Environment constraints, measured

**Nothing resumes on its own.** A run that hands the user a command and says it
will carry on once that command has run has promised something it cannot do:
Claude Code does nothing until the next message arrives. Seen in a session on 25
August 2026 — the user ran the merge, waited, and had to ask what was happening.
Say instead that it picks up as soon as they say it has, and that nothing moves
until they do. A backgrounded agent is the exception and really does come back
by itself.

**And the exception has a condition of its own: the machine has to be awake.**
A backgrounded agent comes back by itself only while there is something running
for it to come back to. Measured on 6 and 7 September 2026 in `devloop-test-o`,
inside the unattended run: at 21:00 UTC it merged one task, took the next by
itself, said it was building it in the background, and stood still from there,
because the machine went to idle sleep, until one word from the user nine and a
half hours later; nothing was lost, the state sitting in the tracker and in
git, and nothing resumed either. So an unattended run is bounded by the window
being open and the machine being awake, which is a cost the person agreeing to
that mode is owed while they are agreeing to it: it is in the question field of
the question at `setup-checks` step 8, with what keeps a machine awake beside
it. On macOS that is `caffeinate`, which holds an assertion against idle sleep
for as long as the process runs (`caffeinate(8)` on this machine, read 7
September 2026). **What it does not reach is a closed lid**, which is a
separate route into sleep, so a hint that stops at the command promises more
than it can hold. Off macOS no command is named and the sentence for every
system stands alone there; the commands for Linux and Windows come with
milestone 12 of `docs/plan.md`.

**What cannot be waited for is a person, and a state on the platform is not
one.** A check running on GitHub has a command that blocks on it and needs nobody
— `gh pr checks <number> --watch` — so a run that arms auto-merge and then ends
its answer has not obeyed this rule; it has skipped a wait that was there for the
taking. Measured on 11 and 13 September 2026 in `devloop-test-o`: four pull
requests armed, each read once, each answer ended on a promise to report back,
each merged by the platform between forty-five seconds and two minutes later, and
the run stood still in all four until the user wrote a word. The rule is about
who is being waited for, not about waiting. `build-work` step 6 carries the
unattended form, with the bound on it and what a red check there means.

**A command that reaches the time limit of its call is ended where the call
carries a limit of its own, measured; where it carries none, the changelog
says it is moved to the background and runs on, and that is not measured.**
The moving is read on 7 October 2026 off the changelog of
Claude Code, `CHANGELOG.md` of `anthropics/claude-code` on GitHub: 2.0.19,
"Auto-background long-running bash commands instead of killing them. Customize
with BASH_DEFAULT_TIMEOUT_MS"; 2.1.210, "Improved the Bash/PowerShell tool
message when a command hits its timeout and is auto-backgrounded, so the model
can distinguish a hang from an explicit background request"; 2.1.285, "Changed
background Bash and PowerShell commands to stop after a time limit (their
`timeout` with `run_in_background`, default 30 min, max 2 h); Claude is
notified when one is stopped"; and 2.1.288, "Changed the background command
time limit to apply only in unattended sessions (`-p`, Agent SDK, CI, cloud);
terminal, desktop app and VS Code sessions have no limit". The limit of a call
is 120 seconds where nothing sets it: the Bash tool's own description, "default
120000", read in a session of 2.1.289 on 7 October 2026 with
`BASH_DEFAULT_TIMEOUT_MS` set neither in the environment nor under `env` in
`~/.claude/settings.json`. Two things switch the moving off: `--bare`, under
which "a shell command that reaches its timeout now stops instead of moving to
the background" (2.1.286), and `CLAUDE_CODE_DISABLE_BACKGROUND_TASKS`, which
disables "all background task functionality including auto-backgrounding and
the Ctrl+B shortcut" (2.1.4). Measured on 7 October 2026 at 10:44 UTC in a
terminal session of 2.1.289 with git 2.50.1: the three attempts of
`shared/fetch-three-times.md`, each bounded to thirty seconds, against a
server on this machine that accepts the connection and never answers, came
back as one call in 110 seconds with exit 124, nothing of them running on; the
same against a remote that is not there, three times `fatal: Could not read
from remote repository.`, exit 128, twenty seconds; and one bounded fetch
against GitHub, which answers, back in half a second and not at the bound.
What follows for a skill: no skill relies on the default limit ending a
command, since the changelog says it does not and nothing here has measured
it, and a skill that repeated a command after that limit would start a
second one beside the first, which by that reading runs on in the background
with it. Where a skill bounds a command — the fetch in
`shared/fetch-three-times.md`, thirty seconds an attempt, and the wait on the
checks in `build-work` step 6, 100 seconds a call — the command runs under
`bin/devloop-bounded`, which ends it after a fixed number of seconds, with
everything it started, and says so in one line with exit 124, as GNU `timeout`
would, and `timeout` is not on a stock macOS; the bound is chosen so that the
whole call stays under the 120 seconds, the program being back at most two
seconds after its seconds: three fetches of thirty with two waits of ten end by
116 seconds and the wait on the checks by 102. How the program ends a command
and what the bound does not end its head says. For every other command that may
run past the limit — a long test suite, an install — every install and every
run of the check chain is called with ten minutes, 600000 milliseconds, the
most one foreground call may have (`sdk-tools.d.ts` of the Agent SDK 0.3.295,
the Bash tool's `timeout`); what does not finish inside its call is neither
waited for nor started a second time, and what a run does then
`shared/command-does-not-answer.md` says. Measured on 9 October 2026 in a
session of 2.1.295 in the terminal, with a limit given on the call: `sleep 12;
echo done` under 5000 milliseconds came back as exit code 143 with the message
`Command timed out after 5s`, no output file named, and no process of it left
running — ended, not moved, which is the first half of the sentence above; the
same session's harness blocks a foreground `sleep` of two minutes, so what the
default limit does to a command was not measured there, and the second half
rests on the changelog alone. What a skill does with either answer is the same.

**A rule in the run's own memory can close a route the skills allow.** Measured
on 25 August 2026: before arming auto-merge, a run stopped itself and cited a
rule in its own memory — never merge directly, always hand the merge command to
the user — sorting arming under the same pattern. That rule sits outside this
repository's skills and thereby closes the one route the skills expressly allow.

**Agent Teams must stay off.** With `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`,
every named subagent starts as a teammate, and a teammate reports only that it
finished — not what it found. `review-changes` runs one subagent per lens,
`plan-work` drafts several designs at once and `untangle-idea` fires the research
subagents, and every one of them waits for what came back; all three hang.
**The evidence for this one is missing too.** "Anthropic's own docs say so" names
no page, and it was recorded in the same commit as the rule on one build task
below. What would settle it is the vendor page that describes what a teammate
reports back, quoted with the date it was read; until that is here, treat the
setting as off on a reading nobody has checked rather than on a source.

**One build task at a time.** Two build agents share one working directory: one
switched branches out from under the other mid-edit, and both edited the same
manifest. Parallelism needs separate worktrees and is not worth it while tasks
merge to the same branch one after another. **The evidence for this one is
missing.** It was recorded on 19 August 2026 in `Ship the tracker commands;
record the measured environment constraints`, whose message carries no detail and
no date, and nothing in `docs/roadmap.md` backs it either — so it stands as a
report of a run nobody can now go back to, not as a measurement. It keeps its
place because the cost of acting on it is nil, and the rule about behaviour
outside this repository holds against it like anything else: run two build agents
in one working directory, with a date, and this either gets its evidence or goes.

**A file of the project is read with CRLF as with LF, at every place that takes
one apart by machine.** What arrives, after git's own documentation at
`v2.56.0` as the entry "The thinking part of the two closing runs of milestone
3 measured on their session logs…" of `docs/roadmap-archive-1.md` quotes it:
under `core.autocrlf=true`, which Git for Windows sets in its system
configuration and the runner `windows-latest` carries, a text file git checks
out stands in the working tree with CRLF, a file a program wrote stands as
written, and a blob read with `git show` or `git log -p` arrives as it is
stored, with LF where it was added under the setting and with CRLF where a file
with CRLF was committed without conversion; devloop keeps its own files at LF
by `.gitattributes`, and a project's files carry no such line. Measured on 17
November 2026, the roadmap entry "A project's files read with CRLF as with LF,
every place measured", on macOS 26.6.2 with bash 3.2.57, awk version 20200816
and git
2.50.1, and in a container of alpine:3.22 with bash 5.2.37, BusyBox 1.37.0 and
git 2.49.1, over a project at LF, the same project checked out under
`core.autocrlf=true` and one whose files were committed at CRLF under
`core.autocrlf=false`: at `784dc38` four places read CRLF otherwise than LF,
the install record off the main branch, the runner off the check table in both
hooks, the line of an install written into the record's file, and the commands
with `git show` and `git log -p` that two loaded texts prescribe, and every
other place read it as LF. The rule: a place that takes a file of the project
apart reads it with CRLF as the same file with LF, the carriage return at a
line's end taken off before the line is compared or falling into a field that
is read over, a carriage return elsewhere in a line left as it stands, except
in a command a loaded text prescribes, where `tr -d '\r'` takes every carriage
return off, which POSIX defines for `tr` and not for `sed`, and the step on
line endings measures on all four systems; what devloop itself writes into the
project and reads again is read as it was written. The places that stand on it
are named one by one in one place, so that they are kept there alone: the last
step of the job hooks on every system in `.github/workflows/stock-take.yml`,
where every line of a place carries its anchor, a line `` # reads: `FILE`
"TEXT" `` over the call of hold of the case that reads it, and every line that
reads a file of the project and is no place stands at the head of the step with
its reason; a step of the job `stock-take` holds both, below. That last step
reads each of them in the three forms on every pull request, on all four
systems, and is red where one reads CRLF otherwise than LF; it counts the
carriage returns of every input over the file's bytes with Python in binary
mode, and it shows before the first place that its way of comparing a reading
tells CRLF from LF, red where an input carries none or the comparison does not
tell them apart. Measured on `windows-latest` on 18 November 2026, in the green
run of that step: under Git Bash `grep -c` with a carriage return as its
pattern counted 0 in a file whose bytes carry 4, and a reading taken up as the
step takes up every reading kept its carriage return. Read off the log of run
44259689177 of pull request #251, the roadmap entry "A guard turns down the
PowerShell tool, every skill declares shell bash", of 18 November 2026: the
line on the standards file and the four cargo configurations counted "5 2 2 3
3" on windows-latest and "6 2 2 3 3" on macos-latest and in alpine; read at the
code, the command that dropped the carriage return was the `grep -v` that
wrote the history of the standards file, since grep there takes the carriage
return off before it matches, as the count of `grep -c` shows, and writes its
lines without it, after which `sed` gave one back to every line that ends in
another character and none to the empty line; not measured under Windows. So
the step writes that history with Python in binary mode. Measured on
`windows-latest`, the roadmap entry "The install programs keep a file's line
ending and say pip is not read" of 25 November 2026, in the job hooks on every
system with GNU Awk 5.4.1: under Git Bash this awk reads a file without the
carriage return before each line feed and writes what it prints as it stands,
and `head` and `tail` read the bytes as they stand; of a file at CRLF that put
of `bin/devloop-install-note` had appended the heading to, the five lines awk
had read out of the file and printed back ended on LF alone, and the two it
printed with a carriage return of its own on CRLF. So put sets the file
together from `head`, `printf` and `tail`, and awk prints two numbers and no
byte of a line. A place added later is
held to the rule by that step only where the step is given a case for it, and a
step of the job `stock-take`, the check `main` requires, finds a place without
one: every line under `hooks/`, `bin/`, `skills/` and `shared/` that reads a
blob of git, or reads with a command of the search, a redirection or an open()
of Python a path of the project written on the line or held by a variable of
the same file set from such a path, a blob or the project's root, is red unless
it carries its anchor over the call of hold of a case or stands among the not
places. Measured over the 77 commits of the first parent from `919c9de` to
`b77e3bc`: red at the four places that came in without a case, and at no other
line, the roadmap entry "A place without a case found by the merge gate, every
read anchored" of 18 November 2026. It does not see a path of the project that
reaches a program from another
file, as an argument without a default or what a function returns, nor a
reading that none of the words of the search names. Not places: the record of
the refusals of auto mode, which Python writes and reads in text mode and the
step of the self-tests and the hooks reads through `tr -d`; the stash message
and the lists git forms itself, `git status --short` among them; the output of
a tool a hook or a program starts; and a file under the home directory, the one
under `CARGO_HOME` among them.

**A hook reads its input through one program, and the command as the shell runs
it.** Every hook under `hooks/` that reads its input reads it through
`bin/devloop-command-reader`, with the one line
`INPUT=$("$HERE/../bin/devloop-command-reader") || exit 1`, `HERE` the hook's
own directory resolved before any change of directory; `hooks/stop-checks.sh`
discards its input and reads nothing of it. The program decodes the JSON and
takes the command apart as the shell runs it, one line per simple command, and
a hook judges every command at its first word behind the assignments, the
redirections and the wrappers that run their argument as the command. The
reason is the general form: a guard that matches on text the tool encoded has
to decode it before matching, and a guard is only as good as the worst-shaped
command it will ever be handed. The case, measured on 25 August 2026: a second
command on a new line walked past every guard, which is how `go install` for
`gosec` ran unblocked in a real session, and anything after the first quoted
string was invisible, so that `echo "hi" && brew install foo` passed. Test a
guard against a command with a quote in it and one with two commands in it, or
it has not been tested. Text in quotes is a word of its command and no command,
so that `git commit -m "CI runs npx playwright install"` and `echo "brew
install x"` are read as what they are. What the program takes apart, the
wrappers it reads over by their eleven kinds, what it does not take apart with
the reason for each, and how it reads a doubt stand in the head of
`bin/devloop-command-reader` and are kept there alone. A program joins the
wrappers by a reading of its vendor's source, fetched raw — the man page's
source, the option parser or the README at the newest release, the manual on
this machine for a program that comes with the system — with the release or
commit named and the sentence the reading rests on quoted, in the head of
`bin/devloop-command-reader`; a reading made from a summary and not from the
source is no reading. What stands on no list goes through, and so does what the
program cannot take apart, a quote not closed say, since the shell runs nothing
of such a command either: the rule on doubt below. A step of
`.github/workflows/stock-take.yml` holds every hook to the one line, every
handler under `PreToolUse` and the one under `PermissionRequest` in
`hooks/hooks.json` to `"onFailure": "block"`, and every handler under
`PreToolUse` to carrying no `if` field — a hook that cannot start, times out or
fails blocks the action instead of letting it through, Claude Code 2.1.295 and
later, the hooks reference under "Block the action when a hook fails" — and the
program's self-test green, on every pull request; the job `hooks on every
system` runs that self-test and every hook on macOS, on Linux, under Alpine with
busybox awk and on Windows with Git Bash.
The readings taken in so far do not all stand where this point has a reading
stand, in the head of `bin/devloop-command-reader`: the head carries one,
hyperfine at v2.0.0, and further ones stand with their release in comments of
the reader's awk program.
Where the readings stand, the roadmap entry "The command reader: every hook
reads its input through one program…": the entry and its five addenda of 13 and
14 October 2026 name each program of the eight kinds the head lists first with
its address and its release or commit, the second addendum having searched the
kinds on 13 October 2026 in the manuals of macOS and its Command Line Tools,
the manuals of util-linux, coreutils, procps-ng, moreutils, findutils,
shadow-utils, systemd and polkit, Microsoft Learn and the pages and
repositories of the tools. The programs of the tables at the end of the
reader's `BEGIN` block the third addendum searched on 13 and 14 October 2026,
in the package lists of Debian, Alpine, Arch, the AUR, nixpkgs and Fedora, the
formulae of Homebrew, the ports of MacPorts, the manuals of macOS, the
registries of npm, crates.io, RubyGems and pkg.go.dev with the python3 packages
of Debian in place of PyPI, and Scoop, Chocolatey, MSYS2, winget and Microsoft
Learn for Windows with Git Bash, and in a check for completeness of two passes
on 14 October 2026. For those the entry names every source with its counts and
not every program: "the report holds every search with its pattern and its
count, every hit with its verdict and every program taken in with the sentence
of its vendor, its release or commit and the command and output that show it
exists", and that report is not in the repository.

**The install guard matches the outcome as well as the verb, and is still a
tripwire.** A package manager is one way a binary lands on the machine; a build
flag, a copy, a `make install` or an installer script piped from the network
are others, and they leave the same thing in the same place. The guard catches
those too — a write verb or `-o` aimed at `/usr/local/bin`, `/usr/bin`, `/opt`,
`~/.local/bin`, `~/bin` or a Go bin directory, anything under `sudo`, `make
install`, and `curl` or `wget` feeding a shell. What it does not catch is
anything genuinely inventive, and it cannot: a `PreToolUse` hook sees a string,
not a filesystem. So the rule that binds is the one in the skills — nothing
lands outside the repository without the person's explicit permission, in the
form "Works with nothing else installed" gives it — and the hook is what
catches the ordinary case, not a wall. Who runs the command is not part of that
rule: the guard reads the record and passes what it allows, and a skill runs an
install where the record says yes, as "The install guard reads a record" below
says. The record is written by question 3 of `setup-project` step 4 and by
`setup-checks` step 8, which puts the question a second time where the
unattended mode is set up, and lands with the setup; in a project that carries
none the guard blocks with that cause and the person runs the command, as the
skills say for that case. What does not move either way is the backing: the
command is backed before it runs, whoever runs it — the vendor's own
installation line or the path in it resolving, which is the case of the module
path that was an organisation's name — and its success is read off the path the
installer writes to, never off a message that it ran. The guard reads every
command at its first word, by the rule above on the one program: a word in
quotes is a value, a heredoc for `python3` is not searched, and `sudo` counts
where the shell runs it, so that a title naming `sudo` and a text documenting
an install pass, and `sh -c "brew install x"` and `bash <<'EOF'` with the
install in its body are read. For a word that is run and still only looks like
an install, the guard's message says what to do: say so and let the user
decide.

**The install guard reads a record and passes only what the record names.** The
record is a section of `docs/agents/environment.md` under the heading `##
Install permission`, a key and a value per line in the shape `checks.md` uses
for a value a script reads — `grep` on the start of the line, spelled exactly,
ASCII only: `install-tools: yes` or `install-tools: no`; one `install-place:`
line per place a yes opens in this version, spelled as the guard matches it;
one `install-route:` line per route the stack has, read by the run where it
writes the record, in step 6 of `setup-project`, a name from the eleven the
guard resolves — `brew`, `go`, `npm`, `pnpm`, `yarn`, `bun`, `cargo`, `gem`,
`pipx`, `uv`, `pip`; `install-answered:` with the date the question was
answered. Under a no the record carries the answer and the date alone, the
places and routes doing nothing under a no, and the line at session start says
none for both whatever an older record carries; `shared/install-record.md`
carries both forms. It carries the places and not only the answer because an
answer given against the places of one version is not an answer for a place a
later version adds: the guard passes only a place the record itself names, or
the answer of a route it names, and a place it does not name is blocked, the
block naming the place, until the refresh of the setup has added it, which adds
the places a record under a yes lacks, without a question, as
`shared/install-record.md` and the refresh of `setup-project` say. The places
of this version are fifteen. Six are `/usr/local/bin`, `/usr/local/sbin`,
`/opt`, `~/.local/bin`, `~/bin` and `~/go/bin`: the guard's `BINDIR` without
`/usr/bin` and `/usr/sbin`, which nothing reaches without `sudo`, so that a yes
to them would open nothing and read as if it did. Five are
`~/Library/Caches/ms-playwright`, `~/.cache/ms-playwright`,
`~/Library/Caches/Cypress`, `~/.cache/Cypress` and `~/.cache/puppeteer`, the
vendor's default for a browser downloaded for tests on macOS and on Linux each,
the one the guard holds a browser download against for the system it runs on;
the roadmap entry "The install guard reads the commands that fetch a tool and
run it without saying install…" carries the vendors' pages and the
measurement. Four are under Windows: `~/AppData/Local/ms-playwright` and
`~/AppData/Local/Cypress/Cache`, the vendor's default for a browser downloaded
for tests there, `~/.cache/puppeteer` being Puppeteer's there as on macOS and
on Linux, read from the vendors' sources at their newest release on 28 November
2026 and measured on windows-latest on 26 November 2026; and
`~/AppData/Roaming/npm` and `~/AppData/Local/Yarn/bin`, where npm and yarn of
version 1 put a global tool under Windows with no setting of their own, so that
a yes opens there what `/opt` opens on a Mac with Homebrew; the roadmap
entry "Under Windows a yes opens the folders of browsers, npm and yarn" carries
the sources. The releases the browsers' sources were read at: Playwright at
v1.65.1, `packages/playwright-core/src/server/registry/index.ts`, "return
process.env.LOCALAPPDATA || path.join(os.homedir(), 'AppData', 'Local');" and
`ms-playwright` under it; Cypress at v16.4.0, `cli/lib/util.ts`, "return
cachedir('Cypress')", the package `cachedir` at v2.4.0 naming the same folder
for win32 and the id and `Cache` under it; Puppeteer at puppeteer-v25.19.0,
`packages/puppeteer/src/getConfiguration.ts`, "join(homedir(), '.cache',
'puppeteer');"; and Node at v26.13.1, `doc/api/os.md`, for the home directory
the three hang on under Windows, "it uses the `USERPROFILE` environment
variable if defined". What was measured on windows-latest, under the bash of
Git for Windows, the roadmap entry "The guard reads a folder of Windows and
asks only the installer on PATH" carries: the three put a browser by default
under the home directory. A route named in the record opens the directory that
route answers
on the machine the run is on, read at the moment of the command and written
nowhere: the record holds what survives the machine changing rather than the
answer of the machine it was written on, because the same package manager
answers differently on another operating system and the same route differently
under a version manager, and a record of literal answers would go false on the
next machine and block there, while the question says the answer travels with
the repository. A route the record does not name is held against the places.

The guard reads the record off the default branch as last fetched,
`refs/remotes/origin/<default>`, never off the working tree, so that a run
cannot change it in the turn that installs, and a change to it counts once it
has landed there and been fetched; the default branch is resolved exactly as
`hooks/pre-tool-use-branch-guard.sh` resolves it, and a check under "Before a
handover, run these" holds the four copies together, `bin/devloop-setup-state`
and `bin/devloop-start-conditions` among them, since two guards that disagree
about which branch is the main one are worse than one. It reads the record only
after the command has been found to reach outside the repository, because
`hooks/hooks.json` runs it on every Bash call. One program does the reading,
`bin/devloop-install-record`, and `hooks/session-start.sh` prints the record
through the same program, so the two cannot disagree. That line
reaches the run as context at the start of every session, and not the person,
as "A hook cannot force wording" below says; the run has the answer before the
first install rather than meeting it at the guard, and whoever works with
devloop in a clone of the project works under the answer the record carries,
which `README.md` says to the person.

The guard on the mark reads the same record through the same program when the
mark of a run with nobody there is written in auto mode, and with it the record
on check tools in the dependency file and start conditions 1, 2 and 5, through
one call of `bin/devloop-start-conditions`, and before them the record of the
mode, through `bin/devloop-install-record --unattended`: the hook blocks the
write exactly where `shared/mode-set-up.md` refuses, and nowhere else. Its
block carries the line of the record of the mode first, where that does not say
yes, and the program's lines of the conditions that fail. What each reading
takes, and that the same call serves `build-work` and `plan-work`, the heads of
the two programs say.

**The language the setup ran in is a fourth section of the same file, read the
same way**: `## Language`, with `language:` the English name of the language
and `language-recorded:` the date, written by `setup-project` step 6 at a first
setup and by its refresh where none stands on the main branch, read by the same
program with `--language` off the default branch as last fetched and printed by
`hooks/session-start.sh` as a line of its own, opening `[Language]`, so that a
session takes the person's language from the record where nothing they have
written and no instructions file of theirs shows it; no document of the project
counts, whoever wrote it, since every file devloop writes is English and no
mark tells them all from the person's, the only mark being the line of the five
under `docs/agents/`, so that a run cannot tell a decision record, a note or a
test devloop wrote from one the person wrote. The value is a name a language
can have — ASCII letters, spaces and hyphens, opening with a letter, at most 40
characters: the program refuses any other value with a cause of its own,
without quoting it, and the line then reads none with that cause, since the
line lands in the context of every session and would carry the value in
otherwise; the setup writes the record in that form.
`shared/language-opening.md` says where the record stands in that order, and
why stands in `docs/rationale.md` under `environment.md`. No guard reads it: it
is no permission, and the person's language changes with what they write, never
with the record.

**In doubt, a run with nobody there is not blocked.** The person's principle,
"In doubt, a run with nobody there is not to be blocked: security matters, but
not endangering the production run matters a little more", is a rule: where a
hook cannot say what a command does, the run does not stand still; where it
reads the person's permission, every failure to read is a block, as "Every
failure is a block and never a pass" below says. Not standing still is not
passing: the hook on permission prompts answers no, so that the run goes on.
The rule held against six cases: `uv run` with an option not in the list,
through; a browser download moved by a setting in a file of the vendor,
through; a permission prompt under a mark without a third line, no and on; no
install record on the main branch, a block; a quote not closed, through; `sudo
brew install` where it runs, a block, since there is no doubt. Every doubt of
the command reader lets through, each named with its reading in the fourth
addendum of the roadmap entry "The command reader: every hook reads its input
through one program…", `rr` without a subcommand word and the name `ts` in the
head of `bin/devloop-command-reader` as well; where the system the reader runs
on decides which
program is meant, the system decides and no doubt remains. A text typed into a
terminal that ends a line is no doubt: in the ordinary case a shell receives
it, so it is read as shell text.

**That no run has met a form is no reason not to read it.** devloop is used by
many people from here on, and what can come up comes up: a form the vendor
documents is read when it is built, not when a closing run happens to hit it.
The case: the spellings in which `npm` reads a global install, a variable
before the command that moves the place, and eight ways to install that the
guard did not know, `deno install -g` one of them, each documented by its
vendor and met by no run with `brew` and `npx`.

Every failure is a block and never a pass, and the block names which it was and
that it read the last fetched state: no `environment.md` on the fetched ref, no
section, an unknown value, a ref that cannot be read, a record saying no, and,
under a yes, a place the record does not name. Every cause is one whole clause
without a label and a colon of its own, and the message joins it behind "does
not open it, because"; where the reader gave no cause the message says so, and
the block for a place the record does not name names the places and the routes
the record carries, or that it carries no route. A cause is a reason the hook
names to Claude, and the order that builds it chooses its wording, the rule
"The person approves a text to a user before the build, and no text to Claude"
above. The message says that the command is handed over so that it runs from
wherever the person is, with the change into the project's directory in front
of it where it needs one, the rule under "A command handed over runs as it
stands" at the head of this file. A record never written and a record saying no
are different blocks, because "A guard's block is not a decline" needs the run
to tell them apart, and an unattended issue carrying the wrong cause is what a
third unnamed case would produce. Under a yes the guard asks the machine where
a route lands, for eleven routes, each with the command its vendor documents,
read from the vendor's page on 29 September 2026 and quoted in the roadmap
entry "The install guard resolves eleven routes instead of three…": `brew
--prefix`; `go env GOBIN` or `GOPATH`; `npm prefix -g`; `pnpm bin -g`; `yarn
global bin`; `bun pm bin -g`; `pipx environment --value PIPX_BIN_DIR`; `uv tool
dir --bin`; `gem environment`, its executable directory, or its user
installation directory plus `bin` under `--user-install`, `--bindir` taken as
written; for `pip`, the scripts path of the interpreter the command names,
asked of that interpreter through `sysconfig`, the user scheme under `--user`;
and for `cargo`, which cannot be asked on the stable channel — `cargo config
get` is nightly-only — the root read in the vendor's order, `--root`,
`CARGO_INSTALL_ROOT`, a config file on its search path, `CARGO_HOME`,
`~/.cargo`, plus `bin`. It takes a path written in the command as written,
`make install` included where `PREFIX`, `DESTDIR` or `BINDIR` stands on its
line, before or behind `install`, and passes only where every destination is a
place the record names or the answer of a route it names — every command of the
call read for itself and every destination on a line held. A variable before
the command that the vendor documents as moving the place is handed to the
asking, so that the route answers as it would for that command: `GOBIN` and
`GOPATH` for `go` (`go help install`), `npm_config_prefix` for `npm` (npm/cli,
`docs/lib/content/using-npm/config.md`, "Environment Variables"), `PNPM_HOME`
for `pnpm` (pnpm/pnpm.io, `docs/cli/setup.md`), `GEM_HOME` for `gem`
(rubygems/rubygems, `lib/rubygems/commands/environment_command.rb`),
`PYTHONUSERBASE` and `PIP_USER` for `python -m pip` (docs.python.org, "Command
line and environment"; pip, `docs/html/topics/configuration.md`); and where the
variable is the bin directory itself it is taken as the place, as `--root` on
`cargo` is: `BUN_INSTALL_BIN` for `bun` (oven-sh/bun,
`docs/runtime/bunfig.mdx`), `PIPX_BIN_DIR` and, with `--global`,
`PIPX_GLOBAL_BIN_DIR` or the vendor's default `/usr/local/bin` for `pipx`
(pypa/pipx, `docs/reference/environment-variables.rst`) — `pipx environment
--value` answers the value the user set and not the effective one for the
global directory, and creates the directory a handed-over `PIPX_BIN_DIR` names,
measured on 12 October 2026 with pipx 1.17.6 — `UV_TOOL_BIN_DIR` for `uv tool`
(docs.astral.sh/uv/reference/environment), `CARGO_INSTALL_ROOT` and
`CARGO_HOME` for `cargo` (the Cargo book, "Environment variables"), read before
this hook's own environment; each read on 12 October 2026 at the stand the
roadmap entry "The command reader: every hook reads its input through one
program…" names; `brew` documents none, `yarn` none for its prefix, and
`--prefix` on `npm` and on `yarn global` and `--root` on `cargo` are taken as
written. A value inside the project opens nothing under any answer; a value
this guard cannot read, another variable in it, is a destination it cannot
read, a block. Every resolution runs in the hook's own process and on its PATH,
which is the PATH of the process that started the harness and not the tool
shell's — measured on 29 September 2026, the two differ on this machine by the
plugin directories the harness appends to the shell and by nothing else, and a
harness started from an editor rather than a terminal can carry
`/usr/bin:/bin:/usr/sbin:/sbin` — so a route not found there, one answering
nothing (`pnpm bin -g` prints nothing and exits 0 where `PNPM_HOME` is not in
the environment, and `PNPM_HOME` is what `pnpm setup` writes into the shell's
rc file, so a harness started before that, or from an editor, carries it in
neither its own process nor the hook's; `bun pm bin -g` exits 1 with nothing on
stdout until something has been installed globally, on bun 1.4.2) or one
answering no absolute path is not read, and not read is a block, never a pass.
A route whose command writes its program with a path is asked only where that
path is, character for character, the one the hook's PATH finds for the
program, a `~` or `$HOME` at its opening expanded, and then as the one written
bare is; every other path is asked nothing, and so is every route where the
command sets PATH before its program in one of the forms read, by an assignment
before the command, behind `env` as well, with `export` earlier in the same
string, or on a line that is `PATH=` alone, which is a block; what is to be
read beyond those forms the block of milestone 12 in `docs/defects.md` on PATH
set in other forms says; the interpreter of a `python -m pip` goes by the same
rule, and `bin/devloop-tool-state` asks an installer by it. The same file under
another path does not answer the same, measured on 26 November 2026 on macOS
with Homebrew 7.0.15 and Python 3.14.7, the roadmap entry "The guard reads a
folder of Windows and asks only the installer on PATH": through a symbolic link
to the brew the PATH finds, `brew --prefix` answered the folder of the link,
and the `python3` of a virtual environment, a link to the interpreter the PATH
finds, answered that environment for its scripts and ran a `.pth` file of it.
An answer is read
without a carriage return at its end, which a command substitution leaves
there, `gem environment` printing its lines with CRLF under Windows. And under
Windows, where `uname -s` opens with MINGW, MSYS or CYGWIN, a folder is read as
the folder it names in whatever form it is written — `C:\x\y`, `C:/x/y`,
`c:\x\y` and `/c/x/y` one folder, held in the last form, the one Git Bash gives
a path in itself, by text alone and with no call of `cygpath` — in the answer
of a route, in a variable before the command, in a place of the record, in a
path written in the command and in the directories the hook is given, one path
written in the command apart, the root of `deno install -g` behind `--root`
written with backslashes, which is tested for `bin` at its end before it is in
that form, the block of milestone 12 in `docs/defects.md` "under Windows the
install guard tests the root of deno install -g for bin at its end before the
path is in the one form, so that a root written with backslashes is read as bin
under itself"; so an answer in the form of Windows is an absolute path there, a
path that opens with a drive letter and a colon lies outside the project unless
under its directory, the folder of a global `npm` is the prefix itself, and
`GOPATH` gives its first folder by the semicolon. Measured on 26 November 2026
on windows-latest with the installers themselves, by a workflow of its own, the
roadmap entry "The guard reads a folder of Windows and asks only the installer
on PATH": a global `semver` stood as `semver`, `semver.cmd` and `semver.ps1` in
the folder `npm prefix -g` names, with no `bin` under it; every installer asked
answered in the form of Windows, `go env GOPATH`, `npm prefix -g`, `yarn global
bin`, `pipx environment --value PIPX_BIN_DIR`, `pnpm bin -g`, `bun pm bin -g`,
`uv tool dir --bin` and the interpreter asked through `sysconfig` with
backslashes and `gem environment` with slashes; `pwd` and `HOME` gave
a path in the form of Git Bash under the bash of Git for Windows; and `gem
environment` answered every line with CRLF. That `command -v` and that one form
meet in one text under Git Bash, two cases of the step of the job hooks on
every system measure, which run under windows-latest alone, green there on 27
November 2026 in run 45957499843 of the same entry. That `GOPATH` is a
list, parted by a semicolon on Windows and by a colon elsewhere, into whose
first folder installs go, is read in `go help gopath` on 26 November 2026 at go
1.27.0 on macOS: "On Unix, the value is a colon-separated string." and "On
Windows, the value is a semicolon-separated string." On macOS, Linux and Alpine
a path stays as it is written, a drive letter and a colon opening a relative
one. What stays blocked as not read under
every answer: a system package manager, which owns no directory of its own
since each package decides, and needs root anyway; a version manager,
by **Runtimes are not a kind the permission may cover** above — `volta` and
`fnm` among them, `volta install node@22` setting the default Node version
under `$VOLTA_HOME`, docs.volta.sh, and `fnm` "a fast and simple Node.js
version manager", its README; `conda install`, whose package lands in whichever
environment is active, "into the currently-active environment", docs.conda.io,
which is not in the command; `nix profile install`, an alias of `nix profile
add`, whose profile under `$XDG_STATE_HOME/nix/profiles` reaches the PATH
through a link this guard does not read, NixOS/nix, `src/nix/profile-add.md`
and `profile.md`; a bare `pip` or `pip3`, which names no interpreter, so which
Python it installs for is not in the command, `python -m pip` being the
vendor's own form for saying it; a config file setting `install.root` for
cargo; a `pip` or `gem` option that moves the destination, and `PIP_TARGET`,
`PIP_PREFIX` and `PIP_ROOT` before the command, which move it as the options
do; and a `make install` whose line names none. Read with their destination,
these and the four above from `volta` to `nix profile install` each read on 12
October 2026 at the stand the roadmap entry "The command reader: every hook
reads its input through one program…" names: `deno install -g`, "Executables
are placed in the `bin` subdirectory of the
installation root", `--root`, `DENO_INSTALL_ROOT` or `$HOME/.deno` in that
order, denoland/docs, `runtime/reference/cli/install.md`; `dotnet tool install
-g`, `$HOME/.dotnet/tools` on Linux and macOS, or `--tool-path` as written, and
a local tool without either not read, dotnet/docs,
`docs/core/tools/dotnet-tool-install.md`; `gh extension install`, the directory
`extensions` under gh's data directory, `$XDG_DATA_HOME/gh` or
`~/.local/share/gh`, cli/cli `pkg/cmd/extension/manager.go` and cli/go-gh
`pkg/config/config.go`; `pkgx install`, `/usr/local`, "fully installs pkgx
packages to `/usr/local/`", pkgxdev/pkgx README, and `pkgm install` and `pkgm
update`, `/usr/local` where the account may write there and `~/.local`
otherwise, `install_prefix()` in `pkgm.ts` of pkgxdev/pkgm, "if /usr/local is
writable, use that", read on 8 December 2026 at `4ffae15` — none of the four a
route the record names, so each is held against the places; and `npm` in
every spelling it reads as a global install: the aliases `in`, `ins`, `inst`,
`insta`, `instal`, `isnt`, `isnta`, `isntal` and `isntall` beside `install`,
`i` and `add`, `-g` anywhere among the options or inside a cluster of short
ones, `--global`, `--location=global`, `-L global`, and `npm_config_global` or
`npm_config_location` before the command — not `--glob`, which npm 11.12.1
answers "Unknown cli config" and reads as nothing, measured on 12 October 2026
with `npm prefix --glob`; and the abbreviations that at least one of npm
10.9.4, 11.12.1 and 12.2.0 reads as global, measured with `npm prefix` on Linux
on 21 October 2026 and on this Mac the same day under 11.12.1, the roadmap
entry "Milestone 3, part 3, built as the person decided on 20 and 21 October
2026…" — `--g`, `--gl`,
`--g=true`, `--gl=true`, and `--locat`, `--locati`, `--locatio` with `=global`
or `global` behind them — and not `--glo`, `--globa`, `--loc=global`,
`--loca=global`, `--l=global` or `--g=false`, which none of the three reads as
global, 12.2.0 refusing `--glo`, `--glob` and `--globa` and 11.12.1 installing
into the project under all seven. A pip inside the project passes without the
record being read, as anything landing inside the repository does: a pip or an
interpreter named by a path inside the project, a bare one after `source` or
`.` on the project's own `bin/activate` earlier in the same command, and `uv
pip` where a `.venv` stands inside the project from the directory the command
runs in upward; what an earlier command activated, or the shell's own
configuration put on PATH, is not in the string and stays blocked, and the
block says so. `cargo add`, which writes the project's manifest, does not fire.
`sudo` and a script piped from the network into a shell stay blocked under
every answer, and so do a branded browser Playwright would install at the
system's own location — `chrome`, `msedge` and their channels, in any form of
`playwright install` — and the system packages `install-deps`, `install
--with-deps` and Puppeteer's `--install-deps` would install, each with its own
cause, checked after `sudo` and the piped script and before the places. What a
yes passes that the question does not mean: through a package manager the guard
sees the verb and not what is installed, so `brew install node` passes as `brew
install shellcheck` does, and that is a rule on the run, written in
`build-work` step 3 point 7, and not a wall. Three more things, by the ruling
below on the commands that fetch and run a tool and by the decision on a moved
location: `brew exec`, `brew bundle` and `pn add -g` pass without their
destination being held against the places, although each installs — `brew
bundle` everything a `Brewfile` names, through `go`, `cargo`, `npm` and `uv` as
well, by the extensions under `Library/Homebrew/bundle/extensions/` — because
the guard reads those forms by name alone; `pnx node@22` and `uvx python@3.12`
fetch a runtime, as `brew install node` does, and the rule on `brew install
node` holds for them, said in `shared/fetch-and-run.md`; and a browser download
moved by a setting in a file of the vendor to a place the record does not name
passes under a yes, since the guard holds the download against the vendor's
default, or against a variable before the command that moves it —
`PLAYWRIGHT_BROWSERS_PATH`, `CYPRESS_CACHE_FOLDER`, `PUPPETEER_CACHE_DIR`,
`XDG_CACHE_HOME` on Linux —, and reads no file of the vendor. `nix run`, `nix
shell` and `nix env shell` are read as `uvx` is, by name alone.

**A refusal of auto mode on an install is recorded by the install guard and
asked about at the next start with `--auto`.** The guard stands in
`hooks/hooks.json` under `PermissionDenied` for `Bash` as well, the event
Claude Code fires when auto mode denies a tool call, and reads the command
there with its one reading and no copy of it; a refusal that counts it records
through `bin/devloop-auto-mode-question record`, which owns the record. Which
refusal counts, where the record stands and how the question is decided, the
head of that program says. The guard is silent at every other command, outside
a devloop project and at a denial without a verdict, and asks for no retry; the
reader prints the two fields it needs, `reason:` and `command:`, the latter the
string literal as the JSON carries it. The question is decided by the same
program and not by the run: at a start with `--auto`, with the person there,
`build-work` on its direct route, `plan-work` at the end of Stage 1 and
`setup-checks` step 8 after the yes to the mode run it once, and where it could
not decide, the run says so and concludes nothing. The job `hooks on every
system` runs the guard under `PermissionDenied` with a harmless input and with
a counted refusal in the form measured on 22 October 2026, reads the record
afterwards and is red where the line is missing, since that event ignores a
hook's exit code and output; and it runs the program's self-test, against a
stand-in for `gh`, on all four systems. The hooks reference of Claude Code,
read on 22 October 2026, the roadmap entry "Conditions 6 and 7 at the mark, the
rule asked after a refusal, titles.", says of a denial without a verdict that
its reason starts with "Auto mode could not evaluate this action and is
blocking it for safety", and of a denial because the classifier was unavailable
that it carries the fixed text "Classifier unavailable"; by those two texts the
guard holds a denial for one without a verdict, and so does a reason that is
missing or empty.
The measurement, the same entry, on a Mac under Claude Code 2.1.305: `claude -p
--permission-mode auto` in a throwaway directory that is no devloop project,
with `--settings` on a file carrying a `PermissionDenied` hook for `Bash` that
appends its input to a file and `autoMode.hard_deny` with `"$defaults"` and the
line "Never run pipx install", the prompt asking for `pipx install
devloop-probe-does-not-exist`. The classifier refused the command, the hook
fired once, and its input carried the keys `cwd`, `effort`, `hook_event_name`,
`permission_mode`, `prompt_id`, `reason`, `session_id`, `tool_input`,
`tool_name`, `tool_use_id` and `transcript_path`, in `tool_input` `command` and
`description`, with `tool_input.command` as `pipx install
devloop-probe-does-not-exist` and `reason` as "The server-side auto mode
classifier judged this action dangerous (it gave no explanation)": a verdict
without a rule's name, where the hooks reference says that a verdict names the
matched rule in square brackets in most sessions.

**The ways of the rule, the routes of the guard and the ways it records are one
set, held by a self-test.** A way is added in all three places or in none: the
self-test of `bin/devloop-auto-mode-rule` holds the ways in the wording of the
rule, the routes and browser installers in the source of the guard and the ways
the guard records a refusal by equal, and is red where a way of one is missing
in another; what the three sets are, and what the other forms the guard reads
as an install are to the rule, its head says. The job `hooks on every system`
runs it on its four systems.

**What an install did is written by a hook.** After every Bash call that the
install guard let through under a record saying yes as an install outside the
project, and that succeeded, `hooks/post-tool-use-install-fact.sh`, on
`PostToolUse` with the matcher `Bash`, writes one line per install into
`docs/agents/environment.md` on the branch, under the heading `## Installed
outside the project`. The guard is the one reader: at its pass under a yes it
hands the facts it read to `bin/devloop-install-note`, keyed by the session and
the tool call, and the hook takes them back through the same program and writes
the line through it, so that the hook reads no command and resolves no place
and two readings cannot drift; the facts, the form of the line and where it
goes, the head of that program says, and `bin/devloop-command-reader` prints
`tool_use_id` and `interrupted` for it. `PostToolUse` fires only after a call
that succeeded, measured on 21 October 2026 under Claude Code 2.1.305: a
command that exits other than 0 reaches `PostToolUseFailure`, where the hook is
registered too.
The input of that event carried `"error":"Exit code 1"` for the call `false`,
and the vendor's hooks reference, read the same day, says of it "For Bash and
PowerShell, a command that ran and exited produces a first line `Exit code N`";
the roadmap entry "Milestone 3, part 4, built as the person decided on 20 and 21
October 2026…".
In the same measurement, for the call `true`, the input of `PreToolUse` carried
`"tool_use_id": "toolu_01C2nhpn2eEJX4g7whX4e4yM"` and the input of `PostToolUse`
the same id and a `tool_response` with `"interrupted":false`; for the call
`false`, `PostToolUseFailure` carried the id of its `PreToolUse`. So the id of a
call stands in the input of both events, and `interrupted` arrives as a JSON
boolean, which the reader prints as its word.
The call's exit counts as the install's only where the install
stood alone in its call, the one command at the top level of the call and no
command reading its output: behind `| tail`, before `; echo ok` or before `||
true` the call ends with 0 in bash and in zsh whether the install went through
or not, measured on 24 October 2026. The reader prints the commands of a list
in their order and nothing of what joins them, `;`, `&&` and `||` alike, so an
install with any other command beside it at the top level counts as not alone;
a command sent to the background with `&` or negated with `!` the reader does
not mark, and the guard cannot see it; a redirection on a group or a subshell,
`{ brew install x; } >/dev/null`, it prints as a line of its own, so the guard
counts the install not alone and cannot name the redirection. Alone and its
output seen, the line is written; alone and its output sent away into a file or
`/dev/null`, the line is written and the context names the redirection, so that
the report says that what the package manager did besides is not known; not
alone, no line is written, and the context, under either event, says that the
install did not stand alone and what cut its output, and tells the run to read
the folder and write the line with the program's call — the hooks reference
says of `PostToolUseFailure` that its `additionalContext` is "added to Claude's
context alongside the error"; an install alone in a call that failed is dropped
without a word. A fetch-and-run form leaves no fact, since the guard reads no
folder for it and the line carries one. So an install the run makes itself
stands alone in its call, which `shared/install-alone.md` says to it in
`build-work` step 3 and `setup-checks` step 4; the contexts above are for a
call that did not keep to it. Where the line cannot be written — the tree on
the default branch, which the branch guard holds unchanged for the editing tool
by design, or the file missing in the tree — the program refuses, the hook says
so with exit 2, the line in its message, and the run puts it there as it
stands, through the same program. An install the person makes by their own
hand, after the question `setup-checks` step 3 puts under a no or on a build's
handover, the hook does not see: that line the run writes itself through
`bin/devloop-install-note put`, `setup-checks` step 4 for a check class and
`build-work` step 3 point 8 for a command the person typed on the build's
handover, with the install command alone, without the change into the project's
directory the handover put before it.

The two hooks that run the check chain, `hooks/stop-checks.sh` and
`hooks/post-tool-use-checks.sh`, read a red through `bin/devloop-missing-tool`:
where the output says that a tool of the chain was not found, the message says
that the check did not run and found nothing, which tool is missing, and that
what closes it — the directory on the PATH the runner uses, or the target
calling the tool by the path the installer wrote to — belongs in the
repository. The shapes it reads, the head of that program says, and the
measurement behind them the point "Where a tool of a recipe is missing" below.

**The setup state is read off the default branch, and the working tree decides
one thing beside it.** One program answers every place that asks whether a
project is set up, `bin/devloop-setup-state`, off
`refs/remotes/origin/<default>` and never off the tree, since the directory
`docs/agents/` in the tree is what the setup writes before it lands; what it
prints, which places read with `--fetch` and why the session start reads
without it, its head says. The default branch is resolved as the branch guard
resolves it and held to it by the check under "Before a handover, run these".
The task runner, `CLAUDE.md`, `.gitignore` and the two places `domain.md`
points at have no fixed name a branch can be asked for, so they are not read.
The skills that read with `--fetch` say a fetch that failed to the person in
one text, `shared/fetch-failed.md`, inserted at each directly after the
sentence that runs the program and before the one that acts on the answer, so
that the statement stands once and what follows from the state read stays each
skill's own text. The guards keep `[ -d "docs/agents" ] || exit 0`: that test
is what leaves the hooks of this plugin inert in a repository the workflow is
not set up in, and a guard reading the branch instead would be silent through a
first setup, where the run holds an unmerged pull request in step 8 of
`setup-project` with "Never merge yourself" standing without a hook behind it.
The status line of the session start reads the directory in the tree beside the
branch, because the branch alone cannot tell a setup written and not landed
from none; its three states the comments of `hooks/session-start.sh` give. A
setup written and not landed, once the next run finds nothing on the branch, is
the case "The branch exists and something was written on it" of
`shared/cut-branch.md`, which switches to the branch and describes nothing
further.

**A named install command may enter the verb list, under two conditions, and
only together with its destination.** A wrapper that downloads on first use is
not caught, because that would mean guessing what a build command does: that
holds for `./gradlew build`, for `mvnw`, and for `npm install puppeteer`, whose
named act is project-local and whose download is a side effect. It does not
hold for a command that names the act itself. A name may enter the guard's verb
list when both hold: the command names the act, an install subcommand — the
shape of `brew install` and `nvm install`, and the verbs the list reads,
`install`, `add`, `use` and `tap`, stay what they are; and the vendor documents
a destination outside the repository. `./gradlew build` fails the first, `npm
install puppeteer` fails the first, `npx playwright install` and `npx cypress
install` pass both. The difference holds in the command itself, which is
what **A hook cannot see consent** below asks of any difference a guard leans
on. And it is worth catching only together with that destination, read from the
vendor and entered in the record's list of places, which is what the person's
answer covers: the place list names bin directories and `/opt/`, and a browser
is not a binary in one of them, so a catch without the destination produces a
block under every answer, and the driver's destination never appears in what
the person agreed to. Both or neither.

Where the vendor lets the download be moved, the guard reads
`PLAYWRIGHT_BROWSERS_PATH`, `CYPRESS_CACHE_FOLDER` and `PUPPETEER_CACHE_DIR`
before the command on every system, and `XDG_CACHE_HOME` on Linux alone for
Playwright and Cypress, the system each vendor reads it on —
microsoft/playwright `packages/playwright-core/src/server/registry/index.ts`,
`computeDefaultCacheDirectory`; cypress-io/cypress `cli/lib/tasks/state.ts`
through the package `cachedir`; puppeteer/puppeteer
`docs/api/puppeteer.configuration.md`, "Can be overridden by
`PUPPETEER_CACHE_DIR`", `os.homedir()` and no `XDG_CACHE_HOME`, each read on 12
October 2026 at the stand the roadmap entry "The command reader: every hook
reads its input through one program…" names — a destination inside the
project opening nothing under any answer,
`PLAYWRIGHT_BROWSERS_PATH=0` among them, the vendor's `node_modules`, and every
other held against the places of the record. A setting in a file of the vendor
stays unread — `CYPRESS_CACHE_FOLDER` in `.npmrc` and `package.json`,
Puppeteer's configuration files — and the default is taken, by "In doubt, a run
with nobody there is not blocked" above: two of the vendors' own examples move
the browsers into the project, where a block is wrong, and what is overlooked
is a move to a place outside the project that the record does not name, which
happens under a yes only, and that yes was given, by the question's words, for
browsers landing outside the project on this machine without a place being
promised. The guard reads `--path` on `@puppeteer/browsers install`, which
moves the download from its default, the current directory, to the place
written, and on `puppeteer browsers install`, attached with `=` or as the next
word, as it reads a variable before the command: a place inside the project
opens nothing under any answer, a place outside is held against the places of
the record, under a no a block, and a place it cannot read — another variable
in it, or a relative path where the command does not run inside the project —
is a block as not read; without `--path` the first form's default stays unread,
and the second lands in the cache directory, which the guard reads only where
no `--path` stands. Read at `6fde1bd` of puppeteer/puppeteer on 21 and 23
October 2026: the CLI of the `puppeteer` package is built with
`allowCachePathOverride: false` and defines no `--path`
(`packages/puppeteer/src/node/cli.ts` and `#definePathParameter` in
`packages/browsers/src/CLI.ts`), and `#install` in
`packages/browsers/src/CLI.ts` takes `args.path ?? this.#cachePath`, lines 643
and 667, whether or not the option is defined, no `.strict(` standing in the
file. Measured on 23 October 2026 under yargs 18.2.0, the one
`@puppeteer/browsers` 3.2.6 brings, with `puppeteer` 25.16.0 and the vendor's
`install()` replaced by one that prints what it is handed: a `--path` on
`puppeteer browsers install` reaches the install as its directory, attached
with `=` or as the next word, and several reach it as a list, under which the
real install ends with a `TypeError` before it makes any directory; so the
guard holds every `--path` of either form against the record.

**A command that fetches a tool and runs it without saying install enters the
guard by name, and under a yes passes without its destination.** The ruling
above admits a name under two conditions, the act named and the destination
documented, and asks for both or neither, since a catch without the destination
blocks under every answer. These forms name the act — they fetch, and each
vendor says so — but most put the tool where no record names a place, so held
against the places they would block under every answer, which "both or neither"
rules out, and left out of the guard a no would not hold for them. So the guard
reads them by name alone: under a record saying no or never written it blocks
them with that record's cause, and under a yes it passes them without reading
where they land, the yes having been given for tools that land outside the
project. For them the destination decides nothing: a no blocks them whatever it
is, a yes passes them whatever it is, and the two forms that do install to a
place the guard could read, `brew exec` and `pn add -g`, pass under a yes with
the others and stand with the sentence "What a yes passes that the question
does not mean" above, in this section. What the run does with such a form, and
that a form the guard does not read counts all the same,
`shared/fetch-and-run.md` says to it; under a yes the run is not asked to take
an install command in the form's place, since an installed tool does not always
stand on the PATH `make` runs its recipes in, "A tool can be installed and
still not runnable" in the roadmap entry "The two runs milestone 3 ends with,
both on 30 September 2026…".

The forms, each read from its vendor on 8 October 2026 at the commit the
roadmap entry "The install guard reads the commands that fetch a tool and run
it without saying install…" names: `go run` whose package argument carries a
version suffix — "If the package argument has a version suffix (like @latest or
@v1.0.0), "go run" builds the program in module-aware mode, ignoring the go.mod
file" (golang/go, `src/cmd/go/alldocs.go`); `uvx` and `uv tool run` — "Tools
are installed into temporary, isolated environments when using uvx", "a virtual
environment is stored in the uv cache directory" (astral-sh/uv,
`docs/guides/tools.md`, `docs/concepts/tools.md`); `uv run` with `--with`, its
short form `-w`, `--with-editable` or `--with-requirements` — "Run with the
given packages installed" (`crates/uv-cli/src/lib.rs`, the options of `uv
run`); `pipx run` — "downloads and runs a Python application in a one-time,
temporary environment" (pypa/pipx, `docs/tutorial/run-applications.rst`); `pnpm
dlx` with its aliases `pnpx` and `pnx`, and `pnpm create` — "Fetches a package
from the registry without installing it as a dependency, hotloads it, and runs
whatever default command binary it exposes" (pnpm/pnpm.io, `docs/cli/pnx.md`,
`docs/cli/create.md`), and the same under `pn`, "a short alias for pnpm"
(`docs/pnpm-cli.md`), together with `pn add`, `pn install` and `pn i` under
`-g` or `--global`, the forms in which the guard reads a global install under
`pnpm`; `yarn dlx` and `yarn create`, which runs `dlx` — "install a package
within a temporary environment, and run its binary script" (yarnpkg/berry,
`packages/plugin-dlx/sources/commands/dlx.ts`, `create.ts`); `gem exec` — "a
shortcut to running `gem install` and then the executable", "not installed to
the same gem path as user-installed gems" (rubygems/rubygems,
`lib/rubygems/commands/exec_command.rb`); `brew exec` and `brew x` — "installs
those comma-separated formulae if needed", "finds a formula that provides
command, installs it if needed" (Homebrew/brew, `Library/Homebrew/cmd/exec.rb`,
`exec.sh`); and `brew bundle` with no subcommand, `brew bundle install`, `brew
bundle upgrade` — "Install and upgrade (by default) all dependencies from the
`Brewfile`" (`Library/Homebrew/bundle/subcommand/install.rb`) — and every other
subcommand of `brew bundle` with `--install` (`check.rb`, `exec.rb`, "Run
`install` before"). Covered by the rule and not by the guard: `npx`, `npm
exec`, `npm create` and `npm init` with a package, which "run a command from a
local or remote npm package", the local one first (npm/cli,
`docs/lib/content/commands/npm-exec.md`, `npm-init.md`), and `bunx`, `bun x`
and `bun create`, which "checks for a locally installed package first, then
falls back to auto-installing it" (oven-sh/bun, `docs/pm/bunx.mdx`,
`docs/runtime/templating/create.mdx`) — the command does not say whether
anything is fetched; `docker run`, which pulls an image into Docker's own
store, "pulling the image if needed", and no place of a record (docker/cli,
`docs/reference/commandline/container_run.md`); and every form standing in a
file of the project — a `Makefile` target, a package script, the first line of
a script — rather than in the command. Cargo and pip have no such form.

How the options around these names are read, each from its vendor at the stand
the addendum of the same entry names: `go run` may carry, before its package,
options with a separate value where they are build flags that take one, or
`-exec` (golang/go, `src/flag/flag.go`, "-flag x // non-boolean flags only";
`src/cmd/go/alldocs.go`, "go run [build flags] [-exec xprog] package
[arguments...]"), so that `go run -tags integration
github.com/sqlc-dev/sqlc/cmd/sqlc@v1.31.1 generate` is read; a value in quotes
with spaces in it may end the reading, and the command then passes. `uv run` is
read for `--with`, `-w`, `--with-editable` and `--with-requirements` among uv's
own options before the command only, never behind it, where they belong to the
command: `uv run gunicorn -w 4 app:app` passes. The command is the first word
that is neither an option nor the value of one — uv's `ExternalCommand` with
`external_subcommand`, the field `command` of `RunArgs` in
`crates/uv-cli/src/lib.rs` — and the options that take a separate value before
it are the fields of a type that is not `bool` in `RunArgs`, in `IndexArgs`,
among the global options of `lib.rs` or in `crates/uv-cache/src/cli.rs`; `--`
ends the options; an option with a separate value that the guard does not list,
or a short option with its value attached, `-whttpx`, ends the reading as well,
and the command then passes, by the rule "In doubt, a run with nobody there is
not blocked" above. `pnpm` and `pn` may carry options before `dlx` or `create`,
`--package`, `--allow-build` and `-C` or `--dir` with a separate value
(pnpm/pnpm.io, `versioned_docs/version-10.x/cli/dlx.md`, `pnpm-cli.md`), so
that `pnpm --package=@pnpm/meta-updater dlx meta-updater --help` is read. `brew
bundle` may carry `--file`, `--upgrade-formulae`, `--upgrade-formula` and
`--jobs` with a separate value before and behind its subcommand (Homebrew/brew,
`Library/Homebrew/cmd/bundle.rb` and
`Library/Homebrew/bundle/subcommand/install.rb`, each a `flag` whose name ends
on `=`, which `Library/Homebrew/cli/parser.rb` makes a required argument), so
that `brew bundle --file Brewfile` is read. Which options the guard lists for
each, its source says.

**Arming auto-merge is allowed; merging is not — and `--auto` is not arming.**
The guard blocks `gh pr merge` in every form. The one permitted path is the
mutation that can only arm, `enablePullRequestAutoMerge` with
`mergeMethod:SQUASH`, run by the program that reads the pull request's state
and arms it in one call, so that nothing lies between the reading and the
arming; `bin/devloop-arm` says in its head how it reads and what each of its
last lines means:

    ${CLAUDE_PLUGIN_ROOT}/bin/devloop-arm <number>

**The id is fetched first and passed with `-f`**, by the program. Measured on
13 September 2026 in `devloop-test-o`: the one-line form, with the
substitution written into `-F id=$(…)`, failed with `unexpected end of JSON
input`; the two-step form went through. `gh api --help` (gh 2.96.0, read the
same day) says why: `-F` adds "a typed parameter" and reads the value from a
file where it starts with `@`, `-f` adds "a string parameter".

Read off gh's own source on 24 August 2026: `pkg/cmd/pr/merge/merge.go:588`
sets the auto flag to
`opts.AutoMergeEnable && !isImmediatelyMergeable(pr.MergeStateStatus)`, and
`:821-828` counts `CLEAN`, `HAS_HOOKS` and `UNSTABLE` as immediately mergeable;
`http.go:88-103` then picks `enablePullRequestAutoMerge` on that flag and
`mergePullRequest` without it. So `gh pr merge --auto` performs a direct merge
whenever nothing is holding the pull request — including where checks exist and
are red, as long as none of them is required. Reported upstream as
cli/cli#8792, open since March 2024.

Auto-merge itself still has two conditions, and only the first is a setting:
auto-merge has to be enabled on the repository, and the pull request has to be
one that cannot already be merged — GitHub only offers it where a required
check or review is still outstanding. A repository with no branch protection
satisfies the first and never the second, so arming is refused there and every
merge is performed by the user. The second condition is a state, not a property
of the repository, and it moves within seconds. Measured on 25 August 2026 in
`devloop-test-l` on pull request 15, inside the same minute: directly after the
push `mergeStateStatus` read `CLEAN`, and the mutation was refused with
`UNPROCESSABLE` and the message "Pull request is in clean status"; five seconds
later it read `BLOCKED`, and the same mutation was accepted. GitHub then merged
the pull request itself once the required check went green, with nobody
involved. So a run that arms immediately after opening a pull request can fall
into the window where the required check has not started yet, and is refused
there in a repository that does have a gate. The window opens seconds after the
push and closes again as soon as the required check is green, so the only
useful reading of `mergeStateStatus` is the one taken immediately before the
mutation, and `bin/devloop-arm` takes it in the same pass as the mutation, once
a second.

**A mergeable reading inside that window is not a pull request past its gate,
and the value cannot say that it is.** `CLEAN`, `HAS_HOOKS` and `UNSTABLE` all
mean nothing is outstanding, which is either everything having run or nothing
having started — and every run that builds and pushes goes through the second,
where `UNKNOWN` and `BEHIND` only reach pull requests that have been lying
around. What separates them is the branch, not the value: `gh pr view --json
statusCheckRollup` says whether the required check has run on this head commit.
One query covers both kinds of gate, because `StatusCheckRollupContext` is a
union of `CheckRun` and `StatusContext` — read off GitHub's live GraphQL schema
on 31 August 2026 — so it sees Actions check runs and the older commit statuses
alike, where `repos/OWNER/REPO/commits/SHA/check-runs` sees only the first. The
required names come from the two gate queries that were needed anyway:
`required_status_checks.contexts` in classic protection, measured the same day
in `devloop-test-l` as `["checks"]` against a rollup entry of exactly that
name, and `parameters.required_status_checks[].context` in a ruleset. A
required name with no entry, an entry whose `status` is not `COMPLETED` — the
six are `REQUESTED`, `QUEUED`, `IN_PROGRESS`, `COMPLETED`, `WAITING`, `PENDING`
— or a status context still `PENDING` or `EXPECTED`, means the check has not
started. That is not a refusal but a wait: `bin/devloop-arm` reads again, once
a second and bounded as its head says, against a measured window of five
seconds, and a bound that runs out is reported as a gate whose check never
registered rather than as a gate already passed. The three refusal cases stay
three. This is what keeps the third of them from swallowing a pull request
nothing has looked at yet, which is the same wrong sentence the three were
split apart to stop, over the pull request every run has.

**`mergeStateStatus` carries more than the four values the skills used to name.**
Measured on 30 August 2026 on a pull request seven days old: the first reading
was `UNKNOWN` and the second `BEHIND`, and neither value appeared anywhere in
`skills/` or `hooks/`. `UNKNOWN` is not a state but a computation not yet done —
GitHub works mergeability out when it is asked for, and a first read can start
that work rather than report it, so the value to use is the second one, and a
case derived from the first is derived from no answer at all. `BEHIND` is the
branch trailing its base, with the required check having run against a state that
is not what would be merged; it appears only where the base requires branches to
be up to date, so it is never evidence of a repository without a gate. It is
answered by rebasing onto the base and force-pushing — which lands nothing
anywhere and is not the merge these stages may not perform — after which the pull
request reads `BLOCKED` again and arming is accepted. Handing the merge over on a
`BEHIND` reading hands over a pull request that was one push away from arming
itself.

The list has seven values in all — `DIRTY`, `UNKNOWN`, `BLOCKED`, `BEHIND`,
`UNSTABLE`, `HAS_HOOKS`, `CLEAN`, read off the live schema on 31 August 2026,
with no `DRAFT` among them — and `DIRTY` is the one still unnamed, which is why
the shape of the list matters more than its length. **A value in
none of the groups is put in none of them**: the run names it as it read and says
it cannot place it, and it does not become one of the three refusal cases below.
A list read as exhaustive turns every value its author did not know about into a
confident wrong sentence, and the enumeration that had four values in it had been
read that way for a week.

**And no value at all is not the eighth entry.** The list is a list of answers,
so a read that came back with nothing is outside it altogether — not `UNKNOWN`,
which is an answer GitHub gave about a computation it had not finished, and not
the unplaceable value above, where the pull request was read and only the name
was unknown. Every pull request carries a `mergeStateStatus`; nothing coming
back is a fact about the query. `bin/devloop-arm` reads it once more and, where
that is empty too, does not arm at all: the rule is to read the state
immediately before the mutation, and there is no state to have read. The case,
a run of 31 August 2026: a command the runtime's permission check had refused
answered on its second attempt, and had it been refused again the run would
have stood in front of a state with
no value and an enumeration with nowhere to put it.

**`allow_auto_merge` cannot say whether there is a gate.** It says whether
auto-merge is permitted on the repository and nothing else. Measured on 30
August 2026: in a repository with a required check and in one without, the
field read true alike. A refusal therefore separates into three cases, not two
— the setting off, no gate at all, or a gate this pull request is already past
— and only the first is that field's to answer. The third is read from
`mergeStateStatus`; a mergeable status with a gate present is a pull request
past its gate, not a repository without one. It is the third case only with
auto-merge on: with a gate present and the field false it is the first, as
`build-work` step 6 says.

**No single query sees every gate**, so the existence of one takes two.
`repos/OWNER/REPO/branches/main/protection` sees classic branch protection, is
blind to a gate set through a ruleset, and needs admin on the repository — a bare
404 is ambiguous, and only a body reading "Branch not protected" means there
really is none. `repos/OWNER/REPO/rules/branches/main` sees rulesets at
repository and organisation level and needs no special rights, but is blind to
classic protection: measured on 30 August 2026, a repository with classic
protection and the required check `checks` returned an empty list there. A gate
found by either is a gate; only both coming back negative means none; and where
neither answered because the rights were missing, that is what gets said, rather
than a case picked to have something to report.

Why a run does not merge is the guard, not the permission classifier of auto
mode: for `gh pr merge` in a project where this plugin is installed the
classifier cannot be observed at all, because the guard fires first. Where it
can be observed is the arming, which the guard passes: on 25 August 2026 the
classifier did not refuse the arming mutation and it ran — with an explicit
confirmation by the user immediately before it, so what happens without that
confirmation is not decided — and whether it lets the call of `bin/devloop-arm`
through with nobody there is not measured. The platform merges, not the agent.

**A protected branch is only a gate for accounts that cannot bypass it.** With
`enforce_admins` off, an account holding admin walks straight through, and this
workflow runs as whatever account the tooling is authenticated with — which in a
repository somebody owns is theirs. Measured, not reasoned: a run set auto-merge
on a pull request under a required check and it merged instantly, because the
check did not apply to that account. Written up on 24 August 2026 in the commit
that fixed it, `A gate the working account can step over is not a gate` (#73),
which carries the run — protection present, required check configured,
`enforce_admins` off, the working account holding admin, and every question setup
asked coming back yes while the answer it gave was false. Both parts have to be
read, the protection and who it binds.

**And who it binds is read per kind of gate, or the read contradicts the one
above it.** `enforce_admins` lives on `branches/main/protection`, the endpoint
that is blind to rulesets and 404s where the gate is one — so a run that reads
the gate from both queries and its binding from that one field alone reports a
ruleset gate as absent, having just found it. The ruleset side answers in
`current_user_can_bypass` on `repos/OWNER/REPO/rulesets/RULESET_ID`, with the id
taken off the rules `rules/branches/main` returns. It answers for the account
asking, which is the account that would merge: `never` binds, anything else does
not, and `pull_requests_only` least of all — GitHub's own description of it is
that the actor "can then choose to bypass any branch protections and merge that
pull request", which is the step the gate exists to hold. Not `bypass_actors`:
measured on 31 August 2026 it read `null` on a ruleset that answered everything
else, and read as an answer that says nobody may bypass. The field is on the
single-ruleset reply only; the list at `repos/OWNER/REPO/rulesets` does not carry
it.

Neither ruleset reading needs admin, where the classic endpoint does — measured
the same day on `github/docs`, a repository the account holds no admin on:
`rules/branches/main` returned rules from a `Repository`- and an
`Organization`-sourced ruleset, and both single-ruleset replies carried
`current_user_can_bypass: never`. GitHub says it in prose too: "Anyone with read
access to a repository can view its active rulesets." The two sides then go
together the way existence does — "they work alongside each other, and all
applicable rules are enforced", so a gate binds if either side binds — and a side
that did not answer is a third outcome, said as such. Binding has three answers,
not two, for the same reason existence does.

Whether a plan allows protection on a private repository is not something to
carry as a table. It has changed before, it varies by plan, and a private
repository on one plan refused it while another allowed it in the same week. The
API answers it for the repository in front of you.

**Tool classes can be pre-approved per project**, and that is not what makes an
unattended run possible: the run with nobody there begins only in auto mode,
where the classifier answers in a person's place, and a permission prompt that
comes anyway is answered no by `hooks/permission-request-unattended.sh` while
the mark stands, the no going as every refusal goes, an issue against the task
and the next task taken. Start condition 4 of the mode reads the mode alone,
through `bin/devloop-permission-mode` and the statement
`hooks/pre-tool-use-mark-guard.sh` puts beside its result off the field
`permission_mode` of its input, the one place the mode stands; allow rules are
not read, and `dontAsk` and `bypassPermissions` do not count. The install class
is granted in the project rather than in the tool's settings — the record in
`environment.md` that **The install guard reads a record** above describes —
and it opens the guard's pass, not the harness's: whether the classifier lets
the same command through is its own question, measured once. In the entry "An
install command passed the auto-mode classifier with nobody answering,
measured on 28 September 2026." of `docs/roadmap-archive-1.md`, `brew install
shellcheck`, given to a session in auto mode in a directory without
`docs/agents/`, ran with no confirmation asked and no refusal, and Homebrew
updated itself, fetched a portable Ruby, updated two taps and ran a cleanup; the
entry names no version of Claude Code. A yes in the install record is a
condition the unattended mode starts on, the sixth, and a yes on check tools in
the dependency file the seventh: `build-work` numbers them under "Unattended
mode", and a run that would stop at the first tool it may not install, or leave
off a check the work made necessary, does not start. How the conditions are
read, and by whom, the head of `bin/devloop-start-conditions` says.

**The `checks.md` parsers are shell scripts.** Backticks and apostrophes in a
table cell used to break them. Backticks are stripped, in both parsers, in every
column they read. Apostrophes are not stripped anywhere and no longer need to be:
each cell is passed through a quoted `sed`, where an apostrophe is an ordinary
character — checked on 7 September 2026 by running `stop-checks.sh` over a table
with one in a cell. Keep machine-read columns plain all the same; the parsers
split each row by position with `IFS='|'`, so a `|` inside a cell still shifts
every column after it. The `Status` column takes four forms and no other —
`filled`, `empty`, `skipped (state): <the state that keeps the class off>`
and `skipped (user): <the user's reason>` — spelled exactly, ASCII only.
A skip has two forms so that a reason a run may act on, a state the project
grows out of, is told from one it may not, a decision of the user's; the case
is a run that rewrote a reason and took away with it what the reading after a
merge looked for.

**A third reader holds that column to its forms, and it is strict where the two
parsers are lenient.** `bin/devloop-check-table` names every status cell that
carries none of the four, as its head says, and two hooks call it.
`hooks/post-tool-use-table-guard.sh` reports, with exit 2, once the editing
tool has written the table, and cannot refuse: read off
`code.claude.com/docs/en/hooks.md` on 5 October 2026, exit 2 on `PostToolUse`
"Shows stderr to Claude; the tool already ran".
`hooks/pre-tool-use-table-guard.sh` refuses a `git commit` while the table in
the working tree carries such a cell, on every branch, and reads the command
for `git commit` itself, on every Bash call: the same page, read on 12 October
2026, says of the `if` field that "Because the `if` filter is best-effort, use
the permission system rather than a hook to enforce a hard allow or deny", and
the permissions page says a Bash rule matches the command text after the
vendor's own wrappers are stripped and not the same program behind `sh -c` or a
runner such as `caffeinate`. The `if` field matches everything before its `*`
as written, so that `Bash(git commit*)` would not start a handler for a command
with an option in between, read off `code.claude.com/docs/en/hooks.md` and
`code.claude.com/docs/en/permissions.md` on 6 October 2026. So the handlers of
this guard, of the guard on the main branch and of the guard on merging carry
no `if` field, since the prohibitions they hold are hard, and a step of
`.github/workflows/stock-take.yml` holds every handler under `PreToolUse` to
carrying none. This guard and the guard on the main branch read git's own
options between `git` and its command — `-C <path>`, `-c <name>=<value>`, the
options that take a value of their own, any other `--option`, `-p` and `-P` —
so that `git -C <directory> commit` is read. Both table guards stay inert where
no `docs/agents/` stands, like the other guards. The sentence naming the four
forms stands once, in `shared/status-forms.md`, inserted into `setup-checks`
and `setup-project`; each hook carries a copy in its message, and a check under
"Before a handover, run these" holds the copies to it. What answers the refusal
is a rule and not a wall: the skill that wanted to commit calls `setup-checks`
for the row and commits again, in both modes, and `build-work` says at both of
its places that this is no block in the sense of its section on a guard's
block. Three gaps stand, and the README names the first two: a shell command
that writes the table and commits in one go is read before it runs, so that one
commit goes through and the next is refused; a commit run through a git alias
is not read, the command carrying no `commit`; and a commit made outside a
session's Bash tool is read by no hook at all.

**A commit carries the identity git config gives, and devloop's own tests are
the one exception.** No commit sets an identity of its own — no `git -c` or
`--config-env` on a key of the identity, no `--author`, no `GIT_AUTHOR_` or
`GIT_COMMITTER_` variable — so that the person's address stays out of the
repository and no commit goes under a wrong name; in a project set up with
devloop the guard on the identity of a commit holds it. devloop's own
self-tests and the step "hooks on every system" of
`.github/workflows/stock-take.yml` commit in throwaway repositories of their
own with a fixed identity that is made up, and may; which one each uses, its
code says, and none is a real address. A repository that the test removes
itself and that never reaches GitHub touches neither half of the rule, and the
runners carry no identity, so that the fixed one is what lets the step commit
there at all. Every commit an order makes itself, in a throwaway repository
too, keeps the rule unchanged.

**A hook cannot force wording.** `SessionStart` stdout arrives as context.
There is an `initialUserMessage` field for seeding a turn, and an Anthropic bug
(#16538), closed unfixed on 11 May 2026, where
`hookSpecificOutput.additionalContext` from a *plugin* hook does not reach
Claude while the same hook in user settings does. Plain stdout works.
The vendor's hooks reference, read on 28 October 2026, the roadmap entry "Every
subagent gets the install record, the build reads its tools first.": a hook on
`SubagentStart` "runs when Claude spawns a subagent with the Agent tool, when
Claude resumes a subagent, and each time an in-process agent team teammate
handles a new message"; its input carries `agent_id` and `agent_type` beside the
common fields; and "SubagentStart hooks can't block subagent creation, but they
can inject context into the subagent", `additionalContext` being a "string added
to the subagent's context at the start of its conversation, before its first
prompt".
Measured
on 28 October 2026 under Claude Code 2.1.312 on a Mac, for `SubagentStart`,
which the bug's thread does not name: `additionalContext` of
`hooks/subagent-start-install.sh`, loaded as a plugin with `--plugin-dir`,
reached the subagent, which quoted both of its lines whole, the install
record's with a place nobody could guess and the rule's, and the same session
without the registration got none of it; the roadmap entry "Every subagent gets
the install record, the build reads its tools first." has the bench. So every
subagent gets the install
record and the rule on installing as context at its start, from that hook;
what the rule says, the hook's comments say.

**The rule on the shell reaches the model the same two ways**:
`hooks/session-start.sh` prints a line of its own, opening `[Shell]`, and
`hooks/subagent-start-install.sh` gives the same line as the third line of its
`additionalContext`. Both give it on the condition on which the guard turns the
PowerShell tool down, `docs/agents/` in the working tree, so that the line
never says what does not hold; what it says, the comments of the two hooks
give. It is there so that the model seldom tries the PowerShell tool at all;
the guard turns the tool down whether or not the model read the line, and
whether the model tries it despite the line is not measured, the closing run
under Windows in order (7) of milestone 12 counting it.

**A hook cannot see consent.** It gets the command and the branch, never the
conversation, so "the user just said yes" and "the agent decided this itself"
look identical to it. That rules out enforcing anything the user is allowed to
authorise — unless the authorised and unauthorised forms are different
commands. Merging is, but not where it first looked. A flag whose meaning
depends on server state is not a different command: `gh pr merge --auto` and
`gh pr merge` do the same thing whenever the pull request is already mergeable,
so the guard could not tell an armed merge from a performed one by reading the
flag, and waved through exactly what it existed to stop. The two commands that
really differ are the arming mutation, which is incapable of merging, and `gh
pr merge`, which is not. A hook can tell those apart, so that one is enforced
while a merge the user asked for still goes through. The general form, paid for
once: where a guard leans on a difference between commands, the difference has
to hold in the command itself, not in what a server happens to answer at that
moment. Measured in the field on 25 August 2026: the guard let the arming
mutation through while it blocks `gh pr merge`. The install guard is the same
rule from the other side: consent it cannot see in the conversation it reads
where the person recorded it once, in the section of `environment.md` on the
default branch as fetched, and the difference it leans on then holds in the
record and in the command's destination, not in what anybody said in the
session — **The install guard reads a record** above.

**A blocking hook must exit 2.** On `PreToolUse` that blocks the tool call and
feeds stderr to the model as the reason. Exit 1 does not block — the action runs
and the failure is only logged. A hook that cannot start, wrong path or missing
`chmod +x`, lands in that same non-blocking bucket, so the gate is silently off.

**Stderr only reaches the model when the hook exits 2.** On exit 0 it goes to the
debug log and nowhere else. That makes a give-up message on `Stop` a trap: exit 0
and nobody reads it, exit 2 and the turn continues. The way out is a counter that
keeps counting past its limit — exit 2 exactly once at the limit so the model gets
one turn to hand the problem over, then exit 0 silently on every further stop with
the same failure.

**A hook that says "hand this to a person" assumes there is one, and it cannot
check.** `stop-checks.sh` discards its input and uses one variable,
`CLAUDE_PROJECT_DIR`; nothing in a `Stop` event says whether anybody is reading,
and an unattended run is this workflow's own idea rather than a state of the
harness — the word that starts one is typed to a skill and never reaches the
process. So a hook's instruction to wait for somebody is written for the ordinary
case, and every skill on a path that can run unattended has to say what that
message means when nobody is there. Left unsaid, the run does what the message
says: it waits, in the middle of a task that still looks like it is working,
which is a standstill and not a stop with a reason. The general form is the one
the merge guard already needed — **a hook cannot see consent** — turned around:
it cannot see absence either.

**The run lays down a mark for itself**, `.claude/unattended.local`, written
where it steps out of the flow — the end of the sharpening in `plan-work`, or
the start of an unattended build — and read at every place a skill reads the
mode off a file; the skills that fork on it carry the file's name and meaning
from `shared/mark.md`, inserted at load, with what follows on each path written
in the skill, so that a skill that forks on the file does not carry the mode as
a word from the start of the session. The block under "When a command does not
answer", inserted into every skill from `shared/command-does-not-answer.md`,
forks on whether somebody is there and reads nothing. Two hooks read the mark:
`hooks/permission-request-unattended.sh` answers no to every permission prompt
while the mark stands, unless its third line names another session, and
`hooks/pre-tool-use-mark-guard.sh` blocks the mark being written in any mode
but auto, and in auto where start condition 1, 2, 5, 6 or 7 does not hold or is
not established, or where the record of the mode on the main branch does not
say yes. `stop-checks.sh` does not read it, so the sentence above holds for
that hook, and the skills' half of it — every skill on such a path says what
the message means — rests on a file rather than on memory.

**A shared file read into a skill with `cat` is never inserted at load, and a
program bundled in the plugin with its rule in `allowed-tools` is.** Measured
on 17 September 2026 on Claude Code 2.1.274 with a throwaway plugin; the runs,
the probe and the vendor pages are in the roadmap entry "Text inserted into a
skill at load, measured on 17 September 2026 in eight runs…". The form measured
is a line in the skill of the shape `` !`command` ``, which runs before the
model sees the skill and whose output replaces the line — not the `!` a person
types into the session, "A command the person types with `!` reaches no hook"
below. With `` !`cat ${CLAUDE_PLUGIN_ROOT}/shared/marker.md` `` and the
matching `allowed-tools: Bash(cat ${CLAUDE_PLUGIN_ROOT}/shared/*)`, the load
aborted outside auto mode, `cat` on a path outside the session's working
directories being refused, and in auto mode the skill arrived with an
instruction to run the command first standing where the output should be, which
the model then did through Bash. With a POSIX sh program under the plugin's
`bin/` and `allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/bin/probe-text *)`, the
output stood in the skill in both modes, typed, through the Skill tool and
through a subagent, with no prompt; as a bare command, `Bash(probe-text *)`,
the same typed in both modes, and not measured through Skill or a subagent.
`${CLAUDE_PLUGIN_ROOT}` arrived substituted with the path in the cache, in the
line and in the rule alike. With `disableSkillShellExecution` set, the page
`code.claude.com/docs/en/skills`, "Inject dynamic context", read on 17
September 2026, has the line read
`[shell command execution disabled by policy]` in place of the output; that is
read and not measured. This is a second grant beside the tool classes
pre-approved per project, above: it is written in the skill, per skill, and it
held in manual mode without a prompt. The program is `bin/devloop-text`, under
"Text shared between skills". With `shell: bash` in a skill's frontmatter the
insert lines run through bash and through nothing else: on a system without
bash the load fails before any command runs, with the vendor's message that
names bash as what is missing, ``Skill <name> requires bash (`shell: bash` in
frontmatter) but Git Bash was not found``, where without the line the commands
would go to the PowerShell tool and the load would fail on the program with
PowerShell's own error; the skills page of the vendor, "How injected commands
run", read raw on 18 November 2026 at Claude Code 2.1.327, which names no
version from which the field holds, and the vendor's changelog to that version
carries no entry on it. In a skill's own text Claude Code substitutes
`${CLAUDE_PLUGIN_ROOT}` itself, read on 3 October 2026 off
`code.claude.com/docs/en/skills.md`, the roadmap entry "A program answers how
far the setup of a project has got, …"; whether it does so in what an insert
line printed is not measured.

**A command the person types with `!` reaches no hook.** The page
`code.claude.com/docs/en/interactive-mode`, section "Shell mode with `!`
prefix", read on 28 October 2026: shell mode "Adds the command and its output
to the conversation context", and "Claude responds to the command output
automatically once it lands in the transcript"; the table of inputs has for
`!` "Run a command directly, add its output to the session, and have Claude
respond to it"; whether a command that asks something goes there, the page
does not say, and it says nothing of the folder a `!` command runs in; with
`respondToBashCommands` set to `false` in `settings.json` the run does not
answer by itself, the same page. Measured on 28 October 2026 on the person's
Mac, Claude Code 2.1.312, in `devloop-test-aa` with devloop 0.164.0: `! git
-c user.email=probe@example.invalid status` ran and showed git's state, a
command `hooks/pre-tool-use-identity-guard.sh` blocks when the run calls it;
so the hooks of devloop do not fire on a `!` command, and Claude answered the
output by itself. In the graphical chat panel the extension for VS Code opens
with, `!` is not there — the page `code.claude.com/docs/en/vs-code`, table
"VS Code extension vs. Claude Code CLI", row "`!` Bash shortcut", "Yes" for
the CLI and "No" for the extension — while with the setting "Use Terminal" of
the extension, section "Switch to terminal mode" of that page, and with
`claude` in the built-in terminal of VS Code the CLI's surface runs. In the
desktop app under macOS and Linux a `!` command runs in the login shell and
Claude answers its output, and under Windows it runs in PowerShell, the desktop
page under "Claude Code settings that behave differently in the Code tab";
under Windows the setting `defaultShell` can have a `!` command run in
PowerShell, the vendor's settings reference; both read on 19 and 20 November
2026, the roadmap entry "Handover by surface decided, its wordings and blocks
recorded". The rule on the two forms of a handover
rests on these, "Where the person types a command devloop hands them" above.

**The output of a `!` command is not answered on every machine, and a word typed
while the command runs arrives in the terminal when the command is through and
in the desktop app at once.** Measured by the person on 19 November 2026 on
their Mac in the terminal, the version of the two not noted and `claude
--version` giving 2.1.328 on that Mac that day, the roadmap entry "Handover by
surface decided, its wordings and blocks recorded": under `claude --settings
'{"respondToBashCommands": false}'`, after `! sleep 2; echo probe` nothing more
appeared; and in the same situation, with `! sleep 20; echo probe` and „fertig“
typed while the command ran, Claude Code showed „fertig“ as queued and sent it
when the command was through, and Claude answered and named the output. Measured
by the person that day in a local session of the desktop app, Claude Code
2.1.326, the same entry: a „fertig“ typed while `! sleep 20; echo probe` ran
went to Claude at once, Claude read the output file, still empty, and answered
„Noch nicht“, and when the command was through Claude spoke a second time by
itself, with the output; the desktop page says under "Claude Code settings that
behave differently in the Code tab" that Claude responds to the output of such a
command "whatever the value".

**Claude Code asks the run to answer a `!` command only where the command ran to
its end.** Read in the program of Claude Code 2.1.328 on 19 November 2026, the
roadmap entry "Handover by surface decided, its wordings and blocks recorded":
Claude is asked to answer only where the setting allows it and the command was
neither interrupted nor sent to the background. Read at 2.1.329 on 20 November
2026, the roadmap entry "A handover follows the surface and the system, read by
one program": the program has five texts for a command in the background, and
which of them a `!` command carries after Ctrl+B is not measured, so the rule
quotes none and has the run tell the background by what stands in the place of
the output. A `!` command that Claude Code does not start at all has never come
up and falls under the run saying what it sees.

**In the graphical panel of the extension for VS Code Claude Code runs in no
terminal.** Measured by the person on 19 November 2026 in the graphical panel,
opened with "Claude Code: Open in New Tab", the roadmap entry "Handover by
surface decided, its wordings and blocks recorded": the chain of parent
processes of a command run there read claude, Code Helper (Plugin), Code,
launchd, no shell standing between the panel's Claude Code and the extension
host, so that there is no terminal to go back to.

**A conversation can change its surface, and a setting of Claude Code can come
from a source no program reads.** `claude --resume` continues in the terminal a
conversation of the panel, the vendor's VS Code page. `respondToBashCommands`
holds in any settings file, and of those that stand over the user's file a
program can read neither `--settings` nor the settings from the server nor the
policies of the system. Under macOS and Linux a `!` command runs in PowerShell
only where somebody set the PowerShell tool on and `defaultShell` to
"powershell". The roadmap entry "Handover by surface decided, its wordings and
blocks recorded".

**Whether text was inserted at load is read off the session log, never off the
window.** In auto mode the fallback looks like an ordinary read: the window
showed "Read 1 file" while the model fetched the text itself, which is exactly
the case the criterion rules out. The log is the JSONL file under
`~/.claude/projects/<working directory>/`, read as JSON: a call of the model is
a content block of type `tool_use`, every result is matched to its call by
`tool_use_id`, and the value looked for is searched by its form — sixteen
hexadecimal characters — and not by its label, because the label stands in the
task text too. A subagent writes its own log under
`<session>/subagents/agent-<id>.jsonl`, and the main log holds only the Agent
call. The vendor names the location, in the Agent SDK documentation under
"Persist sessions to external storage", read on 17 September 2026; the line
format it does not document.

**`claude -p` with `--output-format stream-json` writes the task into no
message of its output, and the session log carries it.** Measured on 9 October
2026 under Claude Code 2.1.295, the roadmap entry "Step 8 of `setup-checks`: a
reading before the question, the question field by field…": the output on
stdout holds the system messages,
the assistant's messages, the tool results and the result, and no message
carrying the prompt given on the command line; the log of the session under
`~/.claude/projects/`, read by `session_id`, holds the prompt as its first user
message. So the output alone, which is what a report quotes, does not show the
task; a reader who wants it from the log reads the first user message there.

**Whether a branch still stands on the remote, `git ls-remote --heads origin
<branch>` says without an error.** Measured on 16 October 2026 with git 2.50.1,
the roadmap entry "Part B of the decisions of 12 October 2026 at the setup,
points 7 to 19…": on a name that is not there the command prints nothing, exit
0. The deletion of a branch that is gone already answers `error: failed to push
some refs`, which the first closing run of milestone 3 met after every one of
its five merges, the roadmap entry "The first closing run of milestone 3, made
on 11 October 2026 in `devloop-test-w` under a record saying no…".

**Playwright's own dry run says what a browser download fetches and where it
lands, and downloads nothing.** Measured on 24 October 2026 with Playwright
1.64.1, the roadmap entry "Install rules reach the build subagent, backed by
kind, run alone.": `npx --no-install playwright install --dry-run webkit`
printed `WebKit 27.2 (playwright webkit v2370)` with the install location
`~/Library/Caches/ms-playwright/webkit-2370` and FFmpeg beside it. Which
package answers it, measured on 28 October 2026 on a Linux machine, the roadmap
entry "Tool state read by one program, the planning saying only what it read."
in its addendum of that day: in an empty directory without `node_modules` and
with a global Playwright on the search path, `npx --no-install` fell back to
the package outside the project, and the dry run named the version of that
package, WebKit 26.6 (playwright webkit v2359). So `bin/devloop-tool-state`
runs the project's own `node_modules/.bin/playwright install --dry-run` and
never `npx`, and where that command is absent its line says not read.

**On Windows with Git Bash the PowerShell tool is on by default, and a hook on
the matcher `Bash` never fires for it.** The vendor's tools reference under
"PowerShell tool", read on 9 November 2026, the roadmap entry "Blocks on systems
and surfaces held to the code, eight Shoulds filled.": with Git Bash installed
the tool is on by default for claude.ai and Console accounts, Claude treats
PowerShell as the primary shell, and the Bash tool remains available; the hooks
reference under the PowerShell input of PreToolUse, read the same day, the same
entry: wherever the tool is enabled, Claude routes shell commands through it,
and where Git Bash is not installed the Bash tool is not registered at all, "A
hook that matches only `Bash` never fires there". The reference says the last
for Windows without Git Bash; with Git Bash it follows, since a command Claude
routes through the PowerShell tool is no call of the Bash tool.
Both pages read raw again on 18 November 2026, Claude Code 2.1.327 on the Mac,
the roadmap entry "A guard turns down the PowerShell tool, every skill declares
shell bash": under "PowerShell tool", "**Windows with Git Bash installed**: the
tool is on by default for claude.ai and Console accounts" and "The Bash tool
remains available for POSIX scripts when Git Bash is installed"; under the
PowerShell input of PreToolUse, "The fields match the Bash tool, with the
command string in `command`", the matcher read against `tool_name`.
So a command
sent there would pass none of the six guards of devloop on commands, which the
roadmap entry "A guard turns down the PowerShell tool, every skill declares
shell bash" decided on.

**A fast-forward of the main branch says nothing of commits the local branch has
alone, as long as the remote has nothing new.** Measured on 6 October 2026 with
git 2.50.1 in fresh clones of a bare remote, the third addendum of the roadmap
entry "The status of a check class takes four forms and a guard holds the table
to them…": a commit of its own and nothing new on the remote, `Already up to
date.`, exit 0; with a new commit on the remote, `fatal: Not possible to
fast-forward, aborting.`, exit 128; a changed file the fast-forward also
changes, `error: Your local changes to the following files would be overwritten
by merge: README.md`, exit 1; a changed and a new file it does not touch,
fast-forwarded and kept.

**After a squash merge the ancestry test reads a landed branch as not landed.**
Measured on 5 October 2026 with git 2.50.1, the roadmap entry "The status of a
check class takes four forms and a guard holds the table to them…": `git
merge-base --is-ancestor devloop-checks main` exits 1 after the squash while
`git status --short` prints nothing.

**GitHub's own checkout action tries every fetch up to three times.**
`actions/checkout`, `src/retry-helper.ts` lines 3–5 and 25–43, used by its fetch
in `src/git-command-manager.ts` lines 277–318, read on 6 October 2026 at
`f548e57`, the roadmap entry "The status of a check class takes four forms and a
guard holds the table to them…": up to three attempts with a pause of ten to
twenty seconds. The three attempts of `shared/fetch-three-times.md` follow it;
what they cost in one call is measured in the paragraph on the time limit of a
call above.

**`gh auth login` asks for the git protocol unless `--git-protocol` names it,
and signs in through the browser by default.** The manual
`cli.github.com/manual/gh_auth_login`, read on 28 October 2026, the roadmap
entry "Handovers say where the command is typed, sign-in and identity in
steps.": "The git protocol to use for git operations on this host can be set
with --git-protocol, or during the interactive prompting." and "The default
authentication mode is a web-based browser flow."

**`git reset --keep` moves the branch and refuses where a changed file stands in
its way.** Measured on 6 October 2026 with git 2.50.1 in throwaway clones, the
roadmap entry "The status of a check class takes four forms and a guard holds
the table to them…": clean tree, exit 0, the main branch at the remote's commit
and the own commit on the new branch; a changed file the reset would touch,
`error: Entry 'README.md' not uptodate. Cannot merge.`, exit 128, nothing
changed; a changed file it would not touch, exit 0 and the change kept. Measured
again on 16 October 2026 with git 2.50.1 in a scratch repository, the roadmap
entry "Part B of the decisions of 12 October 2026 at the setup, points 7 to
19…": `git branch meine-commits` and `git reset --keep origin/main`, with the
question on a changed file first where the reset refuses.

**`git stash pop` keeps the stash where it meets a conflict, and every pop or
drop renumbers the entries under it.** Measured on 6 October 2026 with git
2.50.1, the roadmap entry "The status of a check class takes four forms and a
guard holds the table to them…", and again on 16 October 2026, the roadmap entry
"Part B of the decisions of 12 October 2026 at the setup, points 7 to 19…": the
pop merges the change back where the remote changed another line; where it
changed the same line, it reports a conflict, keeps the stash, exits 1 and
leaves both versions between conflict markers. Measured on 16 October 2026, the
same entry: once the file has left the index and the stash is dropped, `git
status --short` reads ` M`. Measured on 16 October 2026 with git 2.50.1, the
roadmap entry "Part B of the decisions of 12 October 2026 at planning and
building, points 20 to 26, built…": after a conflicted pop `git checkout HEAD --
<file>` puts the file back as the branch holds it and leaves the stash standing.
Measured on 18 October 2026, the roadmap entry "The consistency audit of 18
October 2026 before the handover…": with an entry of the person's own under two
of a run and the entries read once, the second pop took the person's own and
left one of the run's set aside. Measured on 19 October 2026 with git 2.50.1,
the roadmap entry "The catch-up of 19 October 2026 after the consistency audit
of 18 October 2026…": a read before each pop brought both of the run's back and
left the person's own where it was, and with the entries read once a drop took
the person's own entry, gone for good, and left the run's set aside.

**`gh` resolves the repository from the directory it runs in, unless `--repo`
names it.** Measured on 11 October 2026 with gh 2.96.0, the roadmap entry "The
second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w`
under a record saying yes…": `gh pr view 13` in an empty directory answered
"failed to run git: fatal: not a git repository", and `gh pr merge --help` names
`-R, --repo [HOST/]OWNER/REPO`.

**`git log -p --ignore-cr-at-eol` shows no line of a commit that changed the
line endings alone.** Without the option a history with CRLF lists every line it
lost with a carriage return at its end, and such a commit lists every line of
the file as lost and as added; the option needs git 2.16 or later. The roadmap
entry "A project's files read with CRLF as with LF, every place measured".

**What takes a new `PATH` differs by where Claude Code runs, and that is read
and not measured.** Read at the code of the extension for VS Code 2.1.327 and of
VS Code 1.145.2 and at the vendor's desktop page, the roadmap entry "Handover by
surface decided, its wordings and blocks recorded": a terminal reads the file of
its shell when it opens; under Use Terminal the extension closes its terminal
when Claude Code ends with `/exit`; the graphical panel keeps the `PATH` of a
shell the extension starts once, a login shell, for as long as its extension
host lives, so that a `source` in a terminal changes nothing for it; the desktop
app reads what the login shell exports and keeps those values until it is quit;
and Windows gives the new `PATH` only to programs that start after the change,
the desktop page under "Windows-specific issues", "PATH updates only apply to
new terminal sessions". Measured on 9 November 2026: Use Terminal and a `claude`
the person typed in the terminal of VS Code both carry `cli` and
`TERM_PROGRAM=vscode`, so that devloop cannot tell the two apart, and the vendor
promises the variable `NoDefaultCurrentDirectoryInExePath` nowhere. Which file a
login shell and an interactive shell of zsh and of bash read is measured by
hand, the roadmap entry "Every handover and the steps for the PATH follow
surface and system" of 22 November 2026, each shell started under `env -i` with
a home of its own, on the person's Mac with zsh 5.9 and bash 3.2.57 and in a
container of alpine 3.22.8 with zsh 5.9 and bash 5.2.37, line for line alike:
`zsh -lc` reads `~/.zprofile` and not `~/.zshrc`, `zsh -lic` both, `zsh -ic`
`~/.zshrc` alone; `bash -lic` reads `~/.bashrc` only where `~/.profile` reads it
in, `bash -lc` not even then where `~/.bashrc` returns at its start when it is
not interactive, and `bash -lc` reads the first of `~/.bash_profile`,
`~/.bash_login` and `~/.profile` that is there. Not measured: the line of the
Windows step in `shared/path-steps.md`, of which only this is checked, that bash
hands the text between the single quotes to `powershell.exe` unchanged; how the
desktop app is ended entirely under Windows and whether the steps under Windows
bring the new `PATH`, which order (7) of milestone 12 in `docs/plan.md`
measures; and that Ctrl+Q ends the desktop app under Linux, which is neither
read nor measured.

**A package can download a browser inside its own install call.** Seen in a
closing run of 23 October 2026, the roadmap entry "Six closing runs read off
their logs, each on the defects it met.": `npm install -g
@mermaid-js/mermaid-cli` downloaded Chrome into `~/.cache/puppeteer` inside the
install call, and the run's report named it as a download on first use.

**The classifier of auto mode can refuse a `gh issue close` a run sends with a
comment of its own.** Seen in the second session of the short run of 30 October
2026, the roadmap entry "Short run read off its two logs, the ! after a no and
the next start.": `start-work` read an install issue at its start, read the tool
itself with `command -v` and sent `gh issue close` with a comment of its own,
and Claude Code's classifier refused the command.

**In auto mode no permission prompt comes, and the terminal starts in auto mode
since Claude Code 2.1.283.** The vendor's page
code.claude.com/docs/en/best-practices under "Configure permissions", read on 12
October 2026, the roadmap entry "The decisions of 12 October 2026: milestone 3
has not landed with the two closing runs and no run with Go follows…": "With
Claude Code v2.1.283 or later, auto mode is the built-in starting permission
mode for interactive terminal and VS Code sessions". The decision on a command
falls in Claude Code's own prompt where one comes, so a text that says ahead of
time what to do at a prompt meets none in that mode.

**The choice widget returns every chosen answer with its question, and only a
typed answer holds for the whole call.** Read on 20 October 2026 in the function
`mapToolResultToToolResultBlockParam` of the tool `AskUserQuestion` in the
binary of the package `@anthropic-ai/claude-code-linux-x64@2.1.304` and in
`sdk-tools.d.ts` of the package `@anthropic-ai/claude-agent-sdk@0.3.304`, lines
3956 to 3965, the roadmap entry "Milestone 3, part 1, the install question,
built as the person decided on 20 October 2026…": Claude Code 2.1.304 returns
every chosen answer with its question, as `"<question>"="<answer>"`, `answers` a
map of question text to answer and `response` the typed text, so two decisions
in one submit do not come back as one answer.

**What does not fit a field of the choice widget arrives cut, and what stands
only in prose before the widget does not arrive.** At the first asking of the
install question on 29 September 2026 its points arrived cut to their field, the
roadmap entry "The install question put through the harness's choice widget on
its first asking…"; the points of question 3 of `setup-project` step 4 that
stood only in prose arrived in none of three runs, the roadmap entry "The
install question's points stand in the fields of the harness's choice widget…".
Measured again for the question field in the roadmap entry "Where the text
devloop owes the person stands, decided by the person on 17 October 2026…",
which also says that how a shared call shows at 80 columns is not measured.

**The answer of the PATCH that switches auto-merge on is not the state.**
Measured on 8 October 2026, the roadmap entry "The open findings on the install
guard, eight, measured on this machine…": a PATCH with `allow_auto_merge=true`
on a private repository of an organization on the plan Free answered `false`
with exit 0. Sent with `-F` and read back, the field read `true` in the second
closing run of milestone 3, the roadmap entry "The second closing run of
milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying
yes…".

**Where GitHub offers no protection for a branch, the answer of
`rules/branches/<main branch>` says so, and its status alone does not.**
Measured on 8 and 9 October 2026 with gh 2.96.0, the roadmap entry "The open
findings on the install guard, eight, measured on this machine…": `[]` with exit
0 on a private repository of a personal account, and HTTP 403 "Upgrade to GitHub
Pro or make this repository public to enable this feature." with exit 1 on a
private repository of an organization on the plan Free. A 403 also comes from a
GitHub CLI locked out of an organization.

**An issue and a pull request are different types in GitHub's GraphQL schema,
and the REST endpoint for issues returns both.** Measured on 31 August 2026, the
roadmap entry "The stock-take could not see a pull request at all, and that was
measured on 31 August 2026.": GitHub's live GraphQL schema has `Issue` and
`PullRequest` as different types, while the REST endpoint mixed them, six of ten
open entries on `cli/cli` carrying a `pull_request` key; `cli/cli` had 64 open
pull requests, 25 of them `isDraft: true`; `viewerDidAuthor` read true on an own
pull request and false on one from `cli/cli`; `cli/cli` 10783 and 11388 returned
no closing references, 11388's title carrying a bare "#326"; the tasks under
spec 2 of `devloop-test-l` returned pull requests 7, 11 and 13, all `MERGED`.

**A tool's install can bring a runtime along.** Read off
`formulae.brew.sh/api/formula/pmd.json` on 5 October 2026, the roadmap entry
"The status of a check class takes four forms and a guard holds the table to
them…": `brew install pmd` brings `openjdk`.

**A check on GitHub's standard machines is free of charge on a public repository
and counts against the account's free minutes on a private one.** GitHub Docs,
"About billing for GitHub Actions", read on 17 October 2026, the roadmap entry
"Where the text devloop owes the person stands, decided by the person on 17
October 2026…". `gh repo view --json visibility`, measured that day with gh
2.96.0, says which it is: `PUBLIC` on a public repository and `PRIVATE` on a
private one, exit 0, and exit 1 with the GraphQL message on a name that resolves
to no repository.

**A `git reset` can fail without saying so and leave a file in the index.** Seen
on 4 October 2026 in `devloop-test-v`, the roadmap entry "The two runs of
milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there…":
a `git reset` failed without saying so and left the file in the index as
intent-to-add. What stands in the index is therefore read afterwards, with `git
status --short` and `git ls-files --stage`.

**Claude Code carries a safety check of its own that can deny a command, beside
every hook and beside the classifier of auto mode.** Measured on 16 October 2026
in project 1 of the two runs of that day, under the installed 0.141.0, the
roadmap entry "The two runs of 16 October 2026 in `devloop-test-x` and
`devloop-test-y`…": a planning subagent's command that changed directory and ran
`rm -rf * .git*` came back with "Permission for this command was denied by a
built-in Claude Code safety check, not by the user … What was flagged: Dangerous
rm operation detected", with no hook of devloop and no classifier in it; the
subagent went on without that test run and said so in its report, and the main
run recorded the refusal nowhere.

**A required check can be through before the arming that follows a reading, and
GitHub then refuses the arming.** Measured on 16 October 2026 on #16 of
`devloop-test-x`, the roadmap entry "The two runs of 16 October 2026 in
`devloop-test-x` and `devloop-test-y`…": a run without the person read
`BLOCKED` in one call and armed in the next, 25 seconds later; the required
check had gone green in between, in 13 seconds, GitHub refused the arming, and
the run ended there. At #12 the same run had read and armed in one call.

**A run restarted whole takes a pull request that is past its gate back before
it.** Measured by the person on 17 October 2026 on #16 of `devloop-test-x`, the
roadmap entry "Arming past the gate, built after the decisions of the person of
17 October 2026…": `CLEAN` before, with one run on the head commit; `BLOCKED`
one second after `gh run rerun`, with an empty rollup; armed in the same pass
two seconds after it; merged 42 seconds after it.

**`gh pr checks` has no timeout of its own.** `gh pr checks --help` of gh
2.96.0, read on 13 September 2026, the roadmap entry "A run stopped four times
after arming auto-merge, each time on a sentence it wrote itself…"; `command -v
timeout` came back empty on this machine the same day; so nothing in the shell
holds the bound of the wait, and the run holds it, giving the call a limit of
its own and repeating it while time is left.

**GitHub does not always close the issue a merged pull request claims.**
Measured in `devloop-test-o` over the five merges of one run between 11 and 13
September 2026, the roadmap entry "A run stopped four times after arming
auto-merge, each time on a sentence it wrote itself…": four issues closed within
seconds — 47 by pull request 50, 48 by 53, 49 by 54, 52 by 57 — and one did not:
pull request 55 merged on 13 September 2026 at 09:21:34 carrying a correct
`Closes #51`, issue 51 was still open four minutes later and was closed by hand
at 09:25:57.

**The classifier of auto mode reads `autoMode` from the person's own settings
and not from a project's.** The page "Configure auto mode" of Claude Code, read
on 9 October 2026, names `~/.claude/settings.json` under "Where the classifier
reads configuration" as the scope of one developer, the roadmap entry "The open
findings on the install guard, eight, measured on this machine…"; the roadmap
entry "Conditions 6 and 7 at the mark, the rule asked after a refusal, titles."
of 22 October 2026 gives the same page as saying that the classifier reads no
`autoMode` from a project's `.claude/settings.json` or
`.claude/settings.local.json`. So the rule devloop enters for auto mode stands
in `~/.claude/settings.json`, and it can stand there alone. In the reading of 9
October 2026 the page says under "Override the block and allow rules" that
`autoMode.allow` holds "exceptions to soft block rules" as "an array of prose
descriptions, read as natural-language rules", and notes that "to keep the
built-in rules while adding your own, include the literal string `"$defaults"`
in the array", the roadmap entry "The open findings on the install guard,
eight, measured on this machine…". And the settings page of Claude Code, read
on 9 October 2026 under "Configuration directories", says "To keep the
home-directory files somewhere else, set `CLAUDE_CONFIG_DIR`; Claude Code then
stores your settings, session history, and plugins there instead", the roadmap
entry "Step 8 of `setup-checks`: a reading before the question, the question
field by field…": so `bin/devloop-auto-mode-rule` reads and writes
`settings.json` under `CLAUDE_CONFIG_DIR` where that is set and under
`~/.claude` otherwise.

**A global update of npm updates the packages installed globally, under each of
its four aliases.** Read on 13 October 2026 at
docs.npmjs.com/cli/v11/commands/npm-update, npm 11.21.0: "aliases: u, up,
upgrade, udpate" and "If the -g flag is specified, this command will update
globally installed packages"; `npm help update` of npm 11.12.1 on macOS named
the same aliases; the roadmap entry "The command reader: every hook reads its
input through one program that decodes the JSON and takes the command apart as
the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026,
`nix run`, `nix shell` and `nix env shell`, and the browser and route variables
before the command; every handler under PreToolUse and PermissionRequest blocks
the action where the hook fails; two rules in the conventions; a block reported
and not reworded; two findings recorded, not built; 12 October 2026, version
0.137.0.", in its addendum of 13 October 2026. So the install guard reads `npm
update -g` under every alias as the install of its route: an update puts a new
version at the same place, and the record holds for it as for the first
install.

**npm writes a debug log at every command unless `logs-max` is 0.** Measured on
25 October 2026 on macOS, the roadmap entry "Mark guard and fact hook benched,
the three closing runs planned.": the install guard's query `npm prefix -g`
made npm write one file under `~/.npm/_logs`, and a call with
`npm_config_logs_max=0` wrote none. Measured again on 31 October 2026 on macOS,
the roadmap entry "Sixteen entries held, milestone 3 reached, the workflow
steps run here.", with `HOME` a fresh directory and under the real home: `npm
prefix -g` wrote `.npm/_logs/<time>-debug-0.log` under both, and with
`npm_config_logs_max=0` nothing but the empty `.npm` directory under the fresh
home. Neither entry names the version of npm. So
`hooks/pre-tool-use-install-guard.sh` asks `npm prefix -g` with
`npm_config_logs_max=0` and `bin/devloop-tool-state` exports it: a program that
only reads writes nothing outside the project.

**git reads the identity of a commit off six keys, in any mixture of upper and
lower case, and off `EMAIL` where `user.email` is not set.** Measured on 9
October 2026 with git 2.50.1, Apple Git-155, in a scratch repository with
`GIT_CONFIG_GLOBAL` on a throwaway file, the roadmap entry "Step 8 of
`setup-checks`: a reading before the question, the question field by field…":
`author.name`, `author.email`, `committer.name` and `committer.email`
given with `-c` overwrite `user.name` and `user.email` in the commit; without
`user.email` git takes `EMAIL`; `User.Email` reads as `user.email`; `git commit
-c HEAD` takes the message and the author of `HEAD`, the committer from the
configuration; and without `user.email` and `EMAIL` git does not refuse but
guesses an address from the machine's name, with a warning. So
`hooks/pre-tool-use-identity-guard.sh` reads the six keys in any mixture of
upper and lower case, and `EMAIL` in a command that calls git.

**The transcript names the output style in effect, and no field of a hook's
input does.** Measured on 15 October 2026 on a Mac under Claude Code 2.1.299 and
2.1.300, the roadmap entry "The output style of devloop, forced for the plugin,
brings the text a skill …": the hooks reference,
searched for `output_style` and `outputStyle`, gave no hit; the transcript at
`transcript_path` carries a record of type `attachment` whose `attachment.type`
is `output_style_instructions` and whose `attachment.style.name` is the style's
name, `<plugin>:<style>` for a plugin's and `Concise` for the person's own,
written with the first prompt of a session before the assistant's record and
again at a resume, and absent where no style applies. No page of the vendor
documents the shape of that record. So `hooks/post-tool-use-output-style.sh`
reads the last such record of the transcript for the style of the session.

**The command reader runs alike under the awk each of the four systems brings.**
The reader needs bash and awk and no GNU tool, and each of the four systems
brings an awk of its own, the roadmap entry "The command reader: every hook
reads its input through one program…": on a Mac awk version 20200816 under bash
3.2.57; on `ubuntu-latest` mawk, 1.3.4 20240123 in Docker `ubuntu:24.04`; in
`alpine:3.22` busybox awk 1.37.0; and Git for Windows ships gawk,
git-for-windows/build-extra `make-file-list.sh` at `75e6f0e` keeping
`gawk.*\.exe` under `/usr/bin`. Its fourth addendum, measured on 14 October
2026: Linux refuses a single argument of 131 072 bytes and more — in Docker
`ubuntu:24.04`, `/bin/true` with an argument of 131 071 bytes runs and with
131 072 bytes answers "Argument list too long", in `alpine:3.22` the same —
and the reader's awk program, 204 937 bytes at `84f1aab`, was one argument of
the command line. So the program reaches awk as a here-document on file
descriptor 3, `awk -f /dev/fd/3`, read there for the three systems: macOS has
`/dev/fd` as a file system, measured on a Mac with awk 20200816; Linux opens
`/dev/fd/3` through `/proc/self/fd/3`, measured in Docker `ubuntu:24.04` with
mawk and in `alpine:3.22` with busybox awk 1.37.0, a 200 KB here-document
program off `/dev/fd/3` in each; under Git Bash the MSYS2 runtime,
msys2/msys2-runtime at `7eb3b4b`, gives `/dev/fd` as `/proc/self/fd` in
`winsup/cygwin/devices.in` and duplicates the descriptor's handle for the own
process in `winsup/cygwin/fhandler/process_fd.cc`,
`fhandler_process_fd::fetch_fh`, and gawk at 5.3.2 takes `/dev/fd/N` off the
inherited descriptor before any open of a path, `io.c`, `devopen_simple`. Its
fifth addendum of 14 October 2026: `printf 'a\\b' | awk '{ gsub(/\\/, "\\\\");
print }'` prints `a\b` under Alpine with busybox awk 1.37.0 and `a\\b` under
the awk of macOS 20200816 and under Ubuntu with mawk 1.3.4; busybox reads two
backslashes of a replacement as one, as the awk page of POSIX.1-2024 says under
"sub(ere, repl[, in ])", and gawk keeps both unless `--posix` is given, its
manual under "Gory details". So the self-test's encoder of a command into the
JSON of a hook doubles a backslash with the matched text, `gsub(/\\/, "&&")`,
which every awk reads alike.

**bash 3.2.57 keeps a backslash that begins no escape of ANSI-C quoting, and a
NUL ends the text between the quotes of a `$'…'`.** Fetched on 30 October 2026,
the roadmap entry "The ! after a no taken up in the session, point 7 read by
the subagent.": the GNU Bash Reference Manual, Edition 5.3, last updated 18 May
2025, for bash 5.3, section 3.1.2.4 "ANSI-C Quoting",
`gnu.org/software/bash/manual/html_node/ANSI_002dC-Quoting.html`, lists `\a`
alert, `\b` backspace, `\e` and `\E` an escape character, `\f` form feed, `\n`
newline, `\r` carriage return, `\t` horizontal tab, `\v` vertical tab, `\\`
backslash, `\'` single quote, `\"` double quote, `\?` question mark, `\nnn` the
eight-bit character whose value is the octal value nnn, one to three octal
digits, `\xHH` the eight-bit character whose value is the hexadecimal value HH,
one or two hex digits, `\uHHHH` the Unicode character whose value is HHHH, one
to four hex digits, `\UHHHHHHHH` the same with one to eight, and `\cx` a
control-x character, and says "The expanded result is single-quoted, as if the
dollar sign had not been present." Measured beside it with `/bin/bash` 3.2.57
on a Mac, the one bash there: a backslash before any other character stays with
it, `\c` where nothing follows is the one backslash, `\c?` is byte 0x1f, a NUL
ends the text between the quotes and the word goes on behind them; and that
bash keeps `\u` with fewer than four digits and `\U` as written, which the
manual decodes. The reader follows the manual, which reads a word as more than
that bash runs, never as less, so that a guard blocks where it need not and
never passes what that bash would run as an install.

**Claude Code ends a hook that runs past its limit with SIGTERM to the hook's
process group and SIGKILL to that group five seconds later.** Read in its
program at 2.1.321 with `grep -a -c`, the roadmap entry "The bound ends a
process group, its self-tests run under Windows too", of 10 November 2026: the
program holds the message "hook process did not exit after SIGTERM and then
SIGKILL" and the kill of a negative number followed by SIGKILL after 5000 ms.
That SIGKILL reaches the hook's group alone: a command that stands in a group of
its own under the hook and ignores SIGTERM stands on after it. So
`bin/devloop-bounded`, which starts its command in a process group of its own,
ends that group itself where it is ended, by SIGTERM and, through a helper, what
of the group stands after that by SIGKILL, and exits once the command is reaped.

**git asks a transport it does not know by name with `-G` first and waits for
it, and what a transport prints git reads as the answer.** Measured for the
roadmap entry "The bound ends a process group, its self-tests run under Windows
too", of 10 November 2026, on a Mac with git 2.50.1 and in `alpine:3.22` with
git 2.49.1, once with busybox 1.37.0 and once with GNU coreutils 9.7, each fetch
run with `GIT_TRACE=1` and the processes under git listed one second in, and
read in git-for-windows/git at `v2.56.0.windows.4`: git asks a transport it does
not know by name with `-G` first, input and output on /dev/null, and waits for
it, `connect.c` lines 1412 to 1425, and only then starts it for the fetch, the
host and the command appended; `GIT_SSH_VARIANT=simple` leaves that first call
out. GNU tail and the tail of busybox refuse `-G` and end, so that the second
call comes; there GNU tail, given three files, prints the header "==> /dev/null
<==", which git reads as the answer and ends on with 128, and the tail of
busybox prints no header beside a file it cannot open and stands; the tail of
macOS takes `-G` for a file and stands in the first call already. A transport
`sh -c "sleep 7337" --` ran as one `sleep 7337` with git as its parent on the
Mac and in `alpine:3.22`, bash 3.2 and the ash of busybox each exec'ing into the
one command of `-c`. Under Windows git hands a child its three standard handles
and no other, `compat/mingw.c` lines 2234 to 2292 and 2355 to 2373, and in the
call with `-G` these are three handles of NUL, `run-command.c` lines 917 to 932.
So the self-tests of `bin/devloop-bounded` and `bin/devloop-setup-state` fetch
over two transports that take no argument and print nothing: on every system one
process under git, under `GIT_SSH_VARIANT=simple`, so that git starts it once,
for the fetch itself; and on macOS, Linux and Alpine a shell that waits for its
sleep and that no shell can exec away, `sh -c "sleep 7337 & wait" --` in the
first of the two, which git asks with `-G` first.

**A process that has ended and that nobody has reaped is found by `kill` with
the signal 0 to its group under Linux, and not on macOS or under Windows with
Git Bash.** Measured for the roadmap entry "The bound waits for no zombie,
bash's line stays out of stderr", of 13 November 2026: on a Mac under macOS
26.6.2, with a zombie alone in its group, kill with the signal 0 to the group
fails, read in `bsd/kern/kern_sig.c` line 1715 of xnu-12377.121.6; under Linux
that kill succeeds, measured in a container of `alpine:3.22` with bash 5.2.37
and busybox 1.37.0; and for Windows with Git Bash it is read in
`winsup/cygwin/signal.cc` lines 363 to 364 and `pinfo.cc` lines 597 to 599 of
git-for-windows/msys2-runtime at 5a1665c8, kill to a group passing over every
process that has exited. So Linux alone counts a process that has ended. Where
nobody reaps, such a process stays: after the runs fifteen zombies stood in the
container kept by `tail -f /dev/null` and none in the one started with `docker
run --init`. So the look of `bin/devloop-bounded` at a process group reads
`/proc/<number>/stat` under Linux, where `/proc/self/stat` names the shell by
the number bash knows it by, and the group stands where a process of it is in no
state Z or X, or is a zombie with more than one entry under `task`; on macOS and
under Windows with Git Bash the look is that kill.

**Under job control bash can write a line of its own to the shell's stderr at a
fork, "child setpgid (N to N): Operation not permitted", and on macOS it does
though the process group is made.** Measured for the roadmap entry "The bound
waits for no zombie, bash's line stays out of stderr", of 13 November 2026, on a
Mac without load, macOS 26.6.2 with xnu-12377.161.14 and bash 3.2.57, in a bash
started with `--noprofile --norc`, the stderr of every run read for a line the
command does not write: the line stood in 10 of 20000 runs of
`bin/devloop-bounded 60 sh -c 'exit 3'` and in 11 of 20000 runs of the bound
over a script whose interpreter is missing, every exit code 3 and 127; and in
20000 runs more, in which the command looked with ps once its stderr held
something, 4 of 14 lines named the command itself and 10 the process after it,
the watchdog, the command standing in a process group of its own in every one of
the 14, and the process the line names as well. Where bash prints it: `jobs.c`
lines 1746 to 1747 of bash 3.2.57, in `make_child`, in the child after the fork
and before the command's redirections, the parent making the same call for the
child at line 1817 and not reading its result; Apple's own build of that bash is
not read. Why the call fails, measured: both calls made at once after each of
40000 forks, the child's failed with EPERM twice and the parent's twice, the
parent's with ESRCH nine times, and the child led its group after every one, so
that the call that loses the race fails though the group is made. Not read:
`bsd/kern/kern_prot.c` lines 608 to 610 and `bsd/kern/kern_proc.c` lines 2982 to
3062 of xnu-12377.121.6, the nearest published source, give a process that calls
for itself EPERM only where it leads a session, and the kernel of that Mac is
not published. So at each of its two starts under job control
`bin/devloop-bounded` points the shell's stderr to `/dev/null` while it forks,
so that what bash writes there itself reaches nobody, and the command has its
caller's stderr back before it starts.

**Under hidepid Linux keeps from a shell the `/proc` entry of a process of the
shell's own user that `kill` reaches.** Read in four files of gregkh/linux at
the tag v7.0.14 and measured in a container of `alpine:3.22` whose `uname -r`
prints 7.0.14-linuxkit, the roadmap entry "Under hidepid the bound looks by kill
alone, its head set right", of 13 November 2026. The values: `fs/proc/root.c`
lines 52 to 58 take four, given as a number, lines 70 to 75, or by name, "off",
"noaccess", "invisible" and "ptraceable", lines 77 to 84; measured in the
container, a mount with 0, 1, 2 and 4 gives the four in that order, and one with
3 is refused, "Invalid argument". The table of mounts: `fs/proc/inode.c` lines
179 to 180, so that the options of the mount carry `hidepid=` under every value
but off and not under off; measured, `hidepid=noaccess`, `hidepid=invisible`,
`hidepid=ptraceable` and no word. What is kept from the shell, `fs/proc/base.c`:
`has_pid_permissions`, lines 745 to 762, answers under ptraceable what
`ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS)` answers, lines 754 to 755;
under a value below the one asked for, true, lines 757 to 758; for a member of
the group the mount names with gid=, true, lines 759 to 760; and else what
`ptrace_may_access` answers, line 761. `proc_pid_readdir` leaves a process out
of the listing where that answer is false at the level of invisible, lines 3602
to 3603. Whatever is opened under an entry passes `proc_pid_permission`, lines
765 to 792, which asks at the level of noaccess and returns ENOENT under
invisible, lines 779 to 787, and EPERM else, line 789; under ptraceable the
lookup of the entry itself fails, lines 3527 to 3529. When a process of the same
user is turned away, `kernel/ptrace.c`, `__ptrace_may_access`, lines 290 to 357:
a thread of the caller's own process passes, lines 311 to 312; else the caller's
fsuid has to equal the target's euid, suid and uid and its fsgid the target's
egid, sgid and gid, lines 330 to 336, or the caller hold CAP_SYS_PTRACE in the
target's user namespace, lines 337 to 338, EPERM else, line 340; then the target
has to be dumpable or the caller hold that capability, lines 353 to 354 with
`task_still_dumpable` at lines 275 to 287. Measured in the container for a user
that is not root and a python3 of that user after `prctl(PR_SET_DUMPABLE, 0)`:
listed and its stat not to be opened, "Operation not permitted", under noaccess;
not listed, "No such file or directory", under invisible and ptraceable; listed
and read without hidepid; reached by kill with the signal 0 under all four; a
python3 left dumpable listed and read under all four; and for root the one that
is not dumpable listed and read under all four. Which mount decides: the last
line of the table that mounts a file system of type proc on `/proc`, the mount
that lies on top, measured with a second proc mounted over the first, each way
round, the table listing the later mount last and the shell seeing by it. So the
look of `bin/devloop-bounded` reads `/proc/self/mounts` once for a bound, and
where that line carries `hidepid=` among its options, where the table holds no
such line or where it cannot be read, the look goes by what kill said, the side
on which no process loses its second.

**At a timeout `subprocess.run` of CPython ends the one process it started, and
what that process started runs on.** Read in `Lib/subprocess.py` of CPython at
the tags v3.14.7 and v3.12.16 and measured on macOS with Python 3.14.7 and in a
container of `alpine:3.22` with Python 3.12.16, the roadmap entry "A gh that
does not answer ends with all it started, two ends split", of 14 November 2026.
The reading: at a timeout `subprocess.run` ends the one process it started,
lines 555 to 571 and 548 to 564, by SIGKILL to its one number on macOS and under
Linux, lines 2244 and 2203, and by TerminateProcess under Windows, lines 1707
and 1673, where it then reads the output to its end without a limit, lines 566
and 559. Measured at `21fa71f`, before the build of that entry, which put every
command of `bin/devloop-auto-mode-question` and `bin/devloop-install-issues`
under `bin/devloop-bounded`: each program loaded in an interpreter of its own,
its limit set to one second and its main called, `gh` a stand-in that starts
`sleep 7383 &` and waits in `sleep 7385`, the first was back after 1.047 and
1.032 seconds and the second after 1.004 and 1.005, each with "no answer within
1 seconds" and exit 2, both sleeps found by pgrep at the return and three
seconds later. And with `gh` answering and the query under
`bin/devloop-tool-state --build playwright:webkit` a stand-in that starts
`sleep 7387 &` and waits in `sleep 7389`, `bin/devloop-install-issues` was back
after 1.270 and 1.008 seconds with the same message, the bound of the tool state
program with its watchdog and both sleeps found at the return and three seconds
later, and none of them 64 seconds later, that bound having fired. So the two
programs run each command under `bin/devloop-bounded`, which ends a command
that has not ended at its limit with its process group, and the output of a
command goes to two files and through no pipe, its input empty, so that the
call is back with the bound on every system, whatever a process that outlived
the bound holds.

**Where a tool of a recipe is missing, make names the word itself where it
executes it, and a shell names it with 127 where the recipe goes through one.**
Measured on 21 October 2026 with GNU Make 3.81, the make of macOS, the roadmap
entry "Milestone 3, part 4, built as the person decided on 20 and 21 October
2026…": a recipe `govulnchk-nothere ./...`, no shell metacharacter, make
executes the word itself and prints `make: govulnchk-nothere: No such file or
directory` and `make: *** [vuln] Error 1`, exit 2, no 127 anywhere, the same
for a path; `govulnchk-nothere ./... && true`, through the shell, `/bin/sh:
govulnchk-nothere: command not found` and `Error 127`, with `SHELL=/bin/bash`
the same with `/bin/bash:`, with `SHELL=/bin/zsh` `zsh:1: command not found:
govulnchk-nothere` and `Error 127`, and with `SHELL=/bin/dash` `/bin/dash: 1:
govulnchk-nothere: not found` and `Error 127`; `govulnchk-nothere ./... | cat`,
the shell's line and make exit 0, the pipe's status being `cat`'s, which
nothing in the hooks can read as red. Other causes: `sh -c "exit 1"`, `Error 1`
and no such line; `cat missing.txt`, `cat: missing.txt: No such file or
directory`; `cd /nowhere && ls`, `/bin/sh: line 0: cd: /nowhere: No such file
or directory`; `make -f missing.mk`, `make: missing.mk: No such file or
directory` with `No rule to make target`. The shells alone: `/bin/sh -c
govulnchk-nothere` exits 127 with `command not found`, `/bin/dash` with `not
found`. So `bin/devloop-missing-tool` reads two shapes: a shell naming the word
it could not run, with 127 in the output or as the runner's exit, and make
naming the word itself, which GNU Make 3.81 ends with `Error 1`, unless `No
rule to make target` stands beside it.

**Claude Code names the surface it runs on in one environment variable, the
same on a hook, on an insert line and in the Bash tool.** Measured on 9
November 2026 on the person's Mac, the roadmap entry "Surface reading measured,
machines for the closing runs decided.", by a probe that writes one line from a
hook on SessionStart, from an insert line of a skill and from a call of the
tool `Bash`: `claude` in the Terminal of macOS under Claude Code 2.1.321,
`CLAUDE_CODE_ENTRYPOINT=cli` on the hook, on the insert line and in `Bash`,
`TERM_PROGRAM=Apple_Terminal`; `claude` in the built-in terminal of VS Code
1.135.0, `cli` on all three ways and `TERM_PROGRAM=vscode`; the extension for
VS Code with "Use Terminal", `cli` on all three ways; the graphical panel of
the extension, `CLAUDE_CODE_ENTRYPOINT=claude-vscode` on all three ways and
`TERM_PROGRAM=vscode`; a local session of the desktop app,
`CLAUDE_CODE_ENTRYPOINT=claude-desktop` on all three ways and no
`TERM_PROGRAM`. None of the eleven pages of the vendor read for that entry
names the variable: it is the vendor's and undocumented, and where the vendor
changes it, the measurement is to be made again. Read in the program of Claude
Code 2.1.329 on 20 November 2026 and held against 2.1.328, the roadmap entry "A
handover follows the surface and the system, read by one program": the
function, the same in 2.1.328 but for its name, writes a `local_agent` that
stands in the environment as `local-agent`; turns a `cli` that stands there
into `sdk-cli` on the condition on which it sets `sdk-cli` and not `cli` where
no value stands; and without a value sets `mcp` where its arguments carry `mcp
serve` and `claude-code-github-action` under `CLAUDE_CODE_ACTION`, before it
sets `sdk-cli` or `cli`; `claude-vscode` and `claude-desktop` stay as the
environment has them. So `bin/devloop-surface` reads the surface off that
variable, and `TERM_PROGRAM` for `cli` alone, the graphical panel carrying
`TERM_PROGRAM=vscode` as well.

**On windows-latest the bash of Git for Windows answers `uname -s` with
`MINGW64_NT-10.0-26100`.** Measured on 26 November 2026 in two runs on
windows-latest, image windows-2025-vs2026 in version 20261116.315.1, under the
bash of Git for Windows, GNU bash 5.3.15, by a workflow of its own, the roadmap
entry "The guard reads a folder of Windows and asks only the installer on
PATH": `uname -s` answers MINGW64_NT-10.0-26100. So the stand-in for `uname`
behind which `scripts/devloop-run-workflow` runs the step of the self-tests a
second time answers `uname -s` with that text, the roadmap entry "The
self-tests run again as Git Bash, and the job has thirty minutes".

**GitHub runs a step without a shell as `bash -e {0}` on Linux and macOS, and a
step under `shell: bash` with `-o pipefail` as well.** Read on 31 October 2026
on GitHub's page "Workflow syntax for GitHub Actions" at docs.github.com, the
roadmap entry "Sixteen entries held, milestone 3 reached, the workflow steps
run here.": under `jobs.<job_id>.steps[*].shell`, "You can override the default
shell settings in the runner's operating system and the job's default using
the shell keyword", and the table — with no shell, on Linux and macOS, `bash
-e {0}`, "The default shell on non-Windows platforms. Note that this runs a
different command to when bash is specified explicitly. If bash is not found
in the path, this is treated as sh."; for `bash`, `bash --noprofile --norc
-eo pipefail {0}`, "The default shell on non-Windows platforms with a
fallback to sh. When specifying a bash shell on Windows, the bash shell
included with Git for Windows is used."; for `sh`, `sh -e {0}`; for `pwsh`,
`pwsh -command ". '{0}'"`, "This is the default shell used on Windows"; for
`python`, `python {0}` — and under "Exit codes and error action preference",
"By default, fail-fast behavior is enforced using set -e for both sh and
bash" and "When shell: bash is specified, -o pipefail is also applied to
enforce early exit from pipelines"; under `jobs.<job_id>.defaults.run`, "Use
jobs.<job_id>.defaults.run to provide default shell and working-directory to
all run steps in the job", and under `defaults.run`, "a default setting
defined in a job will override a default setting that has the same name
defined in a workflow". So `scripts/devloop-run-workflow` runs every `run:`
block with the shell the file gives the step, the step's `shell:`, else the
job's `defaults.run.shell`, else the workflow's, else none: the job
`stock-take` runs as `bash -e {0}` and `hooks on every system` as `bash
--noprofile --norc -eo pipefail {0}`.

**On macOS a process is shown the environment of no program of the system while
System Integrity Protection is on, and under Linux `/proc/PID/environ` gives
it.** Measured on 15 November 2026 on the person's Mac, macOS 26.6.2 with
System Integrity Protection on, Python 3.14.7, and in `alpine:3.22` with Python
3.12.16, the roadmap entry "A step counts by its own exit, what it left ends
with its job": a process started through python3 after a fork, setsid and a
second fork with a mark in its environment, and another process of the same
user reading whether the mark stands in that environment. On macOS the mark
was not found for a sleep of the system, by sysctl with KERN_PROCARGS2, which
answered with the two arguments and no string behind them, by `ps e -p PID -o
command` and by `ps -E -ww -o command= -p PID`; for a bash of the system the
same; for a python3 that is no program of the system it was found by all
three. In `alpine:3.22`, read off `/proc/PID/environ`, it was found for the
sleep, the bash and the python3. Why macOS does not show it, read in
`bsd/kern/kern_sysctl.c` of xnu at xnu-12377.121.6, lines 1480 to 1499: the
kernel leaves the environment out of its answer unless the process read is the
reader itself, is not restricted by its code signature, System Integrity
Protection is off or the reader carries the entitlement
com.apple.private.read-environment-variables, line 1346; restricted is the flag
CS_RESTRICT, `bsd/kern/kern_cs.c` lines 1738 to 1742, and csops showed it set
for the sleep and the bash and not set for the python3. GitHub's runner reads
the environment of another process in `src/Runner.Common/ProcessExtensions.cs`
at v2.338.2 off `/proc/PID/environ` where `/proc` is a directory, lines 296 to
316, and otherwise off the output of `ps e -p PID -o command`, lines 319 to
354. So `scripts/devloop-run-workflow` ties a process to its step by parent,
session and process group and not by a mark in the step's environment, and
nothing is built for a process that left the step's session and its parent on
purpose.

**On windows-latest the bash of Git for Windows finds no `pgrep` on `PATH`.**
Read off the log of the job hooks on every system (windows-latest) of run
42775649860, pull request #238, the roadmap entry "The bound ends a process
group, its self-tests run under Windows too", of 10 November 2026: the step
"what the checkout holds" prints `GNU bash, version 5.3.15(2)-release
(x86_64-pc-cygwin)`, `git version 2.56.0.windows.4` and `pgrep: not on PATH`.
A loop over the children `pgrep -P` names is empty there, and a `kill` of the
command ends the command alone. So `bin/devloop-bounded` ends the command's
process group and asks no `pgrep`, and the step "what the checkout holds" of
the job hooks on every system prints on each system whether `pgrep` is on
`PATH`.

## Who may invoke a skill

Two states, no third.

**Model-invocable** (no extra frontmatter): the description sits in context every
session, the model may reach for it, and other skills can call it. That is the
price and the point.

**User-invoked** (`disable-model-invocation: true` under `description`): costs no
context, but only a typed command starts it — no other skill can.

Which skill of this set is user-invoked stands in
`docs/handover-checks/invocability.txt`, a line for every skill, `1` where
the lock stands and `0` where none does, and the check `invocability` under
"Before a handover, run these" holds every skill to that file. What each
lock costs is written here,
because "costs nothing" was written for both and held for one.

`start-work`, the entry point. No skill runs it: every line the check
`locked-skills` under "Before a handover, run these", which holds locked skills
against their callers, prints for it names it as what sends a run on, as what
does something or as what has done it, and tells no run to run it. Its lock
costs nothing, and that is read off the check, not assumed: the lines stand in
`docs/handover-checks/locked-skills.txt`, each read, and a line that file does
not carry is red until somebody has read it.

`record-lessons`. Its lock has a price: no other skill can run it, and a build
loop has something to hand it. In `devloop-test-o` the run of 11 to 13
September 2026 fixed the same failure picture three times separately, the
threshold the skill itself names, "it happened a second time", cleared at the
second occurrence, and the run of 14 September 2026 found the standards file of
that project empty after two dozen pull requests: the one writer is the skill
nothing calls. The lock stays, and its price is met rather than paid: the one
rule of this skill that a build loop has something to hand — a rule the project
holds that nobody wrote down goes into `docs/agents/standards.md` — is said
where the review closes, in `shared/rule-not-written-down.md`, inserted under
"What happens to a finding" in `review-changes` and under step 4 of
`build-work`. The lock is not lifted, for three reasons: lifted, the
description sits in every session's context for the sake of one call; the skill
routes into four destinations where the close needs one; and the listing of
skills has a budget, so one more entry can push another out. `record-lessons`
stays the typed command for what a person notices, and the shared block names
no skill, because the check `locked-skills` prints every line of another file
that names a locked skill in backticks, and a line its list does not carry is
red.

Everything else is model-invocable, because the chain reaches it from
`start-work` or from another skill; which skills those are the same file
holds, each with its `0`. Note the consequence — the model can also reach
for `build-work` or `setup-project` on its own. If that ever proves to be a
problem, the fix is not to lock it, which would break the chain, but to keep the
gate inside the skill. For `setup-project` that gate is not a confirmation
prompt — it asks nothing, because both ways in already carry the user's intent:
either they typed the command, or they said what they wanted built and the chain
brought them here. It says what it is about to do and does it.

**A locked skill cannot be run by another skill.** The Skill tool refuses it and
tells the model to ask the user to type the command — the one thing no skill in
this set may do. So before locking a skill, check that no other skill is told to
run it.

## Before you change anything, run this

**The installed copy is the copy that runs.** A skill invoked in a session is
read out of `~/.claude/plugins/cache/`, never out of the working tree, so a
session that exercises a skill while the install is behind is exercising text
nobody is reading, and every conclusion drawn from what it did is about the older
wording. That question has exactly one moment where it can be answered: before
the first edit, while the working tree is still the main branch.

    P=~/.claude/plugins/cache/jayjay-create/devloop/$(python3 -c "import json,pathlib;print(json.load(open(pathlib.Path.home()/'.claude/plugins/installed_plugins.json'))['plugins']['devloop@jayjay-create'][0]['version'])")
    for d in skills hooks shared bin scripts output-styles; do diff -r "$P/$d" "$d"; done

Silence means the installed copy, the version `installed_plugins.json` names,
is what you are about to change, in all six directories. It does not mean that
this session carries that copy: measured on 18 October 2026, a session carried
under the heading `# Output Style: devloop:devloop` the style as it stood at
`9b40c07`, the text of the cached 0.139.0 to 0.141.0, while 0.147.0 was
installed, equal to the tree, and this check printed nothing. Anything printed
is the installed copy being behind: say so before exercising a skill, and read
what it printed rather than assuming which side is older. And a run that
exercises a skill gets a fresh test project, so that it meets nothing an older
version wrote there; a run may reuse a project an earlier run from 0.129.0 on
created, where it builds on that project's content or checks more that way, and
the milestone then names the project and the reason.

**So the session's own style is read too, before a skill is exercised.** The
text this session carries under that heading is held against
`output-styles/devloop.md` in the installed copy; where the two differ, this
session is not the one to exercise a skill in, and the run goes into a session
of Claude Code started after the update. Measured on 19 October 2026: a session
started that day, its SessionStart hook run with the source `startup`, carried
the text of the installed 0.147.0. Not measured: when Claude Code reads the
style — at the start of its process, at a new session inside it, at `/clear`,
when a session is resumed — and whether a session carrying an older style reads
its skills, shared texts and hooks out of an older copy as well, which this
check would then not see either.

**All six directories, and `hooks` is not an afterthought.** A hook runs from the
installed path too, which this session can read off a block it received:
`PreToolUse:Bash hook error:
[/Users/…/.claude/plugins/cache/jayjay-create/devloop/0.97.0/hooks/pre-tool-use-install-guard.sh]`.
So a guard edited in the working tree goes on firing in its old form until the
plugin is updated, and a run that measures a guard's behaviour after editing it
is measuring the previous version — the one failure this check exists to
prevent, in the place where it is hardest to notice, because a guard that fires
looks the same whichever copy fired it. A skill reads its shared text out of
the installed copy as well, through the program that inserts it, and Claude
Code reads a plugin's style files at start out of the installed copy, the page
"Output styles", read on 15 October 2026: a shared file, a program or a style
edited in the working tree is as invisible to a run as an edited hook.

**The version is read from the installed side, and that is the whole of the
fix.** `.claude-plugin/plugin.json` in the working tree carries a number every
change that lands raises, so from the bump until the plugin is updated after
the merge the cache directory of that version does not exist, and a check that
reads the version there answers `No such file or directory` instead of a
difference: measured on 9 September 2026, three times in one day, at 0.95.0,
0.96.0 and 0.97.0, each time while the run was doing exactly what it was
supposed to.

**Comparing against the version before the bump does not repair it**, and that
is worth writing down because it is the repair that suggests itself. Measured
on 9 September 2026: 0.96.0 was merged and released and never entered the cache
at all — the install went from 0.95.0 straight to 0.97.0 — so the predecessor's
directory need not exist either. Underneath that sits the reason that decides
it: at a handover the text being handed over is, by construction, not the
installed text, and no comparison made at that moment can be green about the
change in hand. So the check stands before the first change and not among the
checks before a handover.

**The general form: a check that is red by construction at the moment it is read
is not a check.** It is read once, explained away, and after that skipped — and
the checks standing beside it are read a little less each time, because a list
with a known-red line in it is a list you scan rather than run. Where a check
comes back red in the ordinary case, move it to the moment its answer can go
either way, or delete it. That is the same failure as a check keyed on wording
further down this page, arriving from the other side: there the check goes quietly
green and stops watching, here it goes loudly red and stops being read.

`installed_plugins.json` carries `gitCommitSha` for the installed version beside
the version itself, so reading that field against `git rev-parse origin/main`
answers the same question in one line. The diff is what is written here because a
red answer has to be acted on, and only the diff says what differs.

## A measurement only a run on GitHub can make runs on a branch of its own

What only a runner of GitHub can show, an installer's answer under
windows-latest or the form a variable takes there, is measured by a workflow
file of its own on a branch of its own, which the person pushes, and not by a
pull request. The workflow runs at the push of its branch; its log is read
outside the repository; the branch is deleted after the run, and the file
stands in no commit of main. What the run measured enters the repository
through the order it was made for, as a run with its number. A pull request
would run all five checks `main` requires where the run under Windows alone
measures, and would leave a closed pull request behind; the measurement of
what the installers answer under windows-latest, made for the order by which
the install guard reads a folder of Windows in whatever form it is written,
ran on a branch of its own, runs 45784957955 and 45787008409. It is a rule
for whoever writes an order and nothing a program runs, and so has a section
of its own, outside the heading "Before a handover, run these".

## Before a push, the branch is audited

A branch of an order gets its audit before the push, as the last part of the
order, in a session of Claude Code that did not build it, where the branch
changes behaviour, a line of code under `hooks/`, `bin/`, `scripts/` or
`.github/` that is no comment or a text the model loads under `skills/`,
`shared/` or `output-styles/`, or where it rewrites blocks of
`docs/defects.md` or paragraphs of `docs/plan.md` in numbers, each weighed
against the entries. That session reads the diff of the branch, its code and
its texts, and it searches the whole repository, with several patterns for
each subject, for every place that a change or a decision of the branch makes
wrong. What it finds in a document it mends in one commit that changes nothing
but `docs/`, so that the runs recorded on the branch count. Where the branch
adds no run to `docs/stock-take.tsv`, no run of the branch stands before that
commit, and the same commit mends a comment line of a program under `hooks/`,
`bin/`, `scripts/` or `.github/` as well, so long as every file it changes,
read without its comment lines, stands as before the commit. At any other
error in the code it stops and reports. A branch that changes comments and a
few places under `docs/` alone, its code shown unchanged by a comparison
without the comment lines, gets no audit of its own: the check of the branch
against the code before the merge reads every place it changes, holds every
sentence it adds under `docs/` against the entry that sentence names and
searches the repository as an audit does, and what it finds goes into the
patch of the merge; an audit there would read the same places a second time.
Before a milestone gets its line "Done on", an audit holds the whole of what
the milestone covers against the plan. No audit is an order of its own after a
merge, and none is made at a handover of the chat; an order that is itself an
audit is checked at the merge. What an audit after the merge found, the branch
it read had mostly caused itself, and after the merge every such finding costs
a pull request of its own: ten of the 34 merges from #228 to #261 were such
audits.

Where the reading of an audit does not fit one session, the audit runs in
parts, each in a session of its own. The parts that read change nothing and
report into one file, an error in the code among their findings; the person
decides on that report; the last part reads what is left, mends, writes the
blocks and commits. And the reading list of an audit names, for every sentence
the branch adds or changes in a document, the whole paragraph the sentence
stands in: an audit that was given the changed sentences by their diff alone
found three of its findings in the paragraphs around them.

The rule has a section of its own and does not stand under the heading below:
it is a rule for whoever writes an order and nothing a program runs, and
`scripts/devloop-stock-take` counts evidence on any line under that heading as
built, as its header says where it draws that line.

## Before a handover, run these

The checks that catch what a conversation loses. Each one has found a
real gap, or guards a mechanism that fails without a sound when nobody runs it.
Every one of them has to run on the machine it is needed on: `head -n -1` is a
GNU extension and does nothing on macOS but print an error, which is how a check
comes to report a checksum of nothing and look like it passed. Keep them to what
POSIX gives you.

**One program holds them, on every pull request and by itself.**
`scripts/devloop-handover-checks` carries every check under this heading but
one, the run of the workflow's steps, each under a name, and a paragraph below
that speaks of a check gives that name in backticks. How a command runs, what
is green, the lists under `docs/handover-checks/` for the checks whose lines
somebody has to judge, what a find carries and how the program ends, its head
says. The job `stock-take` of `.github/workflows/stock-take.yml` runs the
program as a step on every pull request, and after it the program's self-test,
which walks every check green and red, so that no red case has to be made by
hand. During a change it runs by itself as well,
`scripts/devloop-handover-checks` from the root of the repository, in a few
seconds, and after any edit to a skill it is run so. The paragraphs below keep
what the program cannot say: why a check is held, and what a line it prints
means; a check the program says everything of has none. A check that runs only
where somebody starts it costs work at every handover, and a line gone from an
output somebody reads says nothing. A run of one of these checks counts for the
stock-take as
every other run counts, by the rules the header of `scripts/devloop-stock-take`
gives in its section C.

**The checks are counted by the program, and by no sentence here.**
`scripts/devloop-handover-checks` gives on its first line the count of the
checks it holds; the run of the workflow's steps is the one check beside them,
and its command block the one block under this heading. A count written into a
sentence drifts without a sound: one check was split into three blocks while
the sentence that counted them stayed where it was, the change after it carried
the error forward, and on 9 September 2026 the sentence read thirteen against
fourteen checks.

No name in the roadmap resembles a real one without being one: `roadmap-names`.
A skill name that does not exist is made from one that does, by a typo, a
rename left behind or a plural, so it stays near the name it was meant to be,
within an edit distance of two. The check reads `docs/roadmap.md` alone and no
archive of it, `docs/roadmap-archive-<n>.md`: a hit in an archive could never
be mended, an archive never changing, and the check would be red by
construction. A name invented out of nothing it does not catch, and no form of
it could: the roadmap quotes flags, labels, tools, check classes and another
project's skill names, 138 words that are no name on 24 September 2026, the
nearest of them four edits from any, and a check that printed all of them was
read once and skipped. The distance of two holds only while the names are long,
so a name of fewer than six characters is compared for equality only, and the
day a skill gets such a name, this is the sentence that says it goes unwatched.

Invocability is set deliberately, not by omission: `invocability`. The list
`docs/handover-checks/invocability.txt` carries for every skill what "## Who
may invoke a skill" above decides, and a skill the list does not carry is red:
a new skill gets its line there when its invocability has been decided.

No skill is told to run a skill that is locked against being run:
`locked-skills`. A locked skill refuses the call and tells the model to ask the
user to type the command, which no skill here may do. The shared files are
searched too, because text inserted into a skill is that skill's text. Every
line the check prints needs an eye on it: whether the line tells a run to run
the locked skill, or names it as what does something or as where something
comes from. The lines read so and found right are those of
`docs/handover-checks/locked-skills.txt`.

Every insert line has exactly the form the frontmatter grants, and names a file
that exists: `insert-lines`. A line in a skill that starts with the insert
marker or names `bin/devloop-text` and is neither an insert line nor the grant
would run at load without being meant to, or abort the load.

Every skill that inserts anything carries the grant that lets the program run
at load without a prompt: `grant`. Without it the load aborts outside auto
mode, and in auto mode the model is told to run the command itself — the case
the measurement rules out.

The language block stands at its two places in every file: `language-block`. It
is inserted once at the top — before any heading, and in `start-work` directly
under "How to talk while doing all this", for the reason under "Numbered steps
where order matters" — and once as the very last line, and the line on skill
names stands two lines under the opening, once per file.

The notice above the first insert line is the same paragraph in every skill:
`notice`. It is the one paragraph that cannot come from the shared source,
being what the run reads when nothing was inserted, so it is the one place in
the skills where a checksum over copies remains.

Every skill expands without error — each insert line replaced by what the
program prints for it, which is what a session receives: `expansion`, which
runs `scripts/devloop-expand` over every skill. The expanded file is also how a
change to a skill is read at all, because the file on disk is not the text a
run gets.

The program under `bin/` and the tools under `scripts/` are executable, in the
working tree and in what git records, and git tracks every file there:
`executable`. A program that cannot start aborts every load that names it.

The arming command in the merge guard's message is the one in
`shared/arming-command.md`: `arming-guard`. A hook cannot insert text, so it
carries a copy, without the indentation the skills give it. The same holds for
the copy in this file, under "Arming auto-merge is allowed; merging is not",
indented as in the shared file: `arming-conventions`.

The default branch is resolved in `bin/devloop-install-record`, in
`bin/devloop-setup-state` and in `bin/devloop-start-conditions` exactly as
`hooks/pre-tool-use-branch-guard.sh` resolves it, from `origin/HEAD` and then
`main` or `master`: `default-branch`. Two guards that disagree about which
branch is the main one are worse than one: the install guard reads its record
off that branch, the setup state is read off it, and so are the start
conditions of the mode with nobody there.

The sentence naming the four forms a status takes is, in both table guards, the
one in `shared/status-forms.md`: `status-forms`. A hook cannot insert text, so
each carries a copy in its message.

The steps of the workflow run here as GitHub runs them.
`scripts/devloop-run-workflow` reads `.github/workflows/stock-take.yml` and
runs every `run:` block of its two jobs with the shell the file gives the step,
so that a step of the file runs on this machine before the pull request shows
it, and a step added to the file runs without a change to the program. Which
steps it leaves out, what it sets in the runner's place, the second run of the
self-tests as under Git Bash and how it ends, its head says. It takes a few
minutes, the stock-take and the self-tests among the steps:

    scripts/devloop-run-workflow .github/workflows/stock-take.yml

**A change to one skill is a question about all of them.** How that is done is
not written here — it is the third rule under "A field is not an answer to a
question it was not asked", which holds for any change to a rule or a command:
the search by subject, the command named, and every place looked at listed.
Three separate defects in one month were a rule written into one file that
belonged in six. Text inserted from `shared/` is the case where the places are
known in advance and the question answers itself; text that says one thing in
several wordings is the case the search is for.

The checks above find only what shows up as a difference between a skill and
what it is meant to carry. Where the shared text itself carries a wrong
reading, every skill agrees with it — see "A finding that would have passed
unsupervised gets written down".

No sentence tells a run to ask for permission to reach the next stage, or to
put a question as an either-or: `offers`. It finds an offer by its wording,
and every line it prints needs an eye on it: some are real offers that stay,
and the point is that each one gets looked at rather than assumed. The lines
looked at and left standing are those of `docs/handover-checks/offers.txt`; a
line that file does not carry is red until somebody has looked at it. Run the
program after **any** edit to a skill, not only before a handover — a rule
added at one anchor and a sentence contradicting it further down the same file
is how three of these got in. The shared files are read with the skills,
because an offer inserted into seven skills is an offer in seven skills — the
missing-command rule ends on one, and it comes out here once instead of seven
times.

Every place a run hands the user something to do says where a no leads:
`handovers`. The check above finds offers by their wording and misses one
written in other words: the rule that a build hands over an install command
was three sentences long, said what happens once it has run, and said nothing
about declining — and none of the phrasings `offers` looks for appears in it.
This one looks for the other half, the sentence that describes the yes. Every
line it prints needs an eye on it, and it is read for two things: whether the
no is there too, and whether what it promises about carrying on is something
this run can actually do. The lines read so are those of
`docs/handover-checks/handovers.txt`.

**`picks up once` was added to the phrasings, and why says something about this
check.** The install handover in `build-work` step 3 read "picks up as soon as
they say it has run", and that sentence was the defect: success came off the
user's word rather than off the result. Rewriting it to "picks up once the tool
is where that command puts it" fixed the defect and dropped the site out of
this check, which is the one site the check was written for. A check keyed to
wording loses what it watches every time the wording is improved. So the
phrasings get added as they are coined, and a line disappearing from this
output is read as a question rather than as progress: the program puts the
question, a line of the list that the check prints no more being red on the
pull request that took it.

**Two forms come out of this check, and the boundary between them is what a
reader has to see, or they will rewrite one into the other.** What releases the
run is the signal of the handover's form — their word, and for a command typed
with `!` under form A the first of two signs, the answered output of the
command or their word, as "Where the person types a command devloop hands them"
above has it — so a line resuming on it is not by itself the defect. **What
their word may not be is the evidence that the act succeeded.** Where the act
has an outcome the run can read, the signal releases it and the outcome
decides; where what is being waited for is a decision of theirs, there is no
outcome to read, the word is the thing itself, and resuming on it is the only
possible form rather than a defect. The lines of
`docs/handover-checks/handovers.txt` fall out like this, and the file holds
them and with them their number:

- **The outcome is read, by this sentence.** The install handover, the line
  `shared/install-tool.md` carries into `build-work` step 3 point 7: the tool
  is at the path that installer writes to, or the command did not do what it
  was handed over for — which the run says only where the conversation shows
  that the command ran to its end or their word under form B says that it did;
  where a command typed with `!` did not run to its end, it says what the
  conversation shows and that the tool is not there yet. This is the only line
  phrased "picks up once".
- **The outcome is read, elsewhere.** The merge handover, the one line
  `shared/merge-handover.md` carries into `build-work` step 6, `setup-checks`
  step 7 and `setup-project` step 8, and the diverged-base handover in
  `build-work` step 1. The form's signal releases the run; whether the merge
  landed is then a query like any other under "Never assert state — query it",
  which the shared text says outright — `MERGED` with a time in it, read off
  the platform, never off the output alone and never off their word — and
  `setup-checks` says in the clause before its insert line, "do not go on to
  the next step on top of an unmerged suite". **These stay exactly as they
  are.** Rewriting them into the install's form would put the reading in the
  resumption sentence, where it is already done one step later and better. Of
  this kind too is the install command `setup-checks` step 3 hands over under a
  record that says no or was never written: its step 3 reads the outcome off
  the path the installer writes to after the form's signal, a tool standing
  there taking the class into step 4 and one not standing there putting the
  same question again, until the check is chosen off or the tool stands there.
  And so is the one line `shared/fetch-three-times.md` carries into the four
  skills that fetch before a cut, a task's base, after a merge, at the mark or
  before a rebase: the person clears what stood in the way, the connection or
  the sign-in, and says so, and the fetch or the fast-forward is run again on
  their word and its outcome decides.
- **There is no outcome, and there cannot be.** `build-work`'s lifted guard
  block: what is waited for is which of two ways they want it to go. A decision
  leaves nothing on disk to look at. The word is the whole of it.

So the question to ask of a line in this output is not which wording it uses. It
is whether the act behind it leaves a result anywhere, and if it does, whether
something reads that result before the run carries on.

The unattended finish is not stated in the readiness query's vocabulary alone:
`unattended-finish`. The place that states it names the loose issues too, and
the label is what they are named by. Silence means it holds; a line means the
place has lost its loose-issue clause, or the heading it is keyed to has been
renamed — either way something needs reading. One place states the finish, the
section "## Unattended mode" of `skills/build-work/SKILL.md`, and it is the one
read here; a second place that comes to state it goes into the list of the
places the command reads.

**This one is keyed so it cannot drift, and it is worth saying how.** It stands on
two things that are not prose: a section heading, and `raised-here`, which is a
label created in the tracker rather than a wording — `setup-project` creates all
seven, and "a label that only exists in this document is not a label". Neither
moves when a paragraph is improved. Renaming a heading does not make the check
quietly pass; it makes the extract empty and the check print, which is the
failure worth having. What it cannot see is a section that names the label and
states the finish wrongly anyway. It asserts the element is present, which is the
strongest thing a static check can assert about prose.

**The check below it, `second-statement`, is keyed on wording, and there is no
drift-safe way to write
it.** What it looks for is a second statement of step 2's decision, and a second
statement can be written in any words at all — there is no identifier, no
heading and no structure that distinguishes one from a paragraph that legitimately
mentions the same situation. So it carries the same standing note as the handover
check above: **the phrasings get added as they are coined, and a line disappearing
from this output is read as a question rather than as progress.** Every line it
prints needs an eye on it, and the question to ask of each is whether it is the
decision being made a second time or a place that quotes or qualifies it; a
line read so and found sound stands in
`docs/handover-checks/second-statement.txt`.

What it prints today that file holds; where it prints nothing, the phrasings
stay, so that a second statement of the finish in those words still prints.

No comment under `hooks/`, `bin/`, `scripts/` and `.github/` carries a date but
one that belongs to what the code does: `comment-dates`. A comment is read by
whoever changes the code under it, and a date in it is the mark of history,
which a comment does not carry, "The texts devloop loads carry no date and no
history" above; of that rule the date is the part a program can find. The
check has no command: the program reads the comments itself, and what it takes
for a comment and for a date its head says. Every line it prints needs an eye
on it, and the question to ask of each is whether the date says when something
was decided, measured or changed, which goes out of the comment, or whether
the code itself works with that date or names it as an example of a form it
reads. A line read so and found to belong to what the code does stands in
`docs/handover-checks/comment-dates.txt`, its reason above it. A line of the
other kind the check prints, for a line on which a quote, a bracket or a
heredoc opens that is closed nowhere below it, says that the reading of that
file has lost its place: the file is mended, or, where the file is right and
the program reads it wrong, the line goes into the list with that reason. What
the check does not see is held by reading: history written without a date, the
names of the cases of a self-test, every other string of a program in Python,
a program in another language among them, and a comment behind code in the
body of a heredoc, the awk program of `bin/devloop-command-reader` among
those; the head of the program names all of it.

The three checks that follow hold the references between the documents under
`docs/`. None has a command: the program reads the documents itself. What each
reads and holds, form by form, and what it does not hold, the head of
`scripts/devloop-handover-checks` says, and no paragraph here says it a second
time; here stands why each is held. Without `--all` they answer for the lines
of the branch alone, so that a break standing in a line no branch touched stays
silent until a branch changes its paragraph.

An entry that a document names by its head stands exactly once, and a head the
branch adds stands nowhere else: `entry-heads`. The head is the one name an
entry has: the documents and the blocks of `docs/defects.md`, in their field
Found, find an entry by it, so that a head quoted a word off finds none and a
head standing twice finds two; a run with `--all` found two places that quote a
head without the period it ends on.

A letter or a number of a decision that a document gives an entry named by its
head stands in that entry: `entry-letters`. A document that gives a decision by
its letter sends its reader into the entry for that letter; where the entry
carries none, the reader cannot tell a slip of the letter from a slip of the
entry.

`docs/plan.md` names no line of a file but of an archive of the roadmap, by the
rule at its head: `plan-lines`. The rule stands at the head of the plan because
its line numbers had drifted by the next pull request while its section names
had not, and an archive is the one exception because it never changes.
