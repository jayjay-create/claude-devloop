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

Produces five short files under `docs/agents/`, the task runner with its
fixed targets and a pointer block in `CLAUDE.md`, and protects the main
branch where step 9 says so — all of it on the one branch `devloop-setup`,
in one pull request that GitHub merges by itself where the protection
stands. It fills no check class itself: in a project with code it calls
`setup-checks` on that branch, which decides every class, and in one without
`checks.md` leaves here with all nine `empty`, for the first task that
brings code to decide.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text project-language`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

## When a command does not answer

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text command-does-not-answer`

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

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
a working project gets talked into changing its mind — all but where one of
the two sections after this one brought the run here.
Where every file is missing, this is a first setup, whatever the tree holds, and
the steps below run; a branch `devloop-setup` an earlier run left with something
written on it is met at the cut, which says what happens with it. Where some
file is present and some missing, this is a refresh all the same, and a file
missing there is written from its template in step 6 the way a first setup
writes it; the two or three lines below name it.

Where `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-record --language`, run after
the fetch above, answers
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
changed, below, and so stands in the pull request step 10 opens.

Where that program answers that the value is no name of a language, the record
stands as well, so nothing is asked and nothing is written over it; the
refresh says that the record of the language cannot be read, with the
program's cause, and says it where nothing changed too.

Cut the branch after the last question and before the first write, under the
same name and rule as a first setup — the step below that stands between the
two. A refresh that asks nothing cuts it first, as the first thing done after
the state is read above; one that puts the question
on the language cuts it once the
answer is in. Skipping the steps below skips where that rule is written, and a
refresh that does not cut runs into the main-branch guard.

The files hold two kinds of content, and only one of them is yours:

- **This workflow's**: the tracker commands, the label vocabulary, the check
  table's header and the rules for its columns, and the fixed section headings.
  These come from the templates below and go stale when the workflow changes.
- **The project's**: the rows of the check table with their real targets and
  statuses, the glossary, the coding rules, the notes on running it locally,
  and the record in `environment.md`, `## Language`.
  These were decided here and are never overwritten; a record missing on the
  main branch is not overwritten by being written, the language above.

Where `environment.md` carries a section `## Install permission`,
`## Dependency permission` or `## Unattended mode`, the refresh takes it out,
heading and lines: a run that met one would take it for holding, and what
the third recorded is the person's own now, stored as step 4 stores it. What
was taken out is named under what changed, below. A section `## Installed
outside the project` stays as it stands.

Rewrite the first kind from the current templates — the marker line that
step 6 puts above each file's top heading among it, written anew with the
running version; the tracker commands need `gh` from 2.94 on, so read
`gh --version` first, as step 1 does and with what it hands over where the
version is older — leave the second untouched,
and say in two or three lines what actually changed — named, not counted; a
language record written where none stood is among what
changed, and so is a section taken out, each named;
these lines stand in the body of the pull request step 10 opens as well. Two
things outside those files are this workflow's too: the two paths under
`.claude/` that step 5 keeps out of the repository — check `.gitignore`
covers both, since a project set up before one of them existed has only the
other — and the `check` target, written anew in the form of step 5 where it
stands in an older one. If nothing changed, say that and stop where the
person typed the refresh; reached from the entry point, say nothing and go
back to it. Then land it as step 10 says; a refresh runs neither step 8 nor
step 9.

## Changing what the person is there for

Reached in a project that is set up: by the person's own word, that they
want to be there for something else than they chose, or that the check on
GitHub can start now; from the entry point, where no answer is stored on this
machine; and from a stage that was about to go alone and found the protection
or auto-merge gone, with the answer that is stored. Of the steps below only the
ones named here run. Read the protection first, as step 3 does. Take the
answer from what they said or from what is stored; where they want another
than the one stored and do not say which, or nothing is stored, put question
1 of step 4, under its condition on step 3 alone, and store it as that step
does. Then:

- **One of the first two answers, and no gate that binds**: run step 9. What
  it writes lands through step 10 in a pull request of its own, on the
  branch a refresh cuts — after `setup-checks`, called on that branch, where
  a class is still `empty` and the project holds code. Where nothing is to
  be written, the workflow file standing on the main branch already with its
  job `check` and no class `empty`, no branch is cut, and points 1, 3 and 4
  of step 9 run alone.
