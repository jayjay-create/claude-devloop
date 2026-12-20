# devloop

A set of skills for Claude Code that takes a piece of work from an idea to an
application or tool that runs on this machine: started by the run, its answer
read, its look recorded, and handed to you with one action. Today it gets as
far as merged, reviewed code.

It covers the main path. The side paths — triaging incoming
reports and finding refactor candidates — are not built yet. Read "What is
missing" before you rely on it.

## What it is for

Not to replace your judgement. To remove the need to remember the process.

Three properties hold everywhere:

1. **No question about which step comes next, only about the thing and about
   how you want to be worked with.** "Which of these three designs?" is a fair
   question. "What do you want to do next?" is a failure. A question about how
   devloop runs here, such as what you want to be there for, is put only
   where your answer changes your machine, your repository's settings, your
   project's dependencies or how you are worked with, and it carries no
   recommendation. No skill ever asks you for the name of a skill.
2. **The session start tells you where you are.** State lives in files and issues,
   not in your head. Come back after three days and it opens with what is done,
   what is next, and an offer to continue.
3. **Every decision point announces itself.** Nothing waits for you to think of
   the right command.

## Install

    /plugin marketplace add jayjay-create/claude-devloop
    /plugin install devloop@jayjay-create

You need a GitHub account, the GitHub CLI `gh` from version 2.94 on signed in to
it, and git 2.31 or later with your name and email address set. If any of it is missing when
you start, devloop says so and gives you the steps. To set it up beforehand,
in your terminal:

