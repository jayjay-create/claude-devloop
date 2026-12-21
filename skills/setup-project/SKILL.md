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

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rules-in-context`

Five short files under `docs/agents/`, the task runner with its fixed targets, a
pointer block in `CLAUDE.md`, and a protected main branch where step 8 says so:
all of it on the one branch `devloop-setup`, in one pull request that GitHub
merges by itself where the protection stands. The check classes are decided by
`setup-checks`.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text body-through-file`

## Where this run begins

Run `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-setup-state --fetch` before anything
else. It reads the main branch as last fetched and never the working tree, where
a setup that broke off before its merge looks finished.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-failed`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-at-start`

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text set-aside-back`

- **Every file is missing**: a first setup, steps 0 to 10, whatever the tree
  holds. Where a branch `devloop-setup` stands with something written on it, an
  earlier run broke off: switch to it before step 1. A question it answers is not
  put again, a file and a class decided there stay, and only what is missing is
  written.
- **Some file stands there**: "Refreshing an existing setup", unless one of the
  two sections after it is what brought the run here. The steps would ask what
  has been answered once, so only those run that a section names.

## Refreshing an existing setup

1. Read `gh --version`, as step 1 says, and the record of the language,
   `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-record --language`. Where no record
   stands and nothing shows their language, ask it now, as step 0 says. Where one
   stands, nothing is asked and nothing is written over it, whatever it says; where
   the program answers that its value is no name of a language, say that the record
   cannot be read, with the program's cause, also where nothing else changed.
2. Cut the branch, as "Cut the branch" below says.
3. Write the section `## Language` where no record stood, and `environment.md`
   where it is missing, both as step 5 says. Then run the program of step 6. It
   writes anew what is this workflow's and leaves alone what is the project's: the
   rows of the check table, the glossary, the coding rules, the notes on running
   it.
4. Read `git diff`. What the project had added to `issue-tracker.md` itself goes
   back in.
5. Where nothing changed, switch back and delete the branch. Say so where the person
   typed the refresh, and otherwise go back to the caller without a word. Where something
   did, two or three lines name it, each thing by its name, in the body of the
   pull request and in the next message that ends a turn. Land it as step 9 says.

## Changing what the person is there for

Reached in a project that is set up: by their own word that they want to be there
for something else, or that the check on GitHub can start now; from the entry
point, where no answer is stored on this machine; and from a stage that was about
to go alone and found the protection or auto-merge gone, with the answer that is
stored. Read the protection as step 3 does. Take the answer from what they said or
from what is stored. Where they want another and do not say which, or nothing is
stored, put question 1 of step 4, by its condition on step 3 alone. Store it as that
step does. Then:

- **One of the first two answers, and no gate that binds**: run step 8, on a
  branch cut as a refresh cuts it, after `setup-checks` on that branch where a
  class is still `empty` and the project holds code, and land it by step 9.
  Where the workflow file with its job `check` stands on the main branch already
  and no class is `empty`, nothing is to be written: no branch is cut, and points
  1, 3 and 4 of step 8 run alone.
- **One of the first two answers, and a gate that binds**: switch auto-merge on by
  point 3 of step 8, and nothing else.
- **The third answer**: the protection stays, and every task comes to them.

Where they changed the answer, one sentence confirms it, first in the field of the
next question or in the message that ends the turn: under the first, that
everything runs by itself after the idea from now on; under the second, that it
does so after the idea and that, where a change alters the architecture, they
first choose from several drafts; under the third, that they are asked at every
decision. Where step 3 finds no protection offered or an account that may not
protect, step 4 says what they are told, and `every` is stored.

## Where only the checks are open

Reached in a project that is set up, holds code and carries a class still `empty`,
from the entry point or from `setup-checks` typed on the main branch. Cut the
branch as a refresh does, run steps 7 and 9, and go back to the caller. The next
message that ends a turn says which checks run now, and which are off and why, in
ordinary words. Where the main branch holds no code and a branch of theirs does,
cut nothing: say that the checks are decided on the branch that carries the code,
and stop.

## When the main branch cannot be fetched or fast-forwarded

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text fetch-three-times`

## How to ask

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text how-to-ask`

## Step 0 — The language, and the first question

**The language is asked only where nothing shows it**: neither what they wrote,
their answer to the same question at the start among it, nor their own
instructions file. The question comes before anything of the setup, alone in the
message that ends the turn, as text, in English and naming no languages: that
nothing in this folder shows which language they write in, which one to use, and
that they can simply answer in it. A language the answer names holds, otherwise
the one it is written in. An answer that shows neither, "Webshop" say, has the
same question put again and nothing else said.

