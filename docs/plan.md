# The plan

This is the plan and not a measurement record: the defects stand in
`docs/defects.md`, each as one block under its milestone, the facts of the
stock-take and the runs of devloop stand in `docs/stock-take.tsv`, what holds
as a rule stands in `docs/skill-conventions.md`, with what was measured of a
program outside devloop under "Environment constraints, measured", and the
reasons and cases of the rules in the texts devloop loads, with the wordings
approved for what a user sees, stand in `docs/rationale.md`. This file says
where the set is going, in which order, and what "done" means at each step. A
milestone that is reached is its heading and the line "Done on", which opens
at the margin with "Done on <day>, pull request #<number>" and says where what
it built is described; the branch that sets that line takes the rest of the
section out, since otherwise the history grows back with every milestone
reached. A reference below names a file and a section, never a line, since
line numbers drift and section names do not. A line of an archive of the
roadmap, `docs/roadmap-archive-<n>.md`, is the one exception: an archive never
changes, so its line numbers do not drift.

## The aim

From an idea to an application or tool that runs on this machine: started by
the run, its answer read mechanically, and, where it has an interface, driven
through that interface; its look decided by the person once, on variants the
run drew, recorded in the repository and checked mechanically from then on; the
command that starts it written down; and handed to the person with one action.
Merged, reviewed code is the step before that.

## Where the set ends

The set ends at what a run can do in one session on one machine and can read
back mechanically. Beyond that line is the person's.

- **Started in this session, on this machine.** Nothing the set starts survives
  the session: "Nothing resumes on its own", and the machine has to be awake
  (`docs/skill-conventions.md`, "Environment constraints, measured"). Keeping
  something running past the session is the person's.
- **Proof read by the run.** An exit code and output for a tool that runs to
  completion; an answer on a port for a service; state and text read out of the
  page for an interface. Not a screenshot: a screenshot needs someone to look
  at it.