- **One of the first two answers, and a gate that binds**: auto-merge is
  switched on as step 9 does it, and nothing else.
- **The third answer**: nothing is taken back. The protection stays, and
  every task comes to them.

Where they changed the answer, one sentence confirms it in the next message
that ends a turn: under the first, that everything runs by itself after the
idea from now on; under the second, that it does so once they have chosen the
design; under the third, that they are asked at every decision.

What step 3 finds in the way — no protection offered, an account that may
not protect — is said as step 4 says it, and `every` is stored.

## Where only the checks are open

Reached in a project that is set up, holds code and carries a class still
`empty`, from the entry point or from `setup-checks` typed by the person with
the main branch checked out. Cut the branch as a refresh does, run step 8 and
step 10, and go back to where this was called from; the next message that ends
a turn says which checks run now, and which are off and why, in ordinary
words. Where the main branch holds no code, the code standing on
a branch of the person's, nothing is cut: say that the checks are decided on
the branch that carries the code, and stop.

## Step 0 — Get on with it, and put what is about to happen into the first question

What is about to happen is said in the first question this setup puts, and
nothing is said before it: text before a tool call can land in a collapsed note,
and why the questions come now is part of what the first question needs, as "How
to ask" above says.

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
carries it — the one on what is wrong below, the one of step 2, or one of
step 4. Where this setup puts no question, it stands in the message with
which its turn ends.
Nothing else of what it does is said there: not that it takes a few minutes,
and not that it asks along the way, which changes no answer. A refresh carries
neither: it says what changed where it lands.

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

Stop only where something is genuinely undecided and you would otherwise
guess: the working directory does not look like the project they meant. Then
say what is wrong and ask about that. A folder that is no git repository
yet, or has no repository on GitHub, is not that case: step 2 asks about it.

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
  sign-in as the text on the fetch tried three times has them — a terminal
  window of their own opened, as "Where the person types a command devloop
  hands them" has it; `gh auth login --web --git-protocol https` typed
  there; the instructions in the terminal and in the browser followed, which
  this text does not describe after the program —; and that they say here once
  that is done, and that the run then sets the project up. After their word read
  `gh auth status` again: where it says signed in, go on with this step; where
  not, as "Where the person types a command devloop hands them" says. Where
  `gh` is not installed at
  all: read the system, `uname -s` and under Linux `/etc/os-release`; read
  GitHub's own guide for it with the tools for the web, `cli.github.com` and
  under Linux the page it links for Linux,
  `github.com/cli/cli/blob/trunk/docs/install_linux.md`; and hand the command
  over as it stands there, by "Where the person types a command devloop hands
  them" — on a Mac with Homebrew `brew install gh`,
  backed before it is handed over by the vendor's own line or the path in the
  command resolving, `brew info gh` naming the version and the folder; under
  Debian or Ubuntu the
  block of that page, which runs `sudo` and so asks for their password,
  given whole and as it stands, with its source,
  that it is GitHub's guide for that system; for another system the page names,
  the same with that system's name. Say: that for the work with GitHub devloop
  needs the program `gh` of GitHub and that on this machine it is not installed
  yet; where they type it; the command; the backing or the source; and that the
  run then reads that `gh` is there and says how they sign in.
  Only where the page cannot be read, where it does not name their system, or
  where its guide needs a program this machine lacks — Homebrew on a Mac —, say
  that they install it as `cli.github.com` describes for their system and say
  here once that is done, and that the run then says how they sign in; a command
  the guide itself warns against is not given. After their word read whether
  `gh` is there, `command -v gh` and `gh --version`: where it is, go on to
  `gh auth status` and,
  where it is not signed in, the steps of the sign-in above; where not, as
  "Where the person types a command devloop hands them" says. No plan and no
  proposal carries a yes
  at this point, so the command is the person's, and a command with `sudo`
  is theirs always.
- Which `gh` it is, once it is signed in: `gh --version`. The commands step 6
  writes for ordering work need 2.94 or newer, compared number by number:
  2.103 is newer than 2.94. Where it is older, hand over the command that
  updates it by the rules for the one that installs it, above: the system
  read, GitHub's own guide for it, the command as it stands there — on a Mac
  with Homebrew `brew upgrade gh`, backed as `brew install gh` is. Say: that
  for the work with GitHub devloop needs the program `gh` from version 2.94
  on and that on this machine version so-and-so is installed; where they
  type it; the command; the backing or the source; and that the run then
  reads the version again and goes on. After their word read `gh --version`
  again: where it is new enough, go on with this step; where not, as "Where
  the person types a command devloop hands them" says.
