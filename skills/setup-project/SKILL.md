---
name: setup-project
description: Set up this repository for devloop
allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
shell: bash
---

# Set up a project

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

Produces five short files under `docs/agents/`, the task runner with its fixed
targets, and a pointer block in `CLAUDE.md`. It fills no check class:
`checks.md` leaves here with all nine `empty`, in a project with code as in one
without, and where there is code the check setup follows as a step of its own,
from the close.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

## A guard's block is not a decline

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text guard-block-intro`

- **The command really is an install.** The guard did what it was built for.
  No step of this setup needs one — nothing is installed here, the check setup
  being where a tool is installed under the record — so the command is one
  this run reached for on its own. With the user there, carry on without it
  and hand nothing over: nothing is installed in the setup, and under the
  record as it stands on the main branch — landed by this setup, or standing
  there already at a refresh — the
  check setup decides. The case with nobody there cannot arise here: the run
  without the person reaches this skill on no way — it starts in `build-work`
  and at the end of Stage 1 of `plan-work`, and nothing on its paths calls this
  skill — and a setup never runs without the person.
- **The command is not an install and the guard matched on text.** Then nothing
  needs a human decision, and raising one would put a question to somebody that
  has no answer to give. Do not raise it. Put the text through the editing tool
  rather than through the shell, and where that does not reach, the report is
  written and the run stops there.

What tells the two apart is what the command would have done, not what the guard
matched.

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## Refreshing an existing setup

Run `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-setup-state --fetch` before anything
else. It reads the main branch as last fetched, fetching first, and never the
working tree: `docs/agents/` in the tree is what this setup writes before it
lands, so a setup broken off after the write and before the merge looks set up
there and is not.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-failed`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-at-start`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

Where no `missing:` line stands in the answer, every file is
on the main branch and this is not a first setup. Do not run the steps below:
they ask questions that were answered once already, and re-asking them is how
a working project gets talked into changing its mind. One question of step 4
is put all the same: the one whose stored answer is missing on the main branch,
read where the guard reads it, through
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-install-record` after the fetch above. Where
that program answers that no record stands — `environment.md` carries no section
`## Install permission`, or the file is not there — question 3 of step 4 is put
as a first setup puts it, with the person there and in the same form, and with
its reason: in its question field, before the question line, why it comes now,
that the setup of this project is being refreshed and that no answer to this
question stands for it on the main branch, which the program has just said; "How
to ask" above wants the reason there. The answer is written into
`environment.md` under `## Install permission` as step 6 writes it, the routes
of the stack read by this run as there; where the record stands, whatever it
says, nothing is asked. A question whose answer is stored is put where the
answer is needed, wherever the stored answer is missing; the check setup puts
the question a second time where the record does not say yes, by its own text.
Where every file is missing, this is a first setup, whatever the tree holds, and
the steps below run; a branch `devloop-setup` an earlier run left with something
written on it is met at the cut, which says what happens with it. Where some
file is present and some missing, this is a refresh all the same, and a file
missing there is written from its template in step 6 the way a first setup
writes it; the two or three lines below name it.

Where that program answers that it cannot read the value — the section
stands and `install-tools` is neither yes nor no — the record stands as
well, so nothing is asked and nothing is written over it; the refresh says
that the record cannot be read, with the program's cause, and says it where
nothing changed too: the guard blocks every install on such a record, and a
finding is said whatever else is, as "How to ask" says of reporting.

Where the record says yes and names fewer places than this version writes
under a yes — the fifteen `install-place` lines of the record's template below,
a record that carries the bin directories alone, or the places for macOS and
Linux and none of those for Windows, among them — the refresh adds the missing
`install-place` lines to the section, under the ones that stand, without a
question: the question names kinds, tools and browsers for tests, and not
places, so the yes covers them, and the case returns with every version that
adds a place. The answer, the routes and the date stay as they stand. What was
added is named under what changed, below, and so stands in the pull request
step 8 opens. A record under a no is not touched.

Where the program, called with `--language` after the same fetch, answers
that no record of the language stands — `environment.md` carries no section
`## Language`, or the file is not there — the refresh writes that section as
step 6 writes it, from the language this refresh runs in: the one the
opening block names where something shows it, and otherwise the answer to
the question step 0 puts, asked here first, in the same form and saying the
same three things, before anything else of the refresh, since the question
comes wherever nothing shows the language and no record stands; an answer
that names no language and is written in none the run can tell is asked
again. Where the record stands, whatever it says, nothing is asked and
nothing is written over it: the person's language changes with what they
write, not with the record. The section written is named under what
changed, below, and so stands in the pull request step 8 opens.

Where that program answers that the value is no name of a language — the
section stands and `language:` carries something else — the record stands
as well, so nothing is asked and nothing is written over it; the refresh
says that the record of the language cannot be read, with the program's
cause, and says it where nothing changed too, as for the install record
above; the line at the session start reads none until the record is
mended, and `start-work` asks the language where nothing shows it.

Cut the branch after the last question and before the first write, under the
same name and rule as a first setup — the step below that stands between the
two. A refresh that asks nothing cuts it first, as the first thing done after
the state is read above; one that puts the install question or the question
on the language cuts it once the
answer is in. Skipping the steps below skips where that rule is written, and a
refresh that does not cut runs into the main-branch guard.

The files hold two kinds of content, and only one of them is yours:

- **This workflow's**: the tracker commands, the label vocabulary, the check
  table's header and the rules for its columns, and the fixed section headings.
  These come from the templates below and go stale when the workflow changes.
- **The project's**: the rows of the check table with their real targets and
  statuses, the glossary, the coding rules, the notes on running it locally,
  and the four records in `environment.md` — `## Install permission`,
  `## Language`, and the two the check setup writes, `## Dependency
  permission` and `## Unattended mode`.
  These were decided here and are never overwritten; a record missing on the
  main branch is not overwritten by being written, the install record and
  the language above, and the places this version adds to a record under a
  yes are added under the ones that stand, nothing of the record
  overwritten, as the refresh above says.