**The first question after that says in one sentence what is happening**, and
nothing is said before it: with an idea in hand, that the project is set up before
their idea is begun; where they typed this skill themselves, that this project is
being set up. It stands in the question field before the question line, or before
the question where that is put as text, and where the setup puts no question, in
the message that ends its turn. A refresh carries neither.

**Nothing else is said of what the setup does**: no stages, no introduction, no
word on confirmation prompts, and no question whether to go ahead. Stop only where
the folder does not look like the project they meant: say what is wrong and ask
about that. That it is no git repository yet, or has none on GitHub, is step 2's.

## Step 1 — Explore, change nothing

**First `gh`.** What is missing there only they can clear, by a command they type,
last in the message that ends the turn, by "Where the person types a command
devloop hands them". Say each time that devloop needs it for the work with GitHub.
After their word read the state again, and go on where it is right.

- **`gh` is not installed**, or `gh --version` is older than 2.94, compared number
  by number, 2.103 being newer: say so, and which version stands here. The command
  is read off GitHub's own guide for their system, `cli.github.com` and under Linux
  `github.com/cli/cli/blob/trunk/docs/install_linux.md`, by `uname -s` and
  `/etc/os-release`, and never written from memory. On a Mac with Homebrew it is
  `brew install gh`, or `brew upgrade gh`, given with what `brew info gh` says of
  the version and the folder. A block with `sudo` is given whole, with its source
  and that it asks for their password. Where the page cannot be read, does not name
  their system or needs a program this machine lacks, say that they install it as
  `cli.github.com` describes for their system. Last, that the run then says how
  they sign in, or goes on.
- **`gh auth status` says that nobody is signed in**: say that devloop needs their
  GitHub account and that whoever has none creates it first on github.com. Then
  the steps: a terminal window of their own; `gh auth login --web --git-protocol
  https` typed there; the instructions in the terminal and in the browser
  followed; and that they say here once it is done, and the project is set up then.

**Then the project**: the remote, the branch and whether there is a commit; the
documents `CLAUDE.md`, `AGENTS.md`, `CONTEXT.md`, `docs/adr/` and `README.md`; the
task runner, a `Makefile`, a `justfile`, a `Taskfile.yml` or the `scripts` of a
`package.json`; the languages and their manifests; the checks that exist, their
configuration, test directories and `.github/workflows/`; how it runs locally; and
whether it holds code. **Code is every file git tracks or sees as new**, except
`*.md`, `LICENSE*`, `.gitignore`, `.gitattributes`, `.editorconfig`, what lies
under `.claude/`, `.github/workflows/checks.yml` and the file of the task runner;
in doubt it is code. Nothing of what this step finds is said.

## Step 2 — The repository on GitHub, before any other question

- **It stands there with its main branch**: go on, saying nothing. With several
  remotes that could be the one, ask which.
- **There is none**, no remote or a folder that is no git repository: ask alone, by
  a choice as step 4 describes it. In the question line: that the project needs a
  repository on GitHub, where devloop keeps the tasks and the pull requests, and
  whether to create it under the name of the folder; another name is typed in place
  of an answer. The answers: create it private; create it public; no, with where
  that leads: the setup stops here, since nothing works without a tracker, and
  nothing is lost. On a yes `git init -b main` where it is no repository; where it
  has no commit `git commit --allow-empty -m "Start the repository"`, the one commit
  this setup makes on the main branch; then `gh repo create NAME --private
  --source=. --push`, or with `--public`.
- **Only the main branch is missing there**: the empty commit where there is none,
  then `git push -u origin main`.

Where the remote is a tracker without relations of blocking between issues, stop
and say exactly that: a build picks its next task by them. GitHub has them.

## Step 3 — Read the protection

Read it here, and again wherever a step turns on it. Nothing of it is said, and
nothing goes into a file, where it would go stale:

- **Does GitHub offer a protection here?** `gh api
  repos/OWNER/REPO/rules/branches/main`: a list, `[]` among them, says yes. HTTP
  403 with "Upgrade to GitHub Pro or make this repository public" in its body says
  no. The body decides and not the status; anything else is a command that did not
  answer.
- **Does a gate bind this account?** `${CLAUDE_PLUGIN_ROOT}/libexec/devloop-start-conditions`,
  its line on the gate alone. `holds`: a required check stands on the main branch
  and this account cannot step past it. `does not hold`: none binds, and one this
  account can step over is not mentioned. `is not established`: with an account
  that may not protect the branch, the second case of step 4, and otherwise a
  command that did not answer.