- Is there code, as step 5 counts it for the `check` target
- Existing control documents: `CLAUDE.md`, `AGENTS.md`, `CONTEXT.md`, `docs/adr/`, `README.md`
- Task runner: `Makefile`, `justfile`, `Taskfile.yml`, `scripts` in `package.json`
- Languages and manifests: `pyproject.toml`, `package.json`, `go.mod`, `Cargo.toml`, `pom.xml`
- Existing checks: config for formatting, linting, types; test directories; `.github/workflows/`
- How the project runs locally: `docker-compose.yml`, `.env.example`, README

Not the labels of the tracker: nothing reads them — this workflow creates its
seven in step 6 in every setup and reads only its own. And nothing of what
this step found is said: it decides nothing and is no result, and what a
question turns on stands in that question's fields.

## Step 2 — The repository on GitHub, before any other question

Everything below reads GitHub, so the repository stands there first, with
its main branch on it. A repository this run creates makes the project a new
one in what follows; every other project was on GitHub already.

- **The repository stands on GitHub, and the main branch with it**: nothing
  is asked and nothing is said. With several remotes that could be the one,
  ask which.
- **No repository on GitHub** — no remote, or a folder that is no git
  repository yet: ask about it first and alone, a choice in the form step 4
  describes. In the question line: that the project needs a repository on
  GitHub, where devloop keeps the tasks and the pull requests, and whether
  to create it under the name of the folder; another name is typed in place
  of an answer. The answers: create it private; create it public; and no,
  with where that leads: the setup stops here, since the workflow cannot run
  without a tracker, and nothing is lost. Merging straight to the main
  branch is no substitute. On a yes: `git init -b main` where this is no git
  repository; an empty commit where it has none, `git commit --allow-empty
  -m "Start the repository"`, the one commit this setup makes on the main
  branch, since a branch stands on GitHub only with a commit on it; then `gh
  repo create NAME --private --source=. --push`, with `--public` in place of
  `--private` where they chose that: `gh` needs one of the two where it does
  not ask itself.
- **The repository stands on GitHub and the main branch does not**: the
  empty commit where there is none, then `git push -u origin main`.

The tracker must support blocking relationships between issues, since
`build-work` picks the next task by which blockers are closed; GitHub Issues
do, whether or not any exist yet. Where the remote is no such tracker, stop
the setup and say exactly that.

## Step 3 — Read the protection

Read here, once the repository stands on GitHub, and read again wherever a
step below turns on it, never remembered. This is the one place that says
how:

- **Whether GitHub offers a protection here**: `gh api
  repos/OWNER/REPO/rules/branches/main`, which needs no special rights. `[]`
  or a list: it is offered. HTTP 403 whose body says "Upgrade to GitHub Pro
  or make this repository public": it is not. What decides is the body and
  not the status, since a 403 comes from a GitHub CLI locked out of an
  organization too; any other answer is a command that did not answer, as
  "When a command does not answer" says.
- **Whether a gate stands that binds the account this runs as**:
  `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-start-conditions`, its line on the
  gate and no other. `holds`: a required check stands on the main
  branch, and this account cannot step past it. `does not hold`: none binds;
  a protection this account can step over counts as none and is not
  mentioned. `is not established`: a query did not answer, and the line
  names it. With an account that may not protect the branch that is the
  second case of step 4; otherwise it is a command that did not answer.
- **Whether this account may protect the branch**: `gh api repos/OWNER/REPO
  -q .permissions.admin`.
- **Whether auto-merge is on**: `gh api repos/OWNER/REPO -q
  .allow_auto_merge`.

Nothing of it is said, and nothing of it goes into a file: a protection
written down goes stale at its next change.

## Step 4 — Questions

Only these, each only under its condition, and none with a recommendation:
none decides about the product being built, "How to ask" above. A choice
goes through the harness's choice widget, and everything that carries the
decision stands in the widget's own fields — the question field with the
question line at its end, a header, and for each answer a label and a line —
within the bound the output style of devloop sets, since what does not fit
arrives cut. Nothing stands in the run's message before the widget. Questions
1 and 3 are such choices and may share one call. Question 2 is open, so it
is put as text, last in the message that ends the turn, with what it needs
before it. Nothing here asks about check classes or their tools: that is the
check setup's own question.