Rewrite the first kind from the current templates — the marker line that
step 6 puts above each file's top heading among it, written anew with the
running version — leave the second untouched,
and say in two or three lines what actually changed — named, not counted; an
install record written from the answer asked for above is among what
changed, and so is a language record written where none stood, and so are
the places added to a record under a yes, each named;
these lines stand in the body of the pull request step 8 opens as well. One
thing outside those files is this workflow's too: the two paths under `.claude/`
that Step 5 keeps out of the repository. Check `.gitignore` covers both, since a
project set up before one of them existed has only the other. If nothing
changed, say that and stop where the person typed the refresh; reached from
the entry point, say nothing and go back to it. Then land it the way Step 8
describes.

## Step 0 — Get on with it, and put what is about to happen into the first question

What is about to happen is said in the first question this setup puts, and
nothing is said before it: text before a tool call can land in a collapsed note,
and why the questions come now is part of what the first question needs, as "How
to ask" above says. Someone seeing this for the first time meets it where they
answer, not above six commands they watch run.

Where the user has typed nothing but the command, their language is taken from
what is already in front of you, as the opening of this file says — their own
instructions file where it is in your context — and the first question comes
in it; at a first setup no record of the language stands, and no document of
this project counts, whoever wrote it. Where that does not show it — no
instructions file of theirs in your context —
ask it first, before anything of the setup begins: one
question, alone in the message that ends the turn, in English, asked as text
and naming no languages, saying three things: that nothing in this folder
shows which language they write in, which one to use, and that they can
simply answer in it. A language the answer names holds, whatever language
the word that names it stands in; where it names none, the language the
answer is written in holds; and it holds from then on, the first question
of the setup coming in it. An answer that names no language and is written
in none the run can tell — "Webshop" — decides nothing: the same question
is put again, in the same form, and nothing else is said. The run
never guesses, and the question comes only where it would otherwise have to:
whoever answers through the widget's buttons alone writes nothing their
language could show in, and a first setup that runs in the wrong language is
the first thing a new user meets. Where something shows the language, it is
not asked: `start-work` asks the same question where nothing shows it and
no record of the language stands, before its introduction or before it
judges the idea, and an answer to it shows it; the refresh puts it where the
record is missing on the main branch, as "Refreshing an existing setup"
says. Step 6 writes the language this setup ran in into `environment.md`,
so that every later session reads it.

At a first setup the first question carries one sentence, by how this setup
began. Where it began with an idea in hand — from the entry point, where the
idea came with the command or was named in answer to its question, from
`untangle-idea`, or from `plan-work` — that the project is set up before
their idea is begun. Where the person typed this skill themselves, that this
project is being set up. It stands in the question field, before the
question line, where the question goes through the choice widget, and in its
message before it where it is put as text; whichever question comes first
carries it — the one on what is wrong below, or one of step 4. Where this
setup puts no question, it stands in the message with which its turn ends,
before the merge handover.
Nothing else of what it does is said there: not that it takes a few minutes,
and not that it asks along the way, which changes no answer. A refresh carries
neither: it says what changed where it lands. The one exception: where a refresh
puts the install question, that question carries its own reason, as "Refreshing
an existing setup" above says.

**Do not introduce the workflow itself, and name no stages.** Whoever arrives
here either typed the command or said what they wanted built, and in the
second case an introduction came before they named it, where one came at
all. A second one,
laid out as a numbered list of what is coming, turns a promise that nothing has
to be remembered into a process to learn.

Then get on with it. **Do not ask whether to proceed.** Reaching this skill means
the user either said what they want built or typed the command themselves; a
question with one sensible answer is noise, and it teaches them that their
answers do not matter.

Stop only where something is genuinely undecided and you would otherwise guess:
this is not a git repository, there is no remote, or the working directory does
not look like the project they meant. Then say what is wrong and ask about that.

Say nothing ahead of time about what to do at a confirmation prompt: before any
can come nothing can be decided, and by the time one comes what was said is
forgotten; the decision falls in Claude Code's own prompt, which offers to allow
a command permanently, and in auto mode no prompt comes at all.

Where a question does have options, what the person reads is the widget's
fields — the question line, and a label and a line for each answer — and not a
paragraph above them, which does not get read; so what carries the decision
stands in those fields, and step 4 says which point of a question goes in
which field.

## Step 1 — Explore, change nothing