- **May this account protect the branch?** `gh api repos/OWNER/REPO -q
  .permissions.admin`.
- **Is auto-merge on?** `gh api repos/OWNER/REPO -q .allow_auto_merge`.

## Step 4 — Questions

Only these, each under its condition, and none with a recommendation. Questions 1
and 3 are choices through the harness's choice widget, every point in a field of
its own, and may share one call. Question 2 is put as text, last in the message
that ends the turn, with what it needs before it. Of check classes and tools
nothing is asked here.

1. **What the person is there for**, where step 3 found that GitHub offers a
   protection and that a gate binds or this account may protect the branch, and
   where `git config devloop.presence` holds none of the three values yet.
   - **In the header**: being there.
   - **In the question field**: what they want to be there for in this project, and
     that they can change the choice at any time by saying so.
   - **In the first answer, label and line**: only the idea. That it is always
     settled together, because they alone can decide it; that planning, build and
     merge then run by themselves; that what is open on the way is decided without
     them, which they learn at the end.
   - **In the second answer, label and line**: the idea and the architecture. Where
     a change alters the architecture they also choose from several drafts; build
     and merge then run by themselves.
   - **In the third answer, label and line**: every decision. They are asked
     whenever something is to be decided, and release every task before it is
     merged.

   In a project that was on GitHub already and has no gate that binds, the lines of
   the first two go on: that `main` gets protected for this, and that changes then
   go in through a pull request only, for everybody, them included.

   Store the answer at once, `git config devloop.presence idea`, `design` or
   `every`. It is theirs on this machine and needs no commit.

   **Where step 3 found otherwise, nothing is asked and `every` is stored.** Why
   stands in the message that ends the turn, before the merge handover, which then
   goes without its own sentence on why GitHub does not merge:
   - GitHub offers no protection: that work without them is not possible in this
     project because GitHub does not protect the main branch of this repository;
     what changes that, making the repository public or the plan GitHub names,
     GitHub Pro where `gh api repos/OWNER/REPO -q .owner.type` answers `User` and
     GitHub Team where it answers `Organization`; and that everything goes on with
     them.
   - This account may not protect the branch: that it does not work without them
     here because their GitHub account may not protect `main`; that only somebody
     with admin rights for the repository can; and that everything runs with them.
2. **How the project runs locally**, where there is code and `docker-compose.yml`
   or the README does not say it all: which processes, in what order, on what
   ports. What the run read in the code stands before the question, as what was
   found and not as the answer it recommends.
3. **Where the glossary and the decision records live**, only where something lives
   elsewhere already. Otherwise it is `CONTEXT.md` at the root and `docs/adr/`.

## Cut the branch, after the last question and before the first write

Not earlier: a branch cut before the questions stays behind where they break off.
Not later: the guard on the main branch blocks the first write. Its name is always
`devloop-setup`, by which the next run finds it.

**What `git status --short` shows on the main branch before the cut is the
person's.** It stays in the tree as it is and goes into no commit of this branch;
where this run writes into such a file, it stages its own lines alone, `git apply
--cached`. Only in a folder this run made a repository of are the files that lay in
it the project: they are the first commit of the branch, but for what holds
credentials, `.env` say, or was generated by a tool, `node_modules/` say, which
goes into `.gitignore`.

Read `git branch --list devloop-setup`:

- **There is none**: fetch, three attempts, bring the main branch to the state
  GitHub holds, `git switch main && git merge --ff-only origin/main`, where `git
  rev-parse -q --verify origin/main` shows that one stands there, and cut it, `git
  switch -c devloop-setup`. Where the fetch, the switch or the fast-forward fails,
  the section on that above says what follows, opening with that the local main
  branch cannot be brought to the state GitHub holds and that nothing is begun here
  for that.
- **There is one with nothing on it that has not landed**: `git status --short`
  prints nothing, and either `git merge-base --is-ancestor devloop-setup main`
  holds, or its pull request was merged at the very commit it stands on, which a
  squash merge hides from git:

      [ "$(gh pr view devloop-setup --json state,headRefOid -q '.state + " " + .headRefOid')" = "MERGED $(git rev-parse devloop-setup)" ]

  Switch to the main branch, delete it with `git branch -D devloop-setup`, and cut
  it as above. The next message that ends a turn with text says that a branch of
  this name was left by an earlier setup, that nothing stood on it that had not
  landed, and that it was cut again.
- **Something is written on it**: switch to it, and go on with what it carries.

## Step 5 — What only this project knows