1. **What the person is there for** — where step 3 found that GitHub offers
   a protection here, and that a gate that binds stands or this account may
   protect the branch; and not where `git config devloop.presence` answers
   with one of the three values below already, a setup broken off after the
   answer.
   - **In the header**: being there.
   - **In the question field**: what they want to be there for in this
     project, and that they can change the choice at any time by saying so.
   - **In the first answer, label and line**: only the idea — it is always
     settled together, since only they can decide it; planning, build and
     merge then run by themselves; and what is open on the way is decided
     without them, which they learn of at the end.
   - **In the second answer, label and line**: the idea and the design —
     they also choose the technical structure from several drafts; build and
     merge then run by themselves.
   - **In the third answer, label and line**: every decision — they are
     asked whenever something is to be decided, and they release every task
     before it is merged.

   In a project that was on GitHub already and has no gate that binds, the
   lines of the first two answers go on: that for this `main` gets
   protected, and that changes then go in through a pull request only, for
   everybody on the project, them included.

   Store the answer at once: `git config devloop.presence idea`, `design` or
   `every`. It is the person's on this machine and not the project's, holds
   in every worktree and needs no commit.

   **Where step 3 found otherwise, the question is not put and `every` is
   stored.** The person is told why in the message that ends the
   turn, before the merge handover of step 10, which then goes without its
   own sentence on why GitHub does not merge:
   - GitHub offers no protection here: that work without them is not
     possible in this project, because GitHub offers no protection of the
     main branch for this repository; the two things that change it — making
     the repository public, or keeping it private on the plan GitHub names,
     GitHub Pro where `gh api repos/OWNER/REPO -q .owner.type` answers
     `User` and GitHub Team where it answers `Organization`; and that
     everything goes on with them.
   - This account may not protect the branch, and no gate that binds stands:
     that it does not work without them in this project, because their
     GitHub account may not protect `main` here; that only somebody with
     admin rights for the repository can; and that everything therefore runs
     with them.
2. **Local environment** — always where there is code, unless you could read it
   all from `docker-compose.yml` or the README. Which processes, in what order,
   on what ports. What the run read in the code — the compose file, the
   README, the scripts — stands before the question in the message that puts
   it, as what was found and not as a recommended answer.
3. **Where glossary and decision records live** — only if something already lives
   elsewhere. Otherwise `CONTEXT.md` at the root and `docs/adr/`. Decide it
   here and create nothing yet: the two places are made in step 6, under
   `domain.md`, on the branch cut after the last question.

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
session it names against the prompt's. Neither belongs in the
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

**`check` has one form, the same in every project, and nobody edits it
afterwards.** It reads the table of `checks.md`, holds up on GitHub what is
unchecked and lets through what has nothing to check. With a class `empty`
and code in the project it is red and names the classes. With a class
`empty` and no code it is green and says that there is nothing to check yet.
Otherwise it runs the whole target of every class that is `filled` and
`Blocking: yes`, and is red where one of them is. Code is every file git
knows or sees as new, except `*.md`, `LICENSE*`, `.gitignore`,
`.gitattributes`, `.editorconfig`, what lies under `.claude/`,
`.github/workflows/checks.yml` and the task runner's own file; in doubt it
is code. In a `Makefile` these lines stand as they are, every line of the
recipe beginning with a tab; for another task runner build the same after
them, with that runner's file in the place of `Makefile`:

```make
.PHONY: check

check:
	@plan=$$(tr -d '\r' < docs/agents/checks.md | awk -F'|' 'NF >= 8 { if (!seen++) next; for (i = 2; i <= 8; i++) gsub(/^[ \t`]+|[ \t`]+$$/, "", $$i); if ($$2 ~ /^[-:]+$$/) next; if ($$8 == "empty") print "empty", $$2; else if ($$7 == "yes" && $$8 == "filled" && $$4 != "-" && $$4 != "") print "run", $$4; else print "off", $$2 }'); \
	if [ -z "$$plan" ]; then echo "check: docs/agents/checks.md holds no row of the check table"; exit 1; fi; \
	undecided=$$(printf '%s\n' "$$plan" | awk '$$1 == "empty" { printf "%s ", $$2 }'); \
	if [ -n "$$undecided" ]; then \
	  files=$$(git ls-files --cached --others --exclude-standard) || files=unreadable; \
	  if printf '%s\n' "$$files" | grep -v -E '\.md$$|^LICENSE[^/]*$$|^\.gitignore$$|^\.gitattributes$$|^\.editorconfig$$|^\.claude/|^\.github/workflows/checks\.yml$$|^Makefile$$' | grep -q .; then \
	    echo "check: this project holds code, and these check classes are not decided yet: $$undecided"; \
	    echo "check: run /devloop:setup-checks on this branch, which decides them"; \
	    exit 1; \
	  fi; \
	  echo "check: nothing to check yet, this project holds no code"; \
	  exit 0; \
	fi; \
	red=; \
	for target in $$(printf '%s\n' "$$plan" | awk '$$1 == "run" { print $$2 }'); do \
	  $(MAKE) "$$target" || red="$$red $$target"; \
	done; \
	if [ -n "$$red" ]; then echo "check: red:$$red"; exit 1; fi
```

`test-one` and `fmt-write` are made as targets that fail and say that the
class they belong to, unit and format, is not set up yet, so that the names
exist from here on and say what is missing rather than being missing; the
check setup gives each its command when it fills that class. `services-up`
comes from the answer to question 2, and where nothing has to run it says
so.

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

- That sentence is all the `Status` column takes, spelled exactly. `empty`
  means nobody has judged the class yet, and it is what every row says when
  this file is written, with code as without. `filled` and the two forms of
  `skipped` are decisions the check setup records, under its own rules.
  Never guess a status, and never write one here.
- `Blocking` is `-` on every row written here, since a class with no target
  cannot block anything.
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
cannot tell one from the other — and how an issue under no spec gets treated
turns entirely on which it is: one this workflow raised is the person's to
decide and the start asks them about it, one from outside is offered as work.
Anything without the label is from outside, and that is
then a reading rather than a guess — all but the one issue devloop files
without it on purpose: the issue of a change set aside at a fetch whose
bring-back met a change from GitHub, labelled `needs-human` alone because the
start asks about it by a question of its own. That one is not
from outside, and it is left all the same.

For GitHub, write these in verbatim, with OWNER and REPO filled in. Later steps
read them from here; do not leave the reader to guess the API.

    ## Ordering work

    Tasks are sub-issues of their spec. Dependencies are real, queryable
    relationships — never prose in the body. The three options below take
    issue numbers, several with commas between them, and `gh` has them from
    2.94.0 on; an older one does not know them.

    Create a task under its spec, naming in the same call the tasks it waits
    for; leave `--blocked-by` out where it waits for none:

        gh issue create --title "TITLE" --body-file FILE --parent SPEC --blocked-by MUST_FINISH_FIRST

    Create an issue that other issues wait for, with its labels:

        gh issue create --title "TITLE" --body-file FILE --label raised-here,needs-human --blocking WAITING

    Record on an issue that exists that it belongs under a spec, waits for
    another, or is waited for:

        gh issue edit N --parent SPEC
        gh issue edit WAITING --add-blocked-by MUST_FINISH_FIRST
        gh issue edit MUST_FINISH_FIRST --add-blocking WAITING

    Ask which task is ready — open, zero open blockers, and no open pull
    request already building it:

        gh api graphql -f query='{repository(owner:"OWNER",name:"REPO"){issue(number:SPEC){subIssues(first:20){nodes{number title state blockedBy(first:10){nodes{number state}} closedByPullRequestsReferences(first:10){nodes{number state}}}}}}}' -q '.data.repository.issue.subIssues.nodes[] | select(.state=="OPEN") | "\(.number) \(.title) | open blockers: \([.blockedBy.nodes[] | select(.state=="OPEN")] | length) | open pull requests: \([.closedByPullRequestsReferences.nodes[] | select(.state=="OPEN")] | length)"'

    Ask what is in flight — every open issue **and** every open pull request,
    in one command. Two commands would be two things to remember, and the
    second is the one that gets forgotten:

        gh api graphql -f query='{repository(owner:"OWNER",name:"REPO"){issues(states:OPEN,first:50){totalCount nodes{number title author{login} parent{number} subIssues(first:50){totalCount nodes{state}} labels(first:10){nodes{name}}}} pullRequests(states:OPEN,first:50){totalCount nodes{number title isDraft viewerDidAuthor author{login} closingIssuesReferences(first:10){nodes{number state}}}}}}' -q '"open: \(.data.repository.issues.totalCount) issues, \(.data.repository.pullRequests.totalCount) pull requests (50 of each shown)", (.data.repository.issues.nodes[] | "issue \(.number) | parent: \(.parent.number // "-") | tasks open/total: \([.subIssues.nodes[] | select(.state=="OPEN")] | length)/\(.subIssues.totalCount) | labels: \([.labels.nodes[].name] | join(",")) | by: \(.author.login // "-") | \(.title)"), (.data.repository.pullRequests.nodes[] | "pull request \(.number) | draft: \(.isDraft) | mine: \(.viewerDidAuthor) | by: \(.author.login) | closes: \(if (.closingIssuesReferences.nodes|length)==0 then "-" else ([.closingIssuesReferences.nodes[] | "\(.number) \(.state)"] | join("; ")) end) | \(.title)")'

    A spec is an open issue with children. An unfinished planning carries
    `being-planned`. An issue under no spec has neither. **An open pull request is work
    that is built and has not landed**: a build waits for the merge in the same
    answer, so one that stands open is one whose wait ran out, whose checks went
    red, or that GitHub does not merge by itself.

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

For any other tracker, work out the equivalent and write it down the same way.
If it has no queryable blocking relationship, stop the setup — see above.

### `domain.md`

First the two places question 3 of step 4 decided on, where nothing lived
elsewhere: **create both as files that git can carry, and say you did.**
`CONTEXT.md` gets a heading and a line saying it stays empty until the first
term comes up; `docs/adr/` gets a `README.md` saying what belongs in it. A bare
`mkdir` leaves an empty directory, git does not track one, and nobody who
clones the repository ever sees it. Then where the glossary and the decision
records live — the two just created, or what question 3 found living elsewhere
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

This file carries no section on what checks a merge, and who, and none on
what the person is there for. The protection is read off the platform
wherever it is needed, since one written down goes stale at its next change;
what the person is there for is theirs on this machine, stored as step 4
says. A section on the protection that an earlier setup wrote stays as it
stands, and a refresh leaves it: nothing reads it.

And the language this setup ran in with the person, as a section of its own,
one key and one value per line, ASCII only: the English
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
`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-record --language` off the main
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

## Step 7 — Pointer block in CLAUDE.md

Append to an existing `CLAUDE.md`, delete nothing. Create it if absent.

    ## Control documents

    - docs/agents/checks.md — how to check this project
    - docs/agents/issue-tracker.md — where issues live
    - docs/agents/domain.md — glossary and decision records
    - docs/agents/standards.md — coding rules
    - docs/agents/environment.md — running it locally

## Step 8 — The checks, where there is code

Where the project holds code, call `setup-checks` now, on this branch and
for every class. It decides all nine, puts its own question, commits here
and comes back without landing anything; steps 9 and 10 carry its work in
the one pull request. Where there is no code, nothing is done here: every
class stays `empty`, `check` is green over that, and the first task that
brings code decides them.

## Step 9 — Protect the main branch

This step sets up what lets GitHub merge by itself: a workflow file that
runs `check` on every pull request, auto-merge, and a protection of the main
branch that requires that check. It runs at a first setup, before step 10
lands the branch, and alone where "Changing what the person is there for"
calls it.

**What is set, read off step 3 afresh:**

- **A gate that binds stands already**: no second one is set and no workflow
  file is written. Auto-merge is switched on, point 3 below, where the
  person chose one of the first two answers of step 4, and nothing else is
  done. One gate is the exception: one that requires the check `check` while
  no `.github/workflows/checks.yml` stands on the main branch. An earlier
  run of this setup set it before its session ended, the workflow file
  stands on this branch or is written now, and the points below go on
  without setting anything a second time.
- **None binds**: the points below run — in a new project always, and in one
  that was on GitHub already only where the person chose one of the first
  two answers. With the third answer there, nothing of this step is done.
- **No protection offered, or an account that may not protect**: nothing of
  this step is done, and step 4 has said why.

**In this order:**

1. Read whether the check can start at all: `gh api
   repos/OWNER/REPO/actions/permissions -q .enabled`. Where it reads
   `false`, nothing of this step is done, and the person is told as below.
2. Write `.github/workflows/checks.yml`, with the editing tool and never
   from the shell. It runs on every pull request, in one job whose id and
   whose `name:` are both `check`, so that the check GitHub reports carries
   the name the protection requires. The job checks the repository
   out, installs, and then runs `check` and nothing else. What it installs:
   first the project's own dependencies, then every tool a blocking check
   needs that exists only outside a project, one whose absence would only
   skip tests among them, each with its vendor's installation line for
   GitHub's machine. In a project without code there is nothing to install.
   Then commit and push the branch, as step 10 begins.
3. Switch auto-merge on where it is off, `gh api -X PATCH repos/OWNER/REPO
   -F allow_auto_merge=true`, and read it back as step 3 reads it: a PATCH
   can answer `false` with exit 0, so its answer is not the state, and `-F`
   sends a typed value where `-f` sends a string. Where it reads `false`
   then, no protection is set: that is a command that did not answer, named
   with that reading, and step 10 hands the merge over.
4. Set the protection of the main branch: the check `check` required, and
   `enforce_admins` on. A protection that stands there and does not bind is
   not written over: what it requires stays required, and the check and
   `enforce_admins` are added to it. Read it back as step 3 reads it: the
   line on the gate says `holds`. Where it does not, the protection did
   not take; that is a command that did not answer, and step 10 hands the
   merge over.
5. Read which pull requests are open besides this one, `gh pr list --state
   open --json number,title`. The protection is set all the same, and the
   close names them.

**Where the check cannot hold the branch, a protection of this setup's own is
taken back**, never one that stood before it; one that requires `check` alone
while no `.github/workflows/checks.yml` stands on the main branch is this
setup's own too, left by a session that broke off. Otherwise nobody could bring
anything into `main`. What step 4 stored stays. The person is told, in the
message that ends the turn:

- **It cannot start** — point 1 read `false`, or step 10 met `not started:`
  for five minutes after the pull request was opened: in place of what step 10
  says at that line and before the merge handover, which then goes without its
  own sentence on why GitHub does not merge, that the check does not start on
  GitHub and `main` is therefore not protected; that GitHub Actions is often
  switched off for the repository, which stands there under Settings, Actions,
  General; that for now everything runs with them; and that they simply say so
  once the check can start, and the protection is set up then.
- **It stays red** — the same checks after the third repair in step 10. First
  disarm the pull request, `gh pr merge <number> --disable-auto`, which merges
  nothing: without the required check GitHub would merge it red. Say that
  the checks do not go green on GitHub, after three attempts either; which are
  red, each with its cause; that `main` is therefore not protected yet and the
  pull request stays open; and that they simply say so once the cause is gone,
  and it goes on then. On that word the protection is set again by point 4 and
  step 10 goes on with the pull request that stands.

## Step 10 — Land it

The setup must be on the main branch before any other work starts: a task
branch cut before that would not carry `docs/agents/`, and every other skill
would find nothing. The body of the pull request says what the setup wrote
and carries what `setup-checks` handed up in step 8: the red proof of every
class it filled, and what it installed.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text land-setup`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text wait-for-merge`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rerun-once`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text merge-handover`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text branch-deletion`

## Step 11 — Close, and go on

Once the merge is proven, in the message that ends the turn:

- **Where this run protected the main branch**: that the project is set up,
  and that `main` is protected and GitHub merges a change only once the
  check is green. In a private repository — `gh api repos/OWNER/REPO -q
  .visibility` not reading `public` — also that every check spends minutes
  of their quota at GitHub. Step 9 run alone says the same without that the
  project is set up.
- **Where it did not**: that the project is set up. What stood in the way of
  a protection has been said by then.
- **Where step 9 found other pull requests open**: that these were open
  already and need "Update branch" on GitHub once, so that the new check
  runs there too, each named by its title.
- **Where step 8 ran**: which checks run now, and which are switched off and
  why, each in ordinary words.
- The sentence on the seven labels, as step 6 says.

Then name **no command**, and do not ask permission to carry on. Go on at
once: with the idea where they have named it already, and otherwise with the
one real question here, what to build. Either way the next stage is
`plan-work` — never the entry point they came from, which would run this
setup again. A refresh, and step 9 run alone, go back to where they were
called from.

---

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text closing`