- Git: remote, branch, whether there is any commit at all
- Whether `gh` is installed and signed in (`gh auth status`). Where it is not,
  no amount of setting up gets around it: a tracker account is a prerequisite, the
  sign-in needs the user's own browser, and creating an account is a web signup.
  Stop, and say how they sign in, step by step, last in the message that ends
  the turn: that for the work with GitHub devloop needs their GitHub account,
  and that on this machine it is not signed in yet; that where they have no
  account yet, they create it first on github.com; then the steps of the refused
  sign-in as the text on the fetch tried three times has them, form B of "Where
  the person types a command devloop hands them", since the sign-in asks — the
  terminal that rule names for the situation opened, a second terminal window,
  not the one Claude Code runs in, under `terminal` alone, because the sign-in's
  questions go only there; `gh auth login --web --git-protocol https` typed
  there; the instructions in the terminal and in the browser followed, which
  this text does not describe after the program —; and that they say here once
  that is done, and that the run then sets the project up. After their word read
  `gh auth status` again: where it says signed in, go on with this step; where
  not, say so and hand the same steps over again. Where `gh` is not installed at
  all: read the system, `uname -s` and under Linux `/etc/os-release`; read
  GitHub's own guide for it with the tools for the web, `cli.github.com` and
  under Linux the page it links for Linux,
  `github.com/cli/cli/blob/trunk/docs/install_linux.md`; and hand the command
  over as it stands there, by "Where the person types a command devloop hands
  them" and the line `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-surface` prints before
  the handover — on a Mac with Homebrew `brew install gh`, which asks nothing:
  under `terminal` and under `desktop` form A, typed here with `!`, under
  `terminal` with the sentence on „fertig“ directly before the last sentence,
  and under `panel` and `unknown` form B, typed in the terminal that rule
  names, without a `!`;
  backed before it is handed over by the vendor's own line or the path in the
  command resolving, `brew info gh` naming the version and the folder; under
  Debian or Ubuntu the
  block of that page, which runs `sudo` and so asks for their password, form B,
  in the terminal that rule names for the situation, given whole and as it
  stands, with its source,
  that it is GitHub's guide for that system; for another system the page names,
  the same with that system's name, under `windows` form B in Git Bash
  whatever the command asks. Say: that for the work with GitHub devloop
  needs the program `gh` of GitHub and that on this machine it is not installed
  yet; where they type it; the command; the backing or the source; and that the
  run then reads that `gh` is there and says how they sign in — under A at the
  first of the two signs, the answered output or their word, under B once they
  say here that it has run.
  Only where the page cannot be read, where it does not name their system, or
  where its guide needs a program this machine lacks — Homebrew on a Mac —, say
  that they install it as `cli.github.com` describes for their system and say
  here once that is done, and that the run then says how they sign in; a command
  the guide itself warns against is not given. After the signal read with
  `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-tool-state --installed`, the command as
  handed over and `gh`, both its lines: for `brew` the first reads the folder of
  `brew --prefix`; for the block of the Linux page the first says not read, its
  first word being no installer the program reads a folder off, and the second
  line, the search path, decides, `apt` putting `gh` where every search path
  reaches. Where the second line says found, go on to `gh auth status` and,
  where it is not signed in, the steps of the sign-in above; where not, say so
  with the line and hand over again. No install record opens this: the step runs
  at a first setup alone, where `docs/agents/environment.md` is not on the main
  branch and `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-install-record` answers that
  none stands, so the command is the person's, as under a no; a refresh, above,
  does not run this step, and `sudo` stays theirs under every answer.
- Is there code? Count source files outside config and docs
- Existing control documents: `CLAUDE.md`, `AGENTS.md`, `CONTEXT.md`, `docs/adr/`, `README.md`
- Task runner: `Makefile`, `justfile`, `Taskfile.yml`, `scripts` in `package.json`
- Languages and manifests: `pyproject.toml`, `package.json`, `go.mod`, `Cargo.toml`, `pom.xml`
- Existing checks: config for formatting, linting, types; test directories; `.github/workflows/`
- How the project runs locally: `docker-compose.yml`, `.env.example`, README

Not the labels of the tracker: nothing reads them — this workflow creates its
seven in step 6 in every setup and reads only its own.

## Step 2 — Nothing of what you found is said

Nothing of what step 1 found is said: it decides nothing and is no result, and
what a question of step 4 turns on stands in that question's fields.

## Step 3 — The empty case

Finding no code is not an obstacle. `checks.md` leaves this skill with all
nine classes `empty` in every project, so here it is what it is everywhere;
what differs is the close: say at the end that the check suite gets built once
there is something to check. Step 4 is not skipped: it skips the one question
that needs code to answer, and that question says so in its own condition.
Question 4 needs code: nothing runs yet, and `environment.md` says so. Every
other question is put under its condition, as with code, question 3 among
them: nothing it covers needs a stack. Yes, no and the record are as with
code, written in step 6 and landed in step 8, with no route line, since step 6
reads the routes off a stack and there is none, so that the first install this
project meets finds an answer and not the absence of one.

## Step 4 — Questions

Only these, each only under its condition. No question of this step carries a
recommendation: none decides about the product being built — question 1 decides
where this workflow keeps its work, question 4 asks a fact only they know,
question 5 how their repository is ordered, and questions 2 and 3 decide how
this workflow runs, whether it merges by itself and whether the run installs —
and a recommendation stands only on a question about the product, "How to ask"
above. One form for a choice, and the form is where its content goes: the choice
goes through the harness's choice widget, and everything that carries the
decision stands in the widget's own fields — the question field with the
question line at its end, a header, and for each answer a label and a line, its
description — within the bound the output style of devloop sets, since what does
not fit arrives cut. Nothing stands in the run's message before the widget: a
paragraph above the options does not get read, and text before the call can land
in a collapsed note. Questions 1, 2 and 5 are such choices, and several of them
may share one widget call. Question 3 is one too, and it names the field of each
of its points; its call carries this question and no other, since what needs
weighing stands alone so that it is not waved through beside other
questions. Question 4 is
open and has no options, so it is put as text, last in the message that ends the
turn, with what it needs before it. Nothing here asks about check classes or the
tools that fill them: that mapping, and whether a missing tool gets installed,
is the check setup's own question, put once the record this step writes has
landed.

1. **Issue tracker** — only if there is no remote, or several candidates.
   With exactly one remote: take it and move on, saying nothing of it.
   The tracker must *support* blocking relationships between issues; GitHub
   Issues and comparable trackers do, whether or not any exist yet. A text file
   never does — `build-work` picks the next task by which blockers are closed.
   If there is no remote at all, do not stop yet — offer to create one, since
   that is a single command and the user is right here. Ask for the name and
   whether it should be private, then `gh repo create NAME --private --source=.
   --push`. On a no, say plainly that the workflow cannot run without a tracker
   and stop, rather than merging straight to the main branch as a substitute.
   Where they want it public, the command carries `--public` in place of
   `--private`: `gh` needs such a flag where it does not ask itself.
   If no suitable tracker is available at all, stop the setup and say exactly
   that: every later step publishes specs and tasks there and picks up work from
   there.