**`docs/agents/environment.md`**, written with the editing tool: the processes,
their order and ports, and which terminal window stays occupied; what to pull after
a new dependency, a schema change, a new setting, a change to server code or to the
page alone; which runs cost money and which way is free. Nothing on the protection
and nothing on what the person is there for. And the language this setup ran in, a
section of its own, the English name in ASCII letters, spaces and hyphens, at most
40 characters:

    ## Language

    language: German
    language-recorded: YYYY-MM-DD

Later sessions take their language from there where nothing else shows it. The
record is of whoever set the project up: once it stands, no run changes it.

**The glossary and the decision records**, where nothing lived elsewhere: create
`CONTEXT.md`, a heading and a line that it stays empty until the first term comes
up, and `docs/adr/README.md`, what belongs in it, since git carries no empty
directory. Say that you did.

## Step 6 — What every project gets alike

Run the program, with the command before a target where the runner is not `make`:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-setup-files OWNER/REPO ["<runner>"]

It writes the other four files under `docs/agents/`, the check table with all nine
classes `empty` and the commands for the tracker among them, the pointer block in
`CLAUDE.md`, the lines `.gitignore` lacks and the targets `check`, `test-one`,
`fmt-write` and `services-up`, puts the marker of this version into all five files,
by which a later start knows whether a refresh is due, and creates the seven labels
the tracker lacks. It leaves alone what is the project's, and names what it wrote.
None of it is written by hand. Then:

- **`taken: check`**: a target `check` stands there that does not read the check
  table. One that calls the targets of the classes comes from an older setup and is
  deleted. One of the project's own gets another name, every call of it in the
  repository with it. Then run the program again.
- **`no answer:`**: GitHub did not answer for the labels. Call it once more.
- **`docs/agents/domain.md`** names the places question 3 found where they are
  elsewhere. **`docs/agents/standards.md`** gets a coding rule that already holds in
  this project and that no tool enforces, where one is written down somewhere.
- **`services-up`** starts what question 2 found has to run.
- **Another runner than `make`**: build the four targets after
  `${CLAUDE_PLUGIN_ROOT}/skills/setup-project/files/check.mk` in its own form, with
  its file in the place of `Makefile` in the list of what is no code.

Targets of the project's own stay untouched. A check class gets no target here:
the check setup makes one with each class it fills.

That the seven labels were created, with which the state of the work is marked,
`needs-human` for when they have to decide named as the example, is one sentence in
the message with which the setup's turn ends, before the merge handover.

## Step 7 — The checks, where there is code

Where the project holds code, call `setup-checks` now, on this branch and for every
class. It puts its own question, commits here and lands nothing. Without code every
class stays `empty`, `check` is green over that, and the first task that brings
code decides them.

## Step 8 — Protect the main branch

GitHub merges by itself once a workflow file runs `check` on every pull request,
auto-merge is on, and the main branch requires that check. Read step 3 afresh:

- **A gate that binds stands**: nothing is set and no workflow file is written, but
  for auto-merge, point 3, where they chose one of the first two answers. One gate
  is the exception: it requires `check` while no `.github/workflows/checks.yml`
  stands on the main branch. An earlier run of this setup set it and broke off, so
  the points go on without setting anything twice.
- **None binds**: the points below, in a new project always, and in one that was on
  GitHub already only where they chose one of the first two answers.
- **No protection offered, or an account that may not protect**: nothing here.

1. `gh api repos/OWNER/REPO/actions/permissions -q .enabled`. Where it reads
   `false`, the check cannot start: nothing of this step is done, and they are told
   as below.
2. Write `.github/workflows/checks.yml` with the editing tool. It runs on every pull
   request, in one job whose id and whose `name:` are both `check`, the name the
   protection requires. The job checks the repository out, installs the project's own
   dependencies and every tool a blocking check needs that lives outside a project,
   one whose absence would only skip tests among them, each by its vendor's line for
   GitHub's machine, and runs `check` and nothing else. Commit and push the branch.
3. Switch auto-merge on where it is off, `gh api -X PATCH repos/OWNER/REPO -F
   allow_auto_merge=true`, and read it back as step 3 does, since the call can answer
   `false` with exit 0. Where it still reads `false`, no protection is set, and step
   9 hands the merge over with that.
4. Protect the main branch: the check `check` required, `enforce_admins` on. What a
   protection that does not bind requires already stays required beside it. Read it
   back as step 3 does. Where the gate does not read `holds`, the protection did not
   take, and step 9 hands the merge over with that.
5. `gh pr list --state open --json number,title`: step 10 names those open besides
   this one.