- **The look decided by the person, once, on drawn variants.** The set can draw
  them, record the choice and check every later change against the record;
  what a later task draws that the record does not cover it decides by the
  record where nobody is there, as milestone 7 says. It cannot decide whether
  something looks right: "No check can answer 'does this look right'"
  (`docs/roadmap.md`, the `settle-the-look` entry under "Where these would
  attach").
- **What lands on the machine.** A tool the project declares in its own
  manifest is the project's: it lands inside the repository, and whether a
  run may enter a check tool there itself is a second permission, asked by the
  check setup and recorded beside the first. Anything that lands outside the
  repository lands there under the person's explicit permission only, asked at
  setup and recorded — at a refresh of the setup as well, where no record
  stands on the main branch — and asked a second time only where the
  unattended mode is set up and the record does not say yes; what the project
  declares stands at setup in the fields of the question it bears on and does
  not stand in for the question. A compiler or interpreter is the person's
  under every answer: "Runtimes are not a kind the permission may cover" in
  `docs/skill-conventions.md`.
- **Beyond this machine.** Deployment, configuration, secrets, a first release,
  documentation for the people who will use the thing: nothing here builds
  them.

Handing over means the last message names the one action that starts it, the
address where it answers, and how to stop it, in the form `build-prototype`
already uses under "Hand it over so it gets looked at".

## Five sentences

1. Done means: the situation that triggers it has been walked once — for code
   by a test case that runs on every push, for a text the model loads and for
   what the code does that only a real session shows by a run in
   `docs/stock-take.tsv`, which carries the date of the run — or its milestone
   says why it cannot be produced.
2. First what goes wrong with nobody reading; an abort is loud only with
   somebody watching.
3. Every branch that can be produced on a bench is walked once on purpose, the
   unwanted side included; the rest stand with the reason.
4. A building milestone ends when every branch of its code is held by a test
   case that runs on every push, and every branch of its texts and what its
   code does that only a real session shows has its run in
   `docs/stock-take.tsv`. A measuring milestone ends when what it measured
   stands where it acts: what a program outside devloop, Claude Code or a
   platform did as a point under "Environment constraints, measured" in
   `docs/skill-conventions.md`, what a run of devloop did in
   `docs/stock-take.tsv`, and the decision taken on it in this plan or in the
   rule it changes. A text milestone ends with the rewritten rule and, in its
   pull request, the list of every place that stood on it.
5. A rule that does not hold in a run is not repaired by its text as it stands:
   a hook or a program takes the duty over where one can, the rule is
   rewritten, not appended to, only where its old text shows the cause, and
   every place deciding the same thing is named in the same change.

The fifth is `docs/skill-conventions.md` twice over: "A rule holds only on the
path it is written on", and the third rule under "A field is not an answer to a
question it was not asked". The first is the form the same file gives under
"A finding that would have passed unsupervised gets written down": where it can
happen again and cannot be prevented, that is the answer and it gets written
down as one.

## The milestones, in this order

Each carries its kind, what it covers, what ends it and why it stands where it
stands. What is left to build under a milestone stands in its section of
`docs/defects.md`, and its orders under "Still to build" once they are cut.

### 1. Stock-take of what is built (measurement)

Done on 23 September 2026, pull request #131. What it built, the header of
`scripts/devloop-stock-take` describes in its sections A to F, and the list of
the defects `docs/skill-conventions.md` under "A defect is a block in
`docs/defects.md`, the list of the open work".

### 2. Conventions read against their cases (text)

Done on 19 September 2026, pull request #128. What it rewrote stands in
`docs/skill-conventions.md`: its opening paragraph, "Works with nothing else
installed", "The install guard matches the outcome as well as the verb, and is
still a tripwire" and "Who may invoke a skill". The claims it marked as without
evidence stand there under "Writing long files" and in `docs/roadmap.md` under
"Named, not built as skills".

### 3. Informed permission to install (build)

Done on 31 October 2026, pull request #216. What it built stands in
`docs/skill-conventions.md` under "Works with nothing else installed" and in
its points on installing under "Environment constraints, measured", in the
heads of `hooks/pre-tool-use-install-guard.sh` and
`hooks/post-tool-use-install-fact.sh`, and in `docs/rationale.md` under
`bin/devloop-auto-mode-rule`.

### 12. Every operating system, every surface (build)

Covers: milestone 3 closes on the person's Mac in the terminal, and this
milestone brings the hooks, the programs and the guards into a form that runs
on each system and each surface of Claude Code that counts; whether it takes
devloop into cloud sessions, the person decides after the measurement in (5). A
guard for the PowerShell tool is part of it: every command guard stands on the
tool `Bash` alone in `hooks/hooks.json`, and a hook that matches `Bash` alone
never fires for the PowerShell tool, which is on by default on Windows with Git
Bash.
And it brings the commands that keep a machine awake under Linux and under
Windows, which `setup-checks` step 8 names for macOS alone, `caffeinate`.

The systems that count are macOS, Linux, Alpine and Windows with Git Bash.
Windows without Git Bash does not count: every skill carries `shell: bash` in
its frontmatter, so that without bash it does not load, with the vendor's
message that names bash as what is missing, since otherwise every guard would
exist twice, for bash and for PowerShell, and where one came to differ from the
other the protection would be missing on one system without anybody noticing.
`README.md` is to say that under Windows devloop needs Git for Windows, which
(6) writes.

The surfaces that count are the CLI — in the terminal, in JetBrains, in the
extension for VS Code with "Use Terminal" and with `claude` in its built-in
terminal —, the graphical panel of the extension for VS Code and the local
sessions of the desktop app, since whoever shuts devloop out of the panel shuts
out whoever uses VS Code as it opens.

devloop does not reach cloud sessions yet, the cloud threads of a project
included. A cloud session in an environment Anthropic runs loads a plugin only
where it is added to the person's claude.ai account, the vendor's page on
installing plugins under "Install a plugin", the tab "Cloud session", and
claude.ai installs no plugin that has a directory `bin/` at its top, the
vendor's page on plugin components under "Executables". And a cloud session
reads no `~/.claude/settings.json`, where the rule for the run without the
person stands, the vendor's hooks reference under "Hook locations", while the
classifier of auto mode reads no `autoMode` from a project's settings,
`docs/skill-conventions.md`, "Environment constraints, measured", the point
"The classifier of auto mode reads `autoMode` from the person's own settings".
Two orders under (5) below take devloop towards cloud sessions, since a plugin
that runs only on the person's own computer falls behind the plugins that run
there as well; after the second the person decides whether this milestone
covers cloud sessions. `README.md` is to say where devloop runs, which (6)
writes.

A command typed with `!` under macOS or Linux that Claude Code runs in
PowerShell, which takes `CLAUDE_CODE_USE_POWERSHELL_TOOL=1` and `defaultShell`
set to "powershell", the vendor's settings reference on `defaultShell`, does
not count, since counting it would do away with form A everywhere.

This milestone takes the open blocks of milestone 3's subject — the install
permission, its record, its question, its guard, the command reader and the
handover —, which stand in this milestone's section of `docs/defects.md`, since
their cases run again here on every system.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The runs, the closing runs of (7):
one per system in the terminal — macOS, Linux, Alpine and Windows with
Git Bash —, the cases of milestone 3 included: the guards read, the mark
written by the run and an install under a yes;
under a no, the unwanted side: on the person's Mac a command that asks nothing
handed over in form A, under Linux with `sudo apt install` a command that asks
handed over in form B, and the next start after an install the person made
under a no;
on the person's Mac one run in the graphical panel of the extension for VS
Code, the command handed over in form B, and one in the local sessions of the
desktop app, the command handed over as in the terminal, form A where it asks
nothing; in the terminal form A once with `respondToBashCommands` set to
`false` and once with the setting as it stands by default; and the steps for
the PATH once in the graphical panel and once in the desktop app;
in the virtual machine under Windows with Git Bash, in the terminal a command
handed over in form B, typed in Git Bash, and in the local sessions of the
desktop app a command that asks nothing handed over in form B, since `!` runs
in PowerShell there, and where the desktop app runs no local session on that
machine, this milestone says why;
on Windows without Git Bash one run in which the skills refuse to load with the
vendor's message, and which shows what the guard on the PowerShell tool does
there, where a hook written for bash runs in PowerShell and a hook with
"onFailure": "block" that fails blocks the call, the vendor's hooks reference
under "Block the action when a hook fails" and "Failed hooks on Windows without
Git Bash";
on a bench on which an older version of Claude Code is installed as (7)
installs one, one session that learns before the first command that the version
is older;
once each on the person's Mac the cases a test project can produce that no run
above names: the refresh of `setup-project` without an install record on the
main branch, a planning with the record of the mode saying yes and auto-merge
off, a planning in German with a browser the program does not read and with one
in the wrong version, a start with `--auto` after a refused install and one
after two refused installs whose commands ask;
and in these runs what only a session with the model on its surface shows: the
form and the place by the line `bin/devloop-surface` prints before a handover,
at every place that hands a command over, the merge among them; the word typed
right after a command in form A in the terminal and no such word in the desktop
app; the first of the two signs; what the run says where the command did not
run to its end; the steps for the PATH as `shared/path-steps.md` has them for
the surface and the system; the terminal the issue for a missing tool names;
and whether Claude Code asks for permission where the run calls
`bin/devloop-surface` before a handover outside auto mode.

The person provides the machines before the milestone ends: the runs under
Linux, under Alpine and under Windows, with and without Git Bash, run in
virtual machines on the person's Mac under Parallels Desktop, in the ARM
versions of the systems, Windows as Windows 11 Pro, since the job hooks on
every system covers the x64 side of the hooks and the programs on every pull
request and a snapshot gives every run the same clean start, the Windows before
Git for Windows for the run without Git Bash and after it for the run with.

The case of the block on the numbers `scripts/devloop-run-workflow` kept from
one listing to the next, a number given out again between two listings,
cannot be forced and does not hold milestone 12 up: a number comes back only
once the counter has run through the numbers there are, on macOS 99999, which
`bsd/sys/proc_internal.h` of xnu-12377.121.6 defines as `PID_MAX`, and under
Linux by default 32768, which `include/linux/threads.h` of Linux at v7.0.14
defines as `PID_MAX_DEFAULT`, 0x8000, for a kernel not built with
`CONFIG_BASE_SMALL` and 0x1000 for one that is, so that no run of the milestone
meets the case between two listings 0.05 seconds apart; a forced run would take
a small limit of numbers in a namespace of its own under Linux and is not built,
and it cannot be made on macOS.

The case of the block on the fifteen minutes of the job hooks on every system
cannot be forced, since GitHub chooses the runner a job gets and
no run can choose one as slow as that of the attempt that was stopped at
fifteen minutes with no case red.

Why here: directly after milestone 3, and numbered twelve because the numbers 4
to 11 stay as they are, other places naming a milestone by its number.
Milestone 3 ends on one machine so that it has one variable, and what it built
— the guards, the record, the mode — is what has to run elsewhere before any
later milestone measures there; milestones 4 to 11 are built on the Mac and
measured on it, and this one widens what they stand on rather than waiting for
them.

Still to build, in this order: of the seven orders of this milestone what is
left of (5), then (6), then (7).

(5) The remaining questions of the installation; of its six parts 3c, the last
order of the third, and the fourth, the fifth and the sixth are to build. First
3c: the install guard's message on the steps for the PATH, with the line for
PowerShell for a folder outside the user folder in `shared/path-steps.md`; the
message of `bin/devloop-install-note` on the default branch, which says besides
that in the report the run stands as the writer of the line and not the hook;
the answer of put where the file could not be replaced; and the case of the
self-test of `scripts/devloop-run-workflow` that holds the value of
`DEVLOOP_UNAME_STAND_IN`. The draft of 3c asks the person whether 3c or a later
order on the guard builds the hook for the folders for browsers: the install
guard holds what stands in them when it lets an install through under a yes,
and the fact hook reads them after it and tells the run what came into them,
since a text a run has missed once gives the next run no new hold.

Then a measurement under Windows, over a branch of its own with a workflow file
of its own, as `docs/skill-conventions.md` has it under "A measurement only a
run on GitHub can make runs on a branch of its own": the installers themselves,
for the block on an installer's answer the guard takes for a folder only where
it opens with a slash, at a version that carries the lines of its fix
unchanged; the form in which `VIRTUAL_ENV` reaches a hook under Windows; and,
for the block on scoop, where scoop installs and how long a call of it takes
from Git Bash.

Then, beside the six parts of (5), two orders towards cloud sessions. First
devloop's programs move out of `bin/` into a directory of another name, since
claude.ai refuses a plugin with a directory `bin/` at its top; the skills and
the texts call each program by its full path under `${CLAUDE_PLUGIN_ROOT}`, the
hooks and the programs by the path from their own directory, so nothing rests
on that directory putting them on the search path. Then a measurement in a
cloud session: whether devloop, added to the person's claude.ai account, loads
there with its hooks; whether the server that reviews the actions of auto mode
in a cloud session, the vendor's page on permission modes under "Server-side
classifier review", blocks an install without the rule; and, where it does,
whether a rule that the setup script of the cloud environment writes into
`~/.claude/settings.json` on the cloud machine takes effect, the vendor's page
on cloud environments under "Setup scripts". The rule stands only together with
devloop's hooks, since its wording tells the classifier that a devloop hook
checks each such install, `docs/rationale.md` under
`bin/devloop-auto-mode-rule`.

Then the blocks on the install guard, on `bin/devloop-tool-state` and on the
fact hook, the block on scoop among them, and with them the block on the
folders `shared/backed-command.md` names under Windows, since the guard and
`bin/devloop-tool-state` read the same folders, in several orders whose
sequence the person lays down when they arise.

Then the fourth part of (5), the texts and git: the question that says
„installiert nichts“ where the run may install nothing; `brew search`; the
planning that reads the tool records itself beside its call; the install of a
task on its branch, after the cut; and git missing, too old or without a name
or an address before the first commit. The fifth part, the check for new
versions, a workflow of its own that runs once a week at a minute that is no
full hour and is none of the checks `main` requires, since GitHub can delay a
scheduled run at the start of every hour and drop queued runs under high load;
in a public repository GitHub disables a scheduled workflow after 60 days
without activity in the repository, GitHub's page "Events that trigger
workflows" under `schedule`. The sixth part examines the sandbox of Claude Code
and reports.

(6) The texts users read: the README on Windows, on the places where devloop
runs and on the lowest version of Claude Code devloop supports, which is the
version the closing runs of this milestone ran on, the highest where they ran
on more than one, since only that number is measured, and is the one installed
when (6) is built, with the check by which a session on an older version learns
so before the first command; the commands that keep a machine awake under Linux
and under Windows; and the two texts that name the terminal alone, "Shift+Tab
in the terminal" in `build-work` and `plan-work` and "`/clear` empties it
without leaving the terminal" in `untangle-idea`; each after the person has
approved the wordings.

(7) The virtual machines and the closing runs. It installs on the person's Mac
and in every virtual machine exactly the version of Claude Code (6) names, with
the vendor's installer and the version number, and turns the automatic updates
off for the time of the runs, the vendor's setup page under "Install a specific
version" and "Disable auto-updates", so that every closing run runs on it;
where a closing run needs a later version, the number and the check change, and
the runs on them count no more. Before the runs it has the virtual machine
under Windows measure the case of the block on the limit of the runtime's walk
under Windows with Git Bash, and then that block is built or put to the person
as left on purpose, since the skills start the bound and a measurement decides
there and not a reading. It measures the line typed in Git Bash that enters a
folder into the PATH of the Windows account, how the desktop app is ended
entirely under Windows and whether the steps bring the new PATH there; reads
the list under `/` in the panel under Linux and under Windows for the block on
whether the extension runs the skills; counts the calls of the PowerShell tool
the guard turned down; and holds the blocks of this milestone that are built
and never walked against the closing runs, names for each the run that meets
its case, and puts to the person each that no run of the milestone meets.

Where the other blocks of this milestone with Fix none go, the person decides
when their order arises.

### 13. The build loop with nobody there (build)

Covers: the question at the end of Stage 1 and in `setup-checks` step 8 with
its fields and the record it writes; the seven start conditions, read by one
program at the question and at the build; the mark, its guard and its deletion;
the build step with its subagent, the proof that a check guards its condition
and the exit codes it reads; the merge — the arming, the two gate queries, the
three refusal cases, the wait inside one answer, the branch deletion, the
handover with the person there, and the two open measurements under "Open"
below, whether `Duration` predicts the platform's time and whether the failure
signature after arming is stable; a command that does not answer, a refusal of
the classifier or of a safety check, the bound on a call; what the run does
with nobody there at a red or diverged base, at a failed fast-forward, at a
question inside a task, in `diagnose-bug` and `build-prototype`, and in its
last message; the answer Claude Code sends by itself when
`askUserQuestionTimeout` runs out, as its page "All settings" says under that
setting, which turns a run with the person there into one with nobody there;
and `build-work` step 2 with the person there, the offer of a loose issue once
the spec is closed.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The runs:
two on one fresh project, one through the planning under `--auto` and one on
the direct route, each meeting the cases the blocks of its section name, read
off the platform and the session logs;
a third on a private repository under the plan Free of GitHub, where the mode
cannot be set up, through `setup-checks` up to its step 8, meeting the case of
the two blocks of this section on the reading before the question — the HTTP
403 whose body says to upgrade or to make the repository public, at which no
question is put and nothing is written —, which the two runs on the fresh
project cannot meet, since the mode is set up there;
and a fourth on a public repository of the person's personal account, by a
second GitHub account invited as a collaborator with write access and without
admin rights — a condition the person establishes —, through `setup-checks` up
to the end of its step 8 and answering yes, meeting the second case of the
block of this section on the record saying no where the protection is refused
once it is set: a collaborator may push and merge pull requests and allowing
auto-merge for the repository is the owner's, as GitHub's page "Permission
levels for a personal account repository" says under "Collaborator access for a
repository owned by a personal account", "Create, merge, and close pull
requests", and under "Owner access for a repository owned by a personal
account", "Allow or disallow auto-merge for pull requests", and the reading
before the question needs no special rights, so the question comes, and on the
yes the switch of auto-merge is refused or reads back false and the record says
no with that reading as its reason; public, since a private repository under
the plan Free answers the reading before the question with 403; which sentence
of step 8 the run meets, the run shows.

Why here: directly after milestone 12 and before milestone 4. The runs of
milestones 8, 9 and 11 build and merge; on a repaired loop with nobody there
each of them has one open question, as the "Why here" of milestone 11 grounds
it, where on the loop of today a defect of the merge or of the mode would be a
second variable in each.

### 14. The setup and the text with the person there (build)

Covers: `setup-project`'s questions and steps from step 0 to step 9 and its
refresh; `setup-checks`' steps 1 to 7 and 9 with the check table, the red
proof and the skipped reasons; the planning issue's record and the pick-up of
an interrupted plan; the guards other than the install guard, the hooks that
run checks and their registration in `hooks/hooks.json`; the git commands of
the shared texts; the output style and its hook, the form of a question, the
widget's bound and header, the language — a technical term the person's
language uses as it stands not translated, and the input named as the person
types it —, the skill-name rule; the session start and `start-work`'s routes;
the identity of a commit and the titles devloop writes in a user's project;
and the line at the end of a pull request devloop opens.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The runs:
a setup run on a fresh project with the person there through every question
and the check setup, a refresh of it, and a planning through Stage 1, read off
the session logs against the output style's rules on where text stands;
the setup run begins with the command alone in a folder that holds one
document the person wrote in a language and nothing devloop wrote — no
document of the project is a sign of the language, so that the run meets the
case of the block of this section on that beside the four —, in a session in
whose context no instructions file of the person in a language stands, so that
it meets the cases of the blocks of this section on the language — asked first
where nothing shows it, the document not counting, the answer that names no
language and is written in none the run can tell asked again, the idea that
shows none, and the language the setup ran in recorded —;
and a later session in the same project, in a session without such an
instructions file as well, takes the language from the record; how the person
begins a session without their instructions file in the context no text of
this repository says, so the condition alone stands here.

Why here: after milestone 13 and before milestones 8 and 9. Milestone 8
rewrites both setup skills for the start command and the end-to-end shape, and
milestone 9 splits every skill over the final text, so the setup's text is to
be final before either; and what the person reads is the first thing a user of
devloop meets.

### 4. The road to running, measured (measurement)

Three shapes: a tool that runs to completion, a service that stays up, an
application with an interface. Per shape, the four questions: how it starts,
what the run reads to know it runs, what happens on a failed start, and where
it stops. Plus three things the plan cannot claim today: whether a process
started in the background survives across turns in a devloop run (the harness's
own tool description says it does; nothing here has measured it); whether the
auto-mode classifier lets a start command through unattended; and who ends a
server and a browser the run started. It defines "read mechanically" per shape:
exit code and output; an answer on the port; state and text out of the page. It
lays down the interface bench: no bench has an interface, and this one needs a
stack the person picks.

Ends with the boundary under "Where the set ends" confirmed or moved, shape by
shape, every answer a measurement or marked as not measured, and each
measurement standing where the fourth sentence puts it.

Why here: milestones 7, 8 and 11 build on that boundary, the first two naming
this one and the third needing its interface bench, and today it is a reading,
not a measurement. After 3, because the interface shape needs a driver.

### 5. What goes wrong with nobody reading (build)

The defects in the class the conventions describe under "A finding that would
have passed unsupervised gets written down" as "the finding nothing was
watching … where no red is coming", which stand as blocks in this milestone's
section of `docs/defects.md`. Per item: built, and its situation produced once
on a bench, or this milestone says why it cannot be produced — a lens falling
over was spontaneous, six of twenty, and there only the form of the report is
measurable.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows, or with the reason here why an item was not run.

Why here: the second sentence. Independent of 4; before 9.

### 6. Completion conditions (build)

The seven stage ends, which the block on them in this milestone's section of
`docs/defects.md` names, read against two properties: whether the run can tell
done from not done, and how much it asks for.

Two things enter the end of Stage 1 of `plan-work`, the empty frontier, here
and are read from here by milestone 8: the stack — language, runtime,
framework, database — which nothing in the set chooses today, and the look,
where the work has an interface. Both are questions only the person can
answer, and the second needs something to look at, which `plan-work` Stage 1
already says does not let the idea stand while it is open. So the frontier is
not empty while either is open, and the run does not go alone before it. Where
the look is open, Stage 1 reaches for `build-prototype`'s UI branch and the
person chooses; milestone 7 says where the choice goes.

Each rewritten end is reached once in a run, with the bench named, or this
milestone says why not: the end of `untangle-idea`'s map needs an idea whose
destination is unknown, which two attempts have failed to produce.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows, and with Stage 1's end naming the frontier, the stack and the
look.

Why here: before 8, which adds to Stage 1 and reads its end from here.

### 7. The look, recorded and checked (build)

`settle-the-look`, named and not built under "Named, not built as skills",
with its two halves. **The file**: a sixth control document under
`docs/agents/` — the colours and what each is for, the type sizes, the spacing
steps, the corner radii, a primary button against a secondary one, how a field
shows an error, what an empty state looks like — read out of an existing
stylesheet at setup where there is one, otherwise written at the first task
that draws anything, from the variant the person chose; its path goes to the
build subagent as that of `standards.md` does. **The check**: a target in an
existing check class, not a tenth class, that goes red on a raw value where a
recorded name should stand. The sixth file moves every place that counts five,
and those places are named by reading every line the search below returns, run
when this is built, and by no list here, since a count and the word for what it
counts can stand on two lines:

    grep -rn -i -E '\bfive\b' README.md skills shared bin hooks scripts output-styles .github docs/skill-conventions.md docs/rationale.md docs/plan.md

The pointer block `setup-project` writes into `CLAUDE.md` lists the five paths
and counts nothing, so the search does not find it, and the sixth file moves
it as well. Design galleries stay out, by the roadmap's "Decisions taken
against".

The look is settled with the person while they are there. What a later task
draws that the file does not cover, a kind of screen or a state that did not
exist when the file was written, the run decides by what the file records and
reports where nobody is there, and puts to the person where they are there;
reason: a surface can be taken back as long as it is kept apart from the
function. Either way the choice goes into the file, since a choice left out of
it is made again by the next task that draws the same.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The runs, on the interface bench from milestone 4: the file read
out of its stylesheet, a raw value planted on purpose turning the check red and
green again, a build subagent handed the file, and a later task that draws a
state the file does not cover, once with nobody there and once with the person
there.

Why here: the mechanism before the content. The content comes from the first
thing drawn, and that is milestone 8's and 11's; without writer, reader and
check in place first, the first choice lands on an issue and is read by
nothing, which is where it lands today (`build-prototype/UI.md`, "Capture the
answer and clean up"), and a file with no writer records the setup state for
good. The list of what the file fixes came from reading, not from a drawn
thing; this milestone takes it as the start, and milestone 11 may extend it.

### 8. The road to running, built (build)

Per shape milestone 4 found reachable. Stage 1 asks the stack and, where there
is an interface, draws the first screen through `build-prototype`'s UI branch
and has the person choose, with the choice recorded by milestone 7; its end is
milestone 6's and is not written a second time here. The spec says how the
thing is started and seen. "Demonstrable as" in each task is run once by the
build after the checks, and what came back is written into the pull request
body beside the guarded conditions; the spec lens reads it. `setup-checks` gets
the end-to-end shape for a service and for an interface: a target that starts
the thing, drives it and stops it, so that the turn-end hook, which only ever
runs a target, needs nothing. `setup-project` names the start command as a
class to grant. `start-work`'s promise — "code that is built, checked and
merged" — moves with the aim, and so do the three lines that say what the set
does today: the descriptions in `.claude-plugin/plugin.json` and
`.claude-plugin/marketplace.json`, "From idea to merged, reviewed code", and
`start-work`'s own description line, "from idea to merged", which the
roadmap's table repeats. After the last task of a spec closes, the run
starts the thing, reads the proof, and hands over the one action, the address
and how to stop it. On a fresh repository the first screen has no page to live
in, so it is `UI.md`'s second sub-shape, and the cost of bootstrapping a page
before any code exists is this milestone's to name.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The runs: one per shape on a bench, where the run starts what it
built and the proof stands in the pull request body.

Why here: after 6 and 7, before 9, so that the split in 9 goes once over the
final text.

### 9. Compaction (build)

First the measurement: one split skill, one run, and a reading off the session
log of what its other halves loaded when called. Then every skill as
`scripts/devloop-expand` prints it, read against the limit the vendor's skills
page names under "Skill content lifecycle" — 5,000 tokens per loaded skill
re-attached after a compaction, 25,000 in all — and split where it has to be.
The count of skills changes with it.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The run: the full run on a fresh project on which the gate is
set up, with the person through Stage 1, alone to the closing sentence, no
question in between, the mark written and deleted, the merges read off the
platform.

Why here: last of the rebuilds, over the final text; the long run is the
measurement the split owes, since `docs/stock-take.tsv` holds no compacted run;
and the set forbids "alone" before the end of Stage 1, so the run is attended
that far.

### 10. The six remaining mechanisms (measurement, then build)

First the counter-check that the entry "Matt Pocock's skill set read in full
against this one…" of `docs/roadmap-archive-1.md` says it owes before anything
of it is built: his repository pinned at a commit, each of the six read against
the runs the roadmap records, to see what it would have changed and what it
would have broken. The grilling mechanism is milestone 6's and is not counted
here. Then only what survives, each with its bench run; the worktree mechanism
first needs the experiment "One build task at a time" names — two build agents
in one working directory, measured and standing under "Environment constraints,
measured" in `docs/skill-conventions.md`.

Recommended: the counter-check here, the builds after milestone 11, unless the
counter-check shows one standing on the road. If they stay here, each survivor
ends with its own run, so that milestone 11 has one variable.

Ends with a verdict on each of the six standing in this plan or in the rule it
changes, and the survivors built, every branch of their code held by a test
case that runs on every push, and with its run in `docs/stock-take.tsv` for
every branch of their texts the model loads and for what their code does that
only a real session shows.

### 11. From an idea to the running thing (build and run)

On a fresh bench, with an interface. With the person through setup, the check
suite, the gate, and Stage 1 including the stack and the look at the variants;
alone from there to the closing sentence, with the thing started by the run,
driven, its proof in the last pull request, and the handover message with the
one action.

Ends with every branch of the code this milestone builds held by a test case
that runs on every push, and with its run in `docs/stock-take.tsv` for every
branch of the texts the model loads and for what the code does that only a real
session shows. The run: the closing sentence said, the merges read off the
platform, the run record in the last pull request, and the handover message
naming the action, the address and how to stop it.

Why here: last, since it is the aim, and every earlier milestone ends with a
run of its own, so that this one has one variable.

## Open

Not decided here, and not to be read as content. Each names the milestone
that answers it, or says that none does.

- Whether a process started in the background survives across turns in a
  devloop run (milestone 4).
- Whether the classifier lets a start command through unattended, and which
  allow rule has to stand for a start command; and whether an install with
  nobody there passes the classifier because of the rule `setup-checks` step 8
  enters under `autoMode.allow`, which is not measured (milestone 4).
- Whether a headless browser runs on this machine unattended, and who ends it
  (milestone 4).
- Whether a look file can be read out of a stylesheet mechanically
  (milestone 7).
- Whether a split skill loads its other halves when called (milestone 9).
- What survives a compaction: the block on it in milestone 9's section of
  `docs/defects.md` holds the vendor's figures, and `docs/stock-take.tsv` holds
  no compacted run (milestone 9).
- Whether `Duration` in `checks.md` predicts the platform's time, and whether
  the failure signature after arming is stable; the entry "A run stopped four
  times after arming auto-merge…" of `docs/roadmap-archive-1.md` names both
  (milestone 13).
- Whether an idea whose destination is unknown can be produced on demand
  (milestone 6).
- The cost per branch: no milestone names it, each building milestone names
  its own.
- Which stack the interface bench gets; the person picks (milestone 4).
- How many skills and how many control documents there are at the end
  (milestones 7 and 9); both are counted in several places today.
- The commit of Pocock's repository the comparison was read at; never pinned
  (milestone 10).
- Whether `find-refactor-candidates`, which gets built and is reached when
  every task under a spec has closed, becomes a milestone; no milestone
  answers it.
- Which isolation a run with nobody there stands in: the sandbox of Claude
  Code fences the commands alone, which the vendor calls not enough for such a
  run, while a container, a virtual machine or the vendor's sandbox runtime
  holds the whole process, hooks included; a Docker sandbox as Pocock uses it
  mounts the project directory alone and loads none of the person's own
  skills; in which of them devloop and its hooks load is not measured.
  Source: the vendor's page "Choose a sandbox environment", and Matt Pocock's
  "11 Tips For AI Coding With Ralph Wiggum" on `aihero.dev`, under "Use Docker
  Sandboxes" (milestone 12, the sixth part of (5)).
- A short route for a small task, past the drafts, the spec and the cut, the
  review and the required checks staying as they are; and who says a task is
  small, the person or a measurable criterion, not the run that builds it.
  Source: `skills/brainstorming/SKILL.md` of `github.com/obra/superpowers` at
  `522986d`, "Size the Work" (milestone 13).
- A fourth answer to the question at the end of Stage 1 of `plan-work`: the
  person chooses the design, and the rest runs without them. Source: that
  question in `skills/plan-work/SKILL.md`, the paragraph that opens with
  "Three answers" (milestone 13).
- Whether a finding of `review-changes` stands only with a concrete case, an
  input or a situation and the wrong result it leads to, checked again at the
  lines before it is reported, since with nobody there a wrong finding becomes
  a change or a task. Source: `skills/ponytail-review/SKILL.md` and
  `skills/ponytail-audit/SKILL.md` of `github.com/DietrichGebert/ponytail` at
  `4b36f09` (milestone 5).
- Whether a run reads the comments on its pull request, of people and of other
  tools, before it lands it; with nobody there it merges once the required
  checks pass, whatever the comments say. A rule waits for a project with a
  second reviewer on its pull requests that shows the case. Source:
  `skills/ponytail-task-to-pr/SKILL.md` of `github.com/DietrichGebert/ponytail`
  at `4b36f09`, "4b. Collect everything open" (milestone 5).
- Whether `untangle-idea` has a reason to resolve one ticket per session,
  research tickets apart, that holds for a ticket that needs nobody: the skill
  gives one only where the charting ends — each ticket is sized against a full
  context window, and the session's own is part spent —, none for the stop
  after a resolved ticket; and, where none holds, whether the run takes such a
  ticket next without `/clear`. Source: `skills/engineering/wayfinder/SKILL.md`
  and `docs/engineering/wayfinder.md` of `github.com/mattpocock/skills` at
  `0cf239c`, where the rule comes from (milestone 6).
- Whether Stage 1 of `plan-work` asks for the style the person wants —
  described, shown on pages or pictures they bring, or left to the run — and
  records it beside the user stories and the exclusions, so that the drawn
  variants are held against it. Source: `skills/frontend-design/SKILL.md` of
  `github.com/anthropics/skills` at `c82f95b`, and the point "Fetching design
  references from galleries." under "## Decisions taken against" in
  `docs/roadmap.md` (milestone 6).
- Whether `settle-the-look` takes over the text of Anthropic's skill
  `frontend-design`, at a commit under its licence, Apache 2.0, where the look
  is decided: at the drawn variants and at the writing of the file; calling the
  plugin instead is ruled out by "Works with nothing else installed" in
  `docs/skill-conventions.md`. Source: `skills/frontend-design/SKILL.md` of
  `github.com/anthropics/skills` at `c82f95b` (milestone 7).
- Whether a lens of `review-changes` that runs when the surface changes takes
  pictures of the pages, with the browser of the end-to-end check, and reads
  them against the look file and the chosen variant; a judgement of the model,
  not a check that goes red. Source: `skills/review-changes/SKILL.md`, "The
  lenses that run when they apply" (milestone 7).
- Which rules of the skill `ponytail` for the smallest complete solution the
  handover to the build subagent of `build-work` and the standards lens of
  `review-changes` take, each read first against the recorded runs for what it
  would have changed and what it would have broken. Source:
  `skills/ponytail/SKILL.md` of `github.com/DietrichGebert/ponytail` at
  `4b36f09`, and the point "Telling the build subagent to read the project's
  rules." under "## Decisions taken against" in `docs/roadmap.md`
  (milestone 10).
- Whether `review-changes` gets a lens on the callers of a changed function
  outside the diff, a lens on behaviour under load and a method for the edge
  cases its standards lens looks for, each read first against the recorded
  runs, a new lens at the cost of one more subagent per round. Source:
  `skills/ponytail-review/SKILL.md` of `github.com/DietrichGebert/ponytail` at
  `4b36f09` (milestone 10).
- Whether one spec over several independent parts of an idea does harm, where
  `plan-work` writes one spec and cuts it only into tasks; a rule waits for a
  real piece of work that shows it. Source: `skills/brainstorming/SKILL.md` of
  `github.com/obra/superpowers` at `522986d`, "Size the Work" (milestone 11).