2. **Auto-merge** — only where two things hold together: the remote has it
   switched off (`gh api repos/OWNER/REPO -q .allow_auto_merge` returns
   false), and a gate stands on the main branch already — a required check,
   or a review the protection requires — found by one of the two queries
   below. The gate is read in every project, before this condition is
   decided, and read again in step 8, off the two queries the program asks
   and prints at a mergeable value or, where it asks neither, asked there;
   nothing of it goes into `environment.md`, step 6 saying why.

   **That setting alone is not the gate, and reporting only that setting is how
   a run comes to a halt in the middle of a task.** Auto-merge can only be
   switched on for a pull request that cannot already be merged — something has
   to be outstanding for it to wait on. With no required check and no required
   review there is nothing outstanding, the request is refused, and the merge
   step has nowhere to go. Read what this repository can actually do:

   - `gh api repos/OWNER/REPO -q .visibility` — public or private.
   - `gh api repos/OWNER/REPO/branches/main/protection` — classic branch
     protection. A 404 means none only where the message in the body says
     "Branch not protected"; the endpoint needs admin on the repository, so any
     other message is a query that did not answer.
   - `gh api repos/OWNER/REPO/rules/branches/main` — rulesets, at repository and
     organisation level, needing no special rights. It is blind to classic
     protection as the one above is blind to rulesets, so a gate found by either
     is a gate and only both coming back negative means there is none.
   - **Whether the gate found above binds the account this runs as** — and this
     decides whether any of it applies here. This workflow runs as whatever
     account the tooling is authenticated with, and a gate that account can step
     past is not a gate; it is a gate for everybody else. Reporting the
     protection without this reports something that is not true where it
     matters. Each kind of gate answers it in its own place, and the classic
     endpoint can no more answer for a ruleset than it can see one:
     - Classic protection: `gh api repos/OWNER/REPO/branches/main/protection -q
       .enforce_admins.enabled`, with `gh api repos/OWNER/REPO -q
       .permissions.admin` for whether this account is one of those that would
       walk past it. Off and admin means it does not bind here.
     - A ruleset: each rule `rules/branches/main` returns carries a
       `ruleset_id`; read `gh api repos/OWNER/REPO/rulesets/RULESET_ID -q
       .current_user_can_bypass`. It answers for the account asking, which is
       the account that would merge. `never` binds. Anything else does not, and
       `pull_requests_only` least of all: in GitHub's words that actor "can then
       choose to bypass any branch protections and merge that pull request",
       which is the step this gate exists to hold. The value decides it and
       is named nowhere. Do not reach for `bypass_actors` instead — it can read
       `null` on a ruleset that answers everything else, and a run reading it
       would take that for nobody. The list at `repos/OWNER/REPO/rulesets` does
       not carry the field at all; only the single-ruleset reply does.

     Neither ruleset reading needs admin, where the classic endpoint does: in
     GitHub's words, "Anyone with read access to a repository can view its
     active rulesets."
   - **Put the two sides together the way the existence question is put
     together.** Classic protection and rulesets "work alongside each other, and
     all applicable rules are enforced", so a gate binds here if either side
     binds, and only both sides coming back bypassable means this account walks
     through. So the gate binds here where a side answered with a gate that
     binds, whatever the other did — a ruleset that binds with the classic
     query unanswered, the case of an account without admin rights — and it
     does not bind where none binds and every query that could show one
     answered: the reading `build-work` gives start condition 2 under
     "Unattended mode" and `libexec/devloop-start-conditions` reads. Where no answer
     showed a gate that binds and a query that could show one did not answer —
     `protection` needing admin and returning anything but "Branch not
     protected", a ruleset reply that does not come back, the query of a ruleset
     its rules named, or for a classic gate without `enforce_admins` the query
     for `.permissions.admin` — that is a third outcome and not a quiet no: the
     binding could not be determined, rather than a claimed gate or one ruled
     out. It is not said, and not written into `environment.md`.

   Whether a plan allows protection on a private repository has changed before
   and will again, so do not carry a table of it: those two queries answer it
   for this repository, today.

   Where no gate stands, the question is not put. GitHub accepts no auto-merge
   on a pull request that can already be merged, so with auto-merge on and
   nothing for it to wait on every merge goes to the person all the same,
   whatever they answered, the second of the three cases of step 8; and
   whether it is switched on is decided where a gate is set up, in step 8 of
   the check setup, by the question on work without them, whose yes switches
   auto-merge on itself and sets the required check up.

   Where a gate stands and auto-merge is off, a choice through the widget: in
   the user's language, every point in a field of its own, no recommendation,
   and nothing on the run with nobody there.

   - **In the header: a name for the subject**, as telling as it can be, of
     twelve characters at most.
   - **In the question line**: that auto-merge is switched off, and whether
     the run may switch it on.
   - **In the yes, label and line**: switch it on; GitHub then merges by
     itself as soon as every required check is green — and where the
     protection requires a review by another person instead of a check, the
     line names that review as what GitHub waits for.
   - **In the no, label and line**: leave it off; every merge is then made by
     the person by hand.

   On the yes, `gh api -X PATCH repos/OWNER/REPO -F allow_auto_merge=true`,
   read back with the query above: the answer of the PATCH is not the state,
   since a PATCH can answer `false` with exit 0; `-F` sends a typed value where
   `-f` sends a string.

   Of what was found, step 8 says the one sentence of the merge handover
   that fits the case, read again there off the program's `gate:` lines, or
   off both queries asked there where it printed none, and nothing more; none of
   it goes into a file, step 6 saying why. Never withhold anything over it and
   never make it a condition — the user decides what their repository is for,
   and this step's job is that they decide it knowing what holds.