1. Install `gh` as [cli.github.com](https://cli.github.com) describes for your system.
2. Sign it in: `gh auth login --web --git-protocol https`, then follow the instructions in the terminal and in the browser.
3. Set your name: `git config --global user.name "Your Name"`
4. Set your email address: `git config --global user.email "$(gh api user --jq '"\(.id)+\(.login)@users.noreply.github.com"')"` — this is the address GitHub gives you so that your own stays private. To use your own instead, put it in place of everything inside the outer quotes. Older GitHub accounts can have this address without the number at the front; [GitHub's email addresses reference](https://docs.github.com/en/account-and-profile/reference/email-addresses-reference) says which accounts, and how to get the one with the number.

Every commit devloop makes carries that name and address, and the push puts
them on GitHub, where they stay. Where none is set, git takes them from your
machine — on a Mac your user name and the computer's name — or refuses to
commit. The workflow keeps its state in issues and
their blocking relationships, so a tracker is not optional — the setup stops
without one and says so. A repository is not needed up front; it offers to
create one.

To get a newer version, run in your terminal, not inside a Claude Code session:

    claude plugin marketplace update jayjay-create
    claude plugin update devloop@jayjay-create

The new version applies from the next session you start. If it does not take,
run `/plugin uninstall devloop@jayjay-create`,
`/plugin marketplace update jayjay-create` and
`/plugin install devloop@jayjay-create`. You can also have this done by itself:
under `/plugin`, Marketplaces, turn on auto-update for `jayjay-create`; for a
marketplace like this one it is off by default.

## What it installs

Where the work needs a program your machine does not have, it stands beside your
idea as it was understood, and your yes to that is your yes to installing it.
The same holds for the checks and their tools. devloop then installs it without asking again, also in
a run without you, and its last message says what was installed.

A tool that turns out to be missing only during the build is installed as
well. A programming language is installed only where the plan or the proposal
of the checks named it, or where you said so, and one you already have is
never updated or replaced by devloop itself. A package manager such as
Homebrew can update other packages while it installs. What needs your password
stays with you.

To have Claude Code ask you before every install, open `/permissions` in
Claude Code and add an Ask rule for each command, such as
`Bash(brew install *)` or `Bash(npm install -g *)`. In a run without you, that
question is answered no: a task that needs the program waits for you as an
issue, and a check that needs it stays off until the program is there. The
last message names both.

## What you type

    /devloop:start-work

That is the only command you ever type.

It sets the project up if that has not happened yet, asks what you want built,
and takes it from there all the way to merged code. Starting what was built and
handing it over running is the next stretch of the road: planned, not built.

You answer questions about the work, and you never have to know which step comes
next.

## What you are there for

The setup asks you once per project what you want to be there for, before your
first idea is sharpened:

- **Only the idea.** It is always settled together, since only you can decide
  it. Planning, build and merge then run by themselves; what is open on the way
  is decided without you, and you learn of it at the end.
- **The idea and the architecture.** Where a change alters the architecture,
  you also choose from several drafts; build and merge then run by themselves.
- **Every decision.** You are asked whenever something is to be decided, and you
  release every task before it is merged.

You change your choice at any time by saying so, also while a run is going.

The first two need the main branch protected: a change gets in through a pull
request only, and GitHub merges it once the check is green. The setup does that
itself, with your choice. Where GitHub offers no protection, for a private
repository on its free plan, or your account may not set it, everything runs
with you. And they need Claude Code in auto mode, so that its classifier answers
in your place what would otherwise be asked. Whether all of that holds is read
before the last question that is yours, so nothing stands in the way once you
have gone. Leave the window open and the machine awake until the run ends.

What carries a run without you is that each step has something to be checked
against: the design against the user stories and exclusions you settled, a draft
by an agent of its own, as a question of fact; the seams against boundaries that exist
in the code; the cut against the spec it follows from; the build against the
check suite and the review.

A run without you goes on until no task is ready any more. What it cannot do
alone it leaves as an issue, and it takes the next task: a prompt of Claude Code
is answered no by a hook, and where the task lacks something without that
command, the issue says so. What is yours on the main branch does not stop it
either: a file you changed and did not commit, which bringing the main branch to
GitHub's state would overwrite, is set aside in git's stash and brought back
when the run ends — where GitHub changed the same line meanwhile it stays set
aside, an issue shows both lines, and the next start asks you about it; commits
of yours on the main branch that GitHub lacks go onto a branch `my-commits`, and
the last message offers a pull request for them. With you there the run asks
before either.

Its last message says what was merged, what is open and what is yours to decide.
Without you does not mean unread: read the diffs afterwards, in one go.

## The steps

**Sharpen the idea.** Rounds of numbered questions, each with a recommended
answer, and an estimate of how many rounds are left. Facts are looked up, never
asked of you. Terms go into the glossary as they come up. It ends with the hard
core written down — the user stories any design has to carry, and what is out
of scope — together with the checks and the programs the work needs, and your
yes to it.

**Read the code.** Read-only, before anything is proposed.

**The design.** Where the work brings a new part, a new form of data or an
interface other programs use, three or four designs written in parallel, each
under a different constraint — smallest interface, most flexible, optimised for the
common caller, cleanest separation. Each is then checked by an agent of its own
against the stories and exclusions you settled — which story it does not carry,
which exclusion it builds anyway — as facts, not as a ranking. You get one
recommendation with those verdicts beside it, not a menu, and you choose; without
you, a draft is taken that passed every item. Any other change is built onto
what the project already has, and nobody is asked. This also fixes the
seams: where the work will be checked, each placed at a boundary that exists in
the code.

**Write the spec.** No new questions. It records what was decided and publishes
it to the issue tracker.

Planning writes as it goes. The issue is created before the first question and
each step is posted to it as it finishes, so an interrupted session picks up at
the step it was in rather than starting over.

**Cut it into tasks.** Each cuts vertically through every layer so it can be
demonstrated on its own, fits one fresh session, and records which tasks must
land first as real, queryable blocking relationships. The cut follows from the
spec, not from anything only you know, so it is created without asking you,
and you see it as what was created, at the next point where the run waits
for you, or in the tracker where the run goes alone.

**Build each task.** One at a time, in its own subagent with a fresh context.
Test first. Fast checks after every file change, the full suite before anything
is reported done.

**Review.** Several reviewers in parallel, each with one lens — this project's
standards, faithfulness to the spec, security, migrations, test quality, failure
behaviour. Findings are kept apart and never ranked against each other. What does
harm is repaired before the merge, however large, and code the change does not
need is removed; what was repaired is read again by one reviewer. Where every repair would go against a decision of yours you are
asked; a run without you builds what you decided and leaves you an issue. A
finding about the check table goes to the check setup for that class.

**Merge and verify.** Pull request, set to merge when the gates pass, then prove
at the platform that it did — not a report of success, and not a git log read
before the merge has happened. The run waits for the checks in the same answer,
at most thirty minutes or longer where the suite itself takes longer. A check
that comes back red is reworked, reviewed again and waited on again; three rounds
against the same failing checks end the run with a report. A wait that simply
runs out ends nothing: the pull request stays armed and lands by itself. What comes after the merge today is a note on what to
pull locally; starting the thing, proving it answers and handing it over running
is planned, not built.

## The check suite

Nine classes: format, lint, types, unit tests, integration tests, end-to-end
tests, committed secrets, known vulnerabilities in dependencies, and static
analysis of your own code.

Filling all nine is not the goal. A class that does not apply to your project is
recorded as skipped, with the reason. Two rules hold throughout: a check target
renders a verdict and changes nothing, and it must be proven able to fail before
it counts as configured. The same proof is asked of each task: every condition a
task names is broken on purpose once, to see the check that guards it go red, and
what came back is written into the pull request. A check that cannot fail looks
exactly like a check that passes.

Hooks run without being asked:

- After every change made with the editing tool, the checks for that file; at
  the end of every turn, every blocking check. After three attempts at the same
  failure the run stops trying and hands it to you in a form you can act on in
  one step: a command to type, a script that gathers the environment, a smaller
  case that reproduces the failure, or a question only you can answer. In an
  unattended run the same report becomes an issue against that task, and the
  run goes on with the next one.
- While the main branch is checked out, the editing tool's writes to the
  project and `git commit` are blocked, so that work starts on a branch.
- A command that gives a commit an identity of its own, such as
  `git commit --author` or `git config user.email` with an address, is blocked.
  Every commit carries the identity your git configuration gives, and no
  address from the session becomes public with the push.

The hooks on commands look for these forms in the text of a call and are no
lock: a git alias or a command inside `bash -c` passes. What keeps unchecked
code off your main branch is the required check on GitHub. devloop tells the
agent never to merge itself and lets GitHub merge once that check is green, but
no hook stops a `gh pr merge`.

## What it writes into your project

Short files under `docs/agents/`: where issues live, how to check this
project, its coding rules, how to run it locally, and where its glossary and
decision records are. Plus canonical targets in your task runner, so a skill can
say "lint" and be right in any project. And, where a run without you met a
change or commits of yours in the way of the main branch, a stash entry
named `devloop … set aside <file>` or a branch `my-commits`, both in your
repository and both yours to keep or drop.

It does not touch your global Claude Code settings. Nor does it decide how you
like to be spoken to, with one exception it makes itself: devloop brings its
own output style and forces it, so while devloop is enabled the output style
you chose does not apply, in every session, and devloop's stands in its place.
That style says that what devloop owes you is written in whole sentences, and
where it stands: what you need for a decision in the question, everything else
in the last message before devloop waits for you, and nothing of it in a
collapsed note between the steps; and it keeps Claude Code's coding
instructions. Where another plugin forces a style of its own and Claude Code
loads it first, devloop's does not apply. Disable devloop and your style
applies again from the next session on.

## What is missing

- The road from merged code to an application that runs on this machine, an
  interface included.
- Triaging incoming reports and finding refactor candidates — not built.
- End-to-end testing has one worked-out approach and no second: the compiled
  program run as a subprocess, asserting on output and exit code. Anything
  that stays up — a service, an interface — still has none.
- GitHub Issues is the only tracker it works with. Monorepos and stacks other
  than Python, TypeScript, Kotlin, Go and Rust are untested.

## Credit

The interview, spec, task-cutting, test-loop and review-axis skills are adapted
from [Matt Pocock's skills](https://github.com/mattpocock/skills) (MIT). The
parallel-design step combines his design-it-twice reference with the mandatory
architecture phase from Anthropic's `feature-dev` plugin. The unattended loop is
modelled on Anthropic's `ralph-wiggum`.

MIT licensed.