**Where the check cannot hold the branch, a protection this setup set is taken back**
and never one that stood before it, since nobody could bring anything into `main`
otherwise. One that requires `check` alone while no `.github/workflows/checks.yml`
stands on the main branch is this setup's too. A pull request that is armed is
disarmed first, `gh pr merge <number> --disable-auto`, or GitHub would merge it as it
stands. The answer of step 4 stays stored. The message that ends the turn says:

- **The check cannot start**, by point 1 or by step 9: that it does not start on
  GitHub and `main` is therefore not protected; that GitHub Actions is often switched
  off for the repository, under Settings, Actions, General; that for now everything
  runs with them; and that they simply say so once it can start, and the protection
  is set up then. The merge handover follows, without its own sentence on why GitHub
  does not merge.
- **It stays red** after the third repair of step 9: that the checks do not go green
  on GitHub, after three attempts either; which are red, each with its cause; where a
  protection was taken back, that `main` is not protected yet; that the pull request
  stays open; and that they simply say so once the cause is gone. On that word point 4
  runs again, and step 9 goes on with the pull request that stands.

## Step 9 — Land it

Everything else starts from a main branch with `docs/agents/` on it. The body of the
pull request says what the setup wrote, and what `setup-checks` handed up: the red
proof of every class it filled, and what it installed. Commit what this run wrote,
each path added by name, less what is the person's, and push the branch.

**Never merge yourself**, and not by `gh pr merge --auto` either, which merges on the
spot where nothing holds the pull request. Open it and arm it in one call, and where
it stands open already call the last of the three alone, with its number:

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-body <file> && gh pr create --title "<title>" --body-file <file> && ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-arm "$(gh pr view --json number -q .number)"

The last line of `devloop-arm` says how it ended:

- `armed:` — wait, as below. Where `gh pr checks` still reports no check five minutes
  after the pull request was opened, read `gh run list --branch devloop-setup`: a run
  that failed before its job began names a fault in the workflow file, which is
  repaired like a red check. With no run there the check cannot start, by the end of
  step 8.
- `not started:` — call it again, until those five minutes are over; then the check
  cannot start, by the end of step 8. Where the line says that the required checks are
  not known and step 4 has said that this account may not protect the branch, hand the
  merge over, without a sentence on why GitHub does not merge.
- `behind:` — fetch, three attempts, rebase the branch onto the main branch, force-push
  it and call the program again.
- `past its gate:` — where `gh api repos/OWNER/REPO -q .allow_auto_merge` reads
  `false`, hand the merge over with that. Otherwise restart the check, as the text
  below says; where it ends so again, or has no `rerun:` line, hand the merge over:
  the checks are through already.
- `no required check:` — hand the merge over: no gate stands.
- `refused:` — hand the merge over: auto-merge is off where `allow_auto_merge` reads
  `false`, and otherwise what GitHub answered.
- `no answer:` — hand the merge over with the command and the message of the line
  before it. A line `cannot be placed:` is said as it read.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text rerun-once`

**The wait stands inside this answer**, since nothing wakes a run whose answer has
ended:

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text wait-for-merge`

Where it runs out, nothing has failed: say which check was still outstanding. The pull
request stays armed and lands by itself, and nothing is built on it before it has.

**A required check that comes back red is repaired on the branch**: read `gh run view
<id> --log-failed`, repair the cause, commit, push, and wait again. A tool missing on
GitHub's machine is a line missing in the workflow file. The same checks red after the
third repair: the end of step 8.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text merge-handover`

**Once the merge is proven**: fetch, three attempts, switch to the main branch,
fast-forward it, and delete the branch, locally and by the rule below on GitHub. Where
that fails, the section on it above says what follows, opening with that the merge has
landed on GitHub and nothing is lost. Nothing is built on it then.

!`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text branch-deletion`

## Step 10 — Close, and go on

In the message that ends the turn, once the merge is proven:

- That the project is set up, but not where step 8 ran alone; and where this run
  protected the main branch, that `main` is protected and GitHub merges a change only
  once the check is green. In a private repository, `gh api repos/OWNER/REPO -q
  .visibility` not reading `public`, also that every check spends minutes of their
  quota at GitHub.
- Where other pull requests were open: that these need "Update branch" on GitHub once,
  so that the new check runs there too, each by its title.
- Where step 7 ran: which checks run now, and which are off and why, in ordinary words.
- The sentence on the labels, by step 6.

Name no command, and ask no permission to go on. A refresh, and a section above that
ran alone, go back to where they were called from. A first setup goes on at once: with
the idea where they have named it, otherwise with the question what to build, and
either way in `plan-work`, never at the entry point.