3. **Install permission** — always. A choice, put through the widget in the
   user's language, this question alone in its call. This is the first asking.
   Where the unattended mode is set up later and this answer does not say yes,
   the check setup puts the question a second time, in its step 8, with the
   other line under the no. The answer goes into `environment.md` in step 6, as
   the section the guard reads; nothing is installed on it here. What the
   question covers, and nothing else:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-question`

4. **Local environment** — always where there is code, unless you could read it
   all from `docker-compose.yml` or the README. Which processes, in what order,
   on what ports. What the run read in the code — the compose file, the
   README, the scripts — stands before the question in the message that puts
   it, as what was found and not as a recommended answer.
5. **Where glossary and decision records live** — only if something already lives
   elsewhere. Otherwise `CONTEXT.md` at the root and `docs/adr/`. Decide it
   here and create nothing yet: this is the last question of the setup, the
   branch is cut once it is answered, and the two places are made in step 6,
   under `domain.md`, on that branch.

Never ask about the user's preferred language or tone here: the one question on
the language is step 0's, put before the setup begins, and tone is asked
nowhere.

## Cut the branch, after the last question and before the first write

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text cut-branch`

## Step 5 — The task runner and its fixed targets

This workflow keeps two files of local state under `.claude/`:
`check-attempts.local`, written and read by the turn-end hook, which is the only
hook that reads a file of its own; and `unattended.local`, the mark an unattended
run writes for itself where it steps out of the flow and reads at every place it
forks on the mode, and which the hook on permission prompts reads, holding the
session its third line names against the prompt's. Neither belongs in the
repository. Make sure `.gitignore` covers both — add the paths if it does not,
create the file if there is none — and do it here, where it is known, rather
than leaving a later step to notice. A refresh does the same, since a project
set up before the second file existed has only the first.


If there is no task runner, create a `Makefile`. If there is one with
different names, add thin targets that call the existing commands; leave the
existing ones untouched. What this step creates is what stands without a
decision about any class: the runner itself, `check`, `test-one`,
`services-up`, `fmt-write` and the two `.gitignore` lines above. No target for
a check class: those are the check setup's, made one per class it fills under
the names in the table below, and a class it does not fill gets **no** target.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text verdict-target`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text canonical-targets`

While no class is filled, `check` must fail rather than pass, and say that the
check suite is not configured. A green `check` over nothing is a false all-clear.
`test-one` and `fmt-write` are made the same way — each a target that fails
and says that the class it belongs to, unit and format, is not configured — so
that the names exist from here on and say what is missing rather than being
missing; the check setup gives each its command when it fills that class.
`services-up` comes from the answer to question 4, and where nothing has to
run it says so.

## Step 6 — The five files under `docs/agents/`

Each of the five records the plugin version it was written from, on a line of
its own directly above its top heading — below the frontmatter block where a
file has one, since that block is read by scripts that split on `---`:

    <!-- devloop: 0.0.0 -->

Write the running version there, read from
`${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`, at a first setup and at a
refresh alike. `libexec/devloop-setup-state` reads it off the main branch and
prints it on a `marker:` line, `none` for a file without one, and the entry
point compares it with the running version at its step 1 to decide a refresh, so
that a project set up fresh is not refreshed at its next start for a marker it
lacks.

### `checks.md`

Read by shell scripts. Keep the column count and order exactly. This skill
writes the header and the nine rows, every one of them `empty`, in a project
with code as in one without; no other status comes from here. `filled` and
the two forms of `skipped` are the check setup's to write, and its rules for them
stand there.

    ---
    runner: make
    all: check
    ---

    # Checks

    | Class | Per-file | Whole | Files | Duration | Blocking | Status |
    |---|---|---|---|---|---|---|
    | format | - | - | - | - | - | empty |
    | lint | - | - | - | - | - | empty |
    | types | - | - | - | - | - | empty |
    | unit | - | - | - | - | - | empty |
    | integration | - | - | - | - | - | empty |
    | end-to-end | - | - | - | - | - | empty |
    | secrets | - | - | - | - | - | empty |
    | dependencies | - | - | - | - | - | empty |
    | code-security | - | - | - | - | - | empty |

    ## Running a single test

    make test-one NAME=<test name>

    ## What these checks do not cover

    - <one line per gap>

    ## Services that must be running

    make services-up

- The two target columns hold **bare target names** — `lint`, not `make lint` and
  not `` `lint` ``. A shell script reads this column and puts the runner in front.
  `-` means the class has no target that way, which is every row written here.
- `Files`: comma-separated glob patterns; `-` means it applies to everything.
- `Duration`: rough, like `<1s`, `20s`, `4min`. It decides where the class runs.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text status-forms`

- That sentence is all the `Status` column takes, spelled exactly: two guards
  read the column and name a cell in any other form. `empty` means
  nobody has judged the class yet, and it is what every row says when this
  file is written, with code as without. `filled` and the two forms of
  `skipped` are decisions
  the check setup records, under its own rules — a target that exists, calls a
  real checking tool and has been seen going red, a state of the project or
  of this machine that keeps the class off, or the user's own reason; a
  reason is one line, plain ASCII, no `|`, because the parsers
  split the row on it by position. Never guess a status, and never write one
  here.
- `Blocking` is `yes` or `no` on a row whose `Status` is `filled`, and `-` on
  every other row, since a class with no target cannot block anything: one
  value for a row that is not filled, in this rule, in the column and in the
  rows above.
- The section "What these checks do not cover" is mandatory. Written here it
  carries one line: that no class is decided yet. The check setup rewrites it
  from the table it writes.

### `issue-tracker.md`

Where issues live, and the exact commands — including the one that asks what is
open, which covers pull requests as well as issues. The seven labels and what
they mean:
`needs-triage` (new), `needs-info` (waiting on an answer), `being-planned` (a
spec is being written into it right now — nobody acts on it, not an agent and
not a human), `ready-for-agent` (a standalone issue a human has judged buildable
as written — never on a task under a spec, where readiness is the blocker query
instead), `needs-human` (needs a human decision), `wont-do` (declined, with a
reason), `raised-here` (this workflow raised it against work in this project,
rather than somebody filing it from outside).

Create all seven in the tracker as part of this step, in every setup, whatever
labels the tracker carries beside them: none of those is deleted for it, and
this workflow reads only its own; a label of one of the seven names that
stands there already is left as it stands, since `gh label create` refuses a
name that exists. A label that only exists in this document is not a label.
That seven labels were created in the tracker, with which the state of the
work is marked, with one named as the example — `needs-human`, for when they
have to decide — is said in one sentence in the message with which the
setup's turn ends, before the merge handover.

`raised-here` exists because nothing else in an issue can carry that fact. The
author is the account the tooling runs as, which is the user's either way, so it
cannot tell one from the other — and how a loose issue gets treated turns
entirely on which it is. Anything without the label is from outside, and that is
then a reading rather than a guess — all but the one issue devloop files
without it on purpose: the issue of a change set aside at a fetch whose
bring-back met a change from GitHub, labelled `needs-human` alone so that no
build takes it up as work. That one is not
from outside, and it is left all the same.

For GitHub, write these in verbatim, with OWNER and REPO filled in. Later steps
read them from here; do not leave the reader to guess the API.

    ## Ordering work

    Tasks are sub-issues of their spec. Dependencies are real, queryable
    relationships — never prose in the body.

    Get an issue's node ID:

        gh api graphql -f query='{repository(owner:"OWNER",name:"REPO"){issue(number:N){id}}}' -q '.data.repository.issue.id'

    Attach a task to its spec:

        gh api graphql -f query='mutation{addSubIssue(input:{issueId:"PARENT_ID",subIssueId:"CHILD_ID"}){issue{number}}}'

    Record that one task waits for another:

        gh api graphql -f query='mutation{addBlockedBy(input:{issueId:"WAITING_ID",blockingIssueId:"MUST_FINISH_FIRST_ID"}){issue{number}}}'

    Ask which task is ready — open, zero open blockers, and no open pull
    request already building it:

        gh api graphql -f query='{repository(owner:"OWNER",name:"REPO"){issue(number:SPEC){subIssues(first:20){nodes{number title state blockedBy(first:10){nodes{number state}} closedByPullRequestsReferences(first:10){nodes{number state}}}}}}}' -q '.data.repository.issue.subIssues.nodes[] | select(.state=="OPEN") | "\(.number) \(.title) | open blockers: \([.blockedBy.nodes[] | select(.state=="OPEN")] | length) | open pull requests: \([.closedByPullRequestsReferences.nodes[] | select(.state=="OPEN")] | length)"'

    Ask what is in flight — every open issue **and** every open pull request,
    in one command. Two commands would be two things to remember, and the
    second is the one that gets forgotten:

        gh api graphql -f query='{repository(owner:"OWNER",name:"REPO"){issues(states:OPEN,first:50){totalCount nodes{number title author{login} parent{number} subIssues(first:50){totalCount nodes{state}} labels(first:10){nodes{name}}}} pullRequests(states:OPEN,first:50){totalCount nodes{number title isDraft viewerDidAuthor author{login} closingIssuesReferences(first:10){nodes{number state}}}}}}' -q '"open: \(.data.repository.issues.totalCount) issues, \(.data.repository.pullRequests.totalCount) pull requests (50 of each shown)", (.data.repository.issues.nodes[] | "issue \(.number) | parent: \(.parent.number // "-") | tasks open/total: \([.subIssues.nodes[] | select(.state=="OPEN")] | length)/\(.subIssues.totalCount) | labels: \([.labels.nodes[].name] | join(",")) | by: \(.author.login // "-") | \(.title)"), (.data.repository.pullRequests.nodes[] | "pull request \(.number) | draft: \(.isDraft) | mine: \(.viewerDidAuthor) | by: \(.author.login) | closes: \(if (.closingIssuesReferences.nodes|length)==0 then "-" else ([.closingIssuesReferences.nodes[] | "\(.number) \(.state)"] | join("; ")) end) | \(.title)")'

    A spec is an open issue with children. An unfinished planning carries
    `being-planned`. A loose issue has neither. **An open pull request is work
    that is built and has not landed** — the ordinary way a session ends, not an
    exception, because a build opens the pull request and then either arms the
    platform or hands the merge over, and nothing moves until the user says it
    has landed.

    What those two return, beside what each value is read for:

    - `issues` returns issues and never pull requests. Its nodes are of type
      `Issue`, and `PullRequest` is a different type, so no filter and no state
      makes a pull request appear there. The REST endpoint
      `repos/OWNER/REPO/issues` does mix the two, which is where the expectation
      that one query covers both comes from.
    - `states:OPEN` on `pullRequests` is read for "not landed yet", and that is
      what it says. **A draft is inside it**: a draft's own `state` reads
      `OPEN`. Draft is a separate field, not a state.
    - `viewerDidAuthor` says whether the account this runs as opened the pull
      request, which is what "is this ours" asks. It does not say whether the
      branch sits on a fork — that is `isCrossRepository`.
    - `author` on an issue, its `login` in the `by:` column, says who opened
      it — a person, or an app such as Renovate — and is read for naming them
      where the start offers an open issue devloop did not write. It does not
      say whether devloop wrote the issue: devloop writes as the account this
      runs as, so its own issues are told apart by what they are — a finding
      by `raised-here`, a map by `untangle:map`, a spec by its children, the
      tickets and tasks under them by their parent, an unfinished planning by
      `being-planned`, the issue of a change set aside by `needs-human` alone
      — and `-` stands where the author's account is gone.
    - `closingIssuesReferences` says which issues this pull request would close
      on merging, each with its own `state`, and it is read for "which work is
      this". It is filled from a closing keyword in the body or the commits and
      is empty without one; a bare `#N` in a title is text and not a link. Empty
      means the pull request names no work, not that it has none — and a branch
      name is not this field.
    - `closedByPullRequestsReferences` is the same relationship read from the
      issue, and it is read for "is this task already built". Its
      `includeClosedPrs` argument defaults to false, which does **not** mean
      only open ones come back: merged ones come back as well. Filter on each
      node's own `state`; never on the argument name.

    Ask which `raised-here` issues carry a given line of `standards.md`. The
    close of a review asks this of every rule there before it takes one out,
    and a rule any issue cites stays; the line goes in verbatim, as it stands
    in the file:

        gh issue list --label raised-here --state all --limit 500 --json number,body -q 'map(select(.body | contains("THE LINE")) | .number)'

The mutation is `addBlockedBy` with the fields `issueId` and `blockingIssueId`.
There is no `addIssueBlockedBy`; guessing that name fails.

For any other tracker, work out the equivalent and write it down the same way.
If it has no queryable blocking relationship, stop the setup — see above.

### `domain.md`

First the two places question 5 of step 4 decided on, where nothing lived
elsewhere: **create both as files that git can carry, and say you did.**
`CONTEXT.md` gets a heading and a line saying it stays empty until the first
term comes up; `docs/adr/` gets a `README.md` saying what belongs in it. A bare
`mkdir` leaves an empty directory, git does not track one, and nobody who
clones the repository ever sees it. Then where the glossary and the decision
records live — the two just created, or what question 5 found living elsewhere
— checked to be there before the pointer is written: a pointer to something
that does not exist is the one outcome to avoid. That terms go into
the glossary the moment they come up, not collected later. The three tests for writing a
decision record: hard to reverse, surprising without explanation, the result of a
real trade-off. The format: title, context, decision, binding consequences, status
only for superseded or deprecated, rejected options only when the rejection is not
obvious, and one line — "What would make this decision invalid".

### `standards.md`

Coding rules of this project beyond what a tool already enforces. If you find
none, write that down — empty is more honest than invented. Write it as the
file's state and not the repository's — none recorded yet, rather than there
is no code — because that line stands until the first rule replaces it: from
here on the file is written at the close of every review, where a finding no
written rule would have caught adds one.

### `environment.md`

Processes, order, ports, which terminal window stays occupied. What to pull after
which kind of change: new dependency, schema change, new setting, server code,
frontend only. Which runs cost money and which path is free.

This file carries no section on what checks a merge, and who. No part of devloop
reads it; the protection is read off the platform — by `libexec/devloop-arm` on its
`gate:` lines, by start condition 5 of `build-work`, by `plan-work` reading the
conditions of the unattended mode; a protection written down goes stale at its
next change, in step 8 of the check setup at the latest; and what the person
needs in a case the merge handover tells them. A section an earlier setup wrote
stays as it stands, and a refresh leaves it: nothing reads it.

Also the answer to question 3 of step 4:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text install-record`

Here that pull request is step 8's. Nothing is installed during this setup —
no class is filled
here — so the first install a project meets is the check setup's, after step
8, with the record in front of the guard.

And the language this setup ran in with the person, as a section of its own
in the same shape, one key and one value per line, ASCII only: the English
name of the language — `German`, `Spanish` — in letters, spaces and hyphens,
a letter first and at most 40 characters, since the program that reads the
record takes no other value, and the date; the language is the one step 0
took from what they wrote, from their instructions file, or from their
answer to its question:

    ## Language

    language: German
    language-recorded: YYYY-MM-DD

Every later session takes it from there where nothing the person has written
and no instructions file of theirs shows the language: the session-start hook
gives the run its line, `[Language]`, read through
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-install-record --language` off the main
branch as last fetched and never off the working tree, counting once the
pull request carrying it has landed there and been fetched back; the opening block
says where it stands in that order, and no document of the project counts,
this file among them. A record whose value is no such name reads as none on
that line, with the program's cause, and a session then asks as where none
stands. The record is the language of the person who set
the project up and does not change from session to session: a refresh leaves
it as it stands and writes it where it is missing on the main branch, as
"Refreshing an existing setup" says; the person's language changes with what
they write, never with the record.

Two more sections of this file are not written here. `## Dependency
permission` holds the answer on whether the run may enter check tools in the
project's dependency file, and `## Unattended mode` the answer on whether
work may run in this repository with nobody there. The check setup puts both
questions and writes both sections, in the same shape, and it rewrites the
answer of the install record where the question is put a second time. A
refresh leaves all three sections as they stand, with two exceptions on the
install record: where it is missing on the main branch, it writes it from
the answer it asked for, and where it says yes and names fewer places than
this version, it adds the missing places, as "Refreshing an existing setup"
says.

## Step 7 — Pointer block in CLAUDE.md

Append to an existing `CLAUDE.md`, delete nothing. Create it if absent.

    ## Control documents

    - docs/agents/checks.md — how to check this project
    - docs/agents/issue-tracker.md — where issues live
    - docs/agents/domain.md — glossary and decision records
    - docs/agents/standards.md — coding rules
    - docs/agents/environment.md — running it locally

## Step 8 — Land the setup on the main branch

The setup must be on the main branch before any other work starts. A task branch
cut afterwards would not carry `docs/agents/`, and every other skill would find
nothing.

**Never merge yourself.** Open a pull request and arm the platform to merge it
once the gates pass — performing the merge is a shared-state action, and the same
rule holds in every later stage. Arming is a mutation of its own and cannot
merge:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text arming-command`

`gh pr merge --auto` is not a substitute: the tool drops that flag whenever the
pull request is already mergeable and merges on the spot.

Commit, open a pull request, arm it, and then prove the merge where it happens —
`gh pr view --json state,mergedAt`, `MERGED` with a time in it — before offering
anything on top of it. A report of success is not evidence, and the git log
immediately after arming is not evidence either: the platform has not merged at
that moment, so the log can only carry it after a fetch, once the platform says
it did. **Once the merge is proven, fetch, fast-forward the local main branch
and switch to it, and delete `devloop-setup` locally and, by the rule below,
on the remote, before anything follows.** The fetch is tried
three times, by the command under "When the main branch cannot be fetched or
fast-forwarded" above; where the third attempt fails too, or the
fast-forward fails, stop as that section says, opening with that the merge
has landed on GitHub and nothing is lost, and that only the local main
branch cannot be brought to that state, and the check setup is not offered,
as it is not on a blocked merge below: nothing is built on a main branch
not brought to the state that landed. The check setup that
follows in a project with code cuts its branch from there; a refresh cuts
under this step's own name, and a branch a squash merge left standing keeps
a commit of its own, so that the cut would switch back to it; and the install
guard reads the
record off the main branch as last fetched — a merge proven at the platform is
not yet fetched. If a check gate blocks the merge, say so and stop here; do not
offer the next step on top of unmerged setup. **This step does not wait inside
its answer**: nothing reaches it unattended — that mode refuses to start while
any class in `checks.md` is `empty`, and this setup is what makes a `checks.md`
possible at all — so there is a person here, and the waiting form in
`build-work` step 6 is written for the case where there is not.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text branch-deletion`

Arming can also be refused, and for three different reasons. Auto-merge may be
switched off on the repository — `gh api repos/OWNER/REPO -q .allow_auto_merge`
returns false, and that is the only one this field answers: it reads true in a
repository with a required check and in one without alike. Switched off is the
ordinary state at a first setup, question 2 of step 4 being put only where a
gate stands already, and the check setup's step 8 switches it on where it sets a
gate up, so nothing here asks them to. Switched off, it is this case only where
a gate stands, as the handover has it: where none does, the program answers
`no required check:` at a mergeable value, and the case is the second, whatever
the field reads. Or there may be no gate for it to wait on at all. Or there is
a gate, auto-merge is on and this pull request is already past it: the
required check has gone green, nothing is outstanding, and GitHub will not arm
what it would merge on the spot.
The program reads `mergeStateStatus` once a second and arms in the pass that
reads `BLOCKED`, the state that accepts it, since a reading in one call and the
arming in the next leave room for it to move; its last line says how it ended.
`CLEAN`, `HAS_HOOKS` and `UNSTABLE` mean nothing is outstanding — which is
either everything having run or nothing having started, and a freshly pushed
branch is the second — and the program arms on none of them. The head commit's
`statusCheckRollup`, which it reads, separates them: it sees Actions check runs
and older commit statuses alike, since `StatusCheckRollupContext` is a union of
`CheckRun` and `StatusContext`. The required names come from the same two gate
queries — `required_status_checks.contexts` for classic protection,
`parameters.required_status_checks[].context` for a ruleset — which it runs
itself and prints on its `gate:` lines. A required name with no entry, an entry
whose `status` is not `COMPLETED`, or a status context still `PENDING` or
`EXPECTED`, means the check has not run yet: not a refusal case, so it reads on,
sixty seconds a call, and arms on the `BLOCKED` it moves to; where it ends with
`not started:`, call it once more, two minutes in all. Only every required check
`COMPLETED` makes this a pull request past its gate, `past its gate:`; two
minutes run out is not taken for a gate already passed. `UNKNOWN` is a missing
answer rather than a state: GitHub computes mergeability when it is asked for,
so the program reads again a few seconds later and uses that second value; a
second `UNKNOWN` is not read a third time but goes to the rollup. `BEHIND` means
the branch is behind the base and the required check ran against a state that is
not what would be merged, and the program ends with `behind:` — fetch, three
attempts, by the command under "When the main branch cannot be fetched
or fast-forwarded" above, and where the third fails too, stop as that section
says, opening with that the pull request has to be brought up to the latest
state of the main branch before it can be merged and that this is not possible
just now, nothing armed and no merge handed over; then rebase onto the base and
force-push, which lands nothing anywhere and is not the merge this step may not
perform, and call the program again, whose next reading is `BLOCKED` with arming
accepted.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text empty-read`

The same distinction holds one step earlier: a required name missing from the
rollup is an answer and waiting helps, a rollup query that did not answer is not
and waiting does not, and the program ends with `no answer:` where the second
did not answer either.

A value in none of those groups is put in none of them: the program names it
on a `cannot be placed:` line and arms all the same; name it as it read and
say it cannot be placed, rather than turning it into one of the three cases,
two of which are the program's own answer, since it arms on no mergeable value
— `no required check:` and `past its gate:` — and the first GitHub's,
`refused:`, or, where a gate stands and auto-merge is off, `past its gate:` as
well. Then read whether a gate exists off the two queries of step 4,
`branches/main/protection`, where a 404 means none only with "Branch not
protected" in the body, and `rules/branches/main`, which is blind to classic
protection: off the program's `gate:` lines where it read a mergeable value and
printed them, and asked here where it printed none, not off the reading of
step 4. A gate found by either is a gate. Where neither query answered, say the
rights did not allow finding out rather than naming a case. None of the three is
something this step changes. Then the handover, the same text the build step and
the check setup hand a merge over with:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text merge-handover`

## Step 9 — Close

Five lines at most: which files you wrote, which targets you created, that
every check class is `empty`, and where the install answer stands: the section
`## Install permission` of `environment.md`, which carries the answer, the
places a yes opens and the routes of the stack.

Then name **no command**, and do not ask permission to carry on. Say what
happens next, in plain words, and do it, since nothing here is the user's to
decide:

- Code in the repository: say that the setup is done and that the checks are
  now set up as a step of their own, then run `setup-checks`. Every project
  with code takes this route, since no class is filled here; which classes,
  with what tools and at what cost is that skill's to present, not this
  close's.
- No code: say the check suite is better built once there is something to
  check, and that it comes up by itself once code has landed. Then, if they
  have already said what they want built, say the setup is done and carry
  straight on into planning it; if they have not, say the setup is done and
  ask what to build — that one is a real question, and it is the only one
  here. Either way the next stage is `plan-work` — never send them back to the
  entry point they came from, which would run this setup again.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
