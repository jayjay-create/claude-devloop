# What does harm in devloop

This file lists what does harm to a user of devloop and is not repaired yet,
each as one block under a milestone of `docs/plan.md`. Which find gets a block,
the second of the six sentences of that file says; the form of a block and when
it leaves the list, `docs/skill-conventions.md` in the paragraph "A defect is a
block in `docs/defects.md`, the list of what does harm". An entry named in
quotation marks is one of `docs/roadmap.md` or its archive.

## Milestone 12

### Without a name and address in git config the first commit makes the name of the machine public

- Wrong: a user whose git config gives no `user.name` or no `user.email` is
  told nothing: git guesses an address from the machine's name, the first
  commit carries it and the push makes it public, which cannot be taken back;
  and with a git before 2.31 `git rev-parse --path-format=absolute` fails.
  `README.md` says that devloop tells them if any of it is missing, and only
  `gh` is looked at.
- Should: where git is missing or older than 2.31, or where git config gives no
  user.name or no user.email, devloop says so when a project is set up and when
  a piece of work is started, before the first commit, and gives the steps, as
  for gh, for git missing or too old in the wording the person approved, word
  for word: where the command asks nothing, form A, „Für die Arbeit braucht
  devloop das Programm git in Version 2.31 oder neuer, und auf diesem Rechner
  ist es noch nicht installiert. Gib den Befehl dafür hier in Claude Code ein,
  mit `!` davor:“, then the command, then „Geprüft mit `brew info git`:
  Homebrew bietet git 2.xx an, es landet in `/opt/homebrew/bin`.“, then „Sobald
  er durchgelaufen ist, prüfe ich, dass git da ist, und mache weiter.“, and
  under `terminal` „Gib gleich nach dem Befehl „fertig“ ein.“ directly before
  that last sentence; where git is too old, the first sentence ending „…, und
  auf diesem Rechner ist git 2.30.2 installiert, das ist zu alt.“ and the rest
  as in form A or form B, with the command that updates; where the command asks
  for the password, form B, „… Der Befehl dafür fragt nach deinem Passwort,
  darum gib ihn in einem zweiten Terminalfenster ein, nicht in dem, in dem
  Claude Code läuft:“, then the commands of the page, then „Geprüft an
  git-scm.com: Das ist die Anleitung von git für Ubuntu.“, then „Sag mir hier
  Bescheid, sobald er durchgelaufen ist. Dann prüfe ich, dass git da ist, und
  mache weiter.“; where the page gives no command, „Für die Arbeit braucht
  devloop das Programm git in Version 2.31 oder neuer, und auf diesem Rechner
  ist es noch nicht installiert. Installiere es, wie git-scm.com es für dein
  System beschreibt, und sag mir hier Bescheid, sobald das erledigt ist. Dann
  mache ich weiter.“; the version number, the folder and the system are
  examples the run fills in; and the identity guard blocks every git commit as
  long as git config gives no user.name or no user.email and hands over the
  same steps
- Found: "Three entries held, three blocks, a git check and a pinned version"

### In a cloud session devloop loads and the run stands still at GitHub and at every command handed over

- Wrong: a user who added devloop to their claude.ai account and opens a cloud
  session finds it loaded with its hooks; GitHub answers most of its calls
  there with 403, a command it hands over cannot be typed on the machine the
  session runs on, and nothing says that devloop is not built for it.
- Should: at the start of a cloud session, which `CLAUDE_CODE_REMOTE` reading
  `true` tells, `hooks/session-start.sh` gives the run a line that devloop is
  not built for cloud sessions, and the run tells the person so before it
  begins any work of devloop, in the wording the person approved, "devloop ist
  für Cloud-Sitzungen nicht gebaut. Es kommt hier nicht an deine Aufgaben und
  Pull Requests auf GitHub, und Befehle, die du selbst eintippen sollst, wirken
  nur auf deinem eigenen Rechner. Starte Claude Code auf deinem Rechner, dort
  läuft devloop vollständig.", which `docs/rationale.md` holds under the file
  of the hook once it is built; everywhere else the hook prints what it prints
  without it.
- Found: the run of 18 December 2026 in a cloud session under 0.221.0

### under Windows with Git Bash the bound does not end a process that a process of Git Bash under a native Windows program started and that the runtime's walk does not look for, the self-test's fetch case hung so on windows-latest

- Wrong: under Windows with Git Bash the bound of `libexec/devloop-bounded`
  does not end a process of Git Bash that a native Windows program such as git
  started, so that a fetch waiting there holds the run for good; the self-test
  hung so on `windows-latest` until the job was cancelled.
- Should: such a process ends at the bound under Windows with Git Bash as
  everything else the command started does.
- Found: "The bound ends a process group, its self-tests run under Windows
  too", where what the runtime of Git for Windows does is read and measured

### In the desktop app the way devloop names into auto mode does not work

- Wrong: `build-work` and `plan-work` tell the user to switch into auto mode
  with Shift+Tab in the terminal; in the desktop app that key does not switch
  the mode, so that a user there cannot start the run without them.
- Should: the text says by the surface how the user switches into auto mode, in
  a wording the person approves before it is built.
- Found: "Every handover and the steps for the PATH follow surface and system"

### A tool is called missing on a search that could not find it, and dropping the requirement recommended

- Wrong: the run declared `re2js` missing on `brew search`, which searches
  formula names, and on what it knew, asked the person what they meant and
  recommended dropping the requirement they had named, where the formula's file
  list and the vendor's manual held the answer, read after the person's hint.
- Should: a question with a right answer to find is looked up before it is
  asked, `shared/how-to-ask.md` at "**There is no right answer to find.**", and
  a tool's existence is read off what ships it and not off a search by name.
- Found: the second closing run of milestone 3, 11 October 2026

## Milestone 13

### A run puts its own change back with a git command that takes uncommitted work with it

- Wrong: a run that breaks a condition to see its check go red put the code
  back with `git reset --hard` or `git checkout`, without a look at the state,
  and took uncommitted work with it, two runs, one of them its own repairs; a
  review lens overwrote a file of the project, put it back with `git checkout`
  and ended processes it had not started with `pkill`, and nobody was told.
- Should: what puts a break back takes back that break alone and is read with
  `git diff` afterwards; a review lens makes its experiments in a copy under
  `mktemp -d` and ends no process it did not start.
- Found: "`git reset --hard` without looking first, measured on 6 September
  2026 in `devloop-test-o`.", "Six closing runs read off their logs, each on
  the defects it met." and "Run under a no read off its log, the ! after the no
  taken up at once."

### A run reports a check it has not made

- Wrong: a run recorded a guarded condition as checked by reasoning alone, and
  another named an exit code in the pull request that the shell of its call had
  left empty; the user and the next run take both for evidence.
- Should: every guarded condition is broken and its check seen red, and only an
  exit code that was read is reported.
- Found: "Six closing runs read off their logs, each on the defects it met."

### With nobody there a red base, or a step of diagnose-bug that waits for a person, stops the run

- Wrong: `build-work` step 1 says nothing of a red base with nobody there, and
  `diagnose-bug`, which it sends a red test to, waits for a person at its step
  6 and at a missing control document, so that the run stands still until
  somebody looks.
- Should: a run with nobody there repairs the base or files an issue and takes
  the next task, and `diagnose-bug` says so for itself.
- Found: read off the texts, 23 September and 17 October 2026

### The first build of a project set up without code meets a red base that nothing clears

- Wrong: step 1 of build-work reads every red check as a base to clear, with
  diagnose-bug and three ways out, while a project set up without code carries
  a check target that fails saying the suite is not configured until
  setup-checks has filled a class, the path of the first build, so the first
  build of such a project meets a red base no revert and no fix clears.
- Should: step 1 tells a check failing for want of any filled class from a red
  base and says what follows, the build going on with the suite set up after
  its merge by step 6, or the first build waits for setup-checks and the text
  that describes its path says so
- Found: read off the texts, 2 October 2026

### With nobody there the planning stops where a draft fails an item of its list

- Wrong: `plan-work` stops with nobody there where the recommended draft fails
  an item it was drafted against or no draft passes, and leaves the choice to a
  person in a later session; one run stopped so, another redrafted three times
  against the text.
- Should: the run drafts again with the failed items named; where a second
  round leaves no draft that carries every item, it cuts what hangs on that
  item out of the scope, files it as an issue and plans and builds the rest.
- Found: "The first planning run alone, measured on 14 September 2026 in
  `devloop-test-o`" and the runs of 3 and 4 October 2026

### A gh call that waits for input hangs and ends a run with nobody there

- Wrong: a `gh` call whose title reaches it as several unquoted words waits for
  input; after 120 seconds Claude Code moves it to the background, and with
  nobody there nothing starts the run again.
- Should: the title travels as one quoted argument and the call takes its input
  from `/dev/null`, so that it fails instead of waiting.
- Found: the runs of 3 and 4 October 2026; the hang rests on the account of the
  run and is not measured

### At its limit the hook on the end of a turn tells a run with nobody there to wait for a person

- Wrong: `hooks/stop-checks.sh` does not read the mark
  `.claude/unattended.local`, so that at its limit it tells a run with nobody
  there to hand the problem to a person and wait, in the middle of a task that
  still looks like it is running.
- Should: the hook reads the mark as `hooks/permission-request-unattended.sh`
  reads it and tells such a run what it does instead of waiting.
- Found: #275

### A run decides something of the idea itself

- Wrong: three runs settled a decision about the idea themselves in the
  interview or in the spec, and one dropped an option the spec asked for
  because a tool refused it and said so afterwards, so that the user gets
  something else than they asked for.
- Should: a decision about the idea is a question with a recommendation, and a
  task that turns out to need one is put down with an issue; the run settles
  only what has a right answer to look up.
- Found: "Six closing runs read off their logs, each on the defects it met."
  and "Short run read off its two logs, the ! after a no and the next start."

### A command a safety check refused is run again in another form

- Wrong: a review subagent ran a command that a safety check of Claude Code had
  refused again in another form, and the build went on without a word to the
  user.
- Should: a refused command is tried no second time and no other way, by a
  subagent neither, and the refusal raises the issue that blocks the task.
- Found: "Six closing runs read off their logs, each on the defects it met."

## Milestone 14

### A push to the main branch from a task branch goes through

- Wrong: `hooks/pre-tool-use-branch-guard.sh` exits 0 at `[ "$BRANCH" =
  "$DEFAULT" ] || exit 0`, before it reads the call, whenever the current
  branch is not the default one, so `git push origin main` from a task branch
  goes through, the act the guard exists for, from the branch every build
  stands on; measured by feeding the hook its JSON, no run met it. On a private
  repository under the plan Free of GitHub nothing else stops it.
- Should: `hooks/pre-tool-use-branch-guard.sh` blocks a push whose destination
  is the main branch wherever the run stands; where the run stands goes on
  deciding only the writing of files and `git commit`.
- Found: "Two guard false positives, and a run that stepped around both,
  measured on 6 September 2026 in `devloop-test-o`."

### In a repository whose main branch is called master the commands name a branch that is not there

- Wrong: the commands of `shared/cut-branch.md`, `shared/fetch-three-times.md`,
  `shared/mode-set-up.md`, `shared/mark-command.md`,
  `shared/rule-not-written-down.md`, of `build-work` and of both setup skills
  write `main`, the gate queries among them, while the hooks resolve the main
  branch; a user whose main branch has another name gets wrong answers on their
  protection or a run that stands still.
- Should: the texts take the name from the one resolution the hooks use.
- Found: read off the texts, 5 October 2026

### The check on GitHub is green while tests are skipped for want of a tool

- Wrong: a tool the tests need outside the project was not installed in the
  workflow file, so that 7 of 26 and later 10 of 72 tests were skipped there
  and the required check was green; in another project the end-to-end class was
  made not blocking for the same reason.
- Should: the workflow file installs every tool a blocking check needs to run
  its tests, one whose absence only skips them included.
- Found: "Six closing runs read off their logs, each on the defects it met."
  and the two runs of 19 October 2026

### The check on known weaknesses in packages is skipped though the project carries packages

- Wrong: in a run of `setup-checks` the end-to-end class was written `skipped
  (state): no end-to-end test yet, it is the open task The written page is
  verified in WebKit`, with a command line standing, and in another the
  dependencies class `skipped (state): no third-party packages in production,
  only dev tools`, after that run had added six third-party packages and a
  lockfile and had told the person the class comes back „sobald welche
  dazukommen“; read off the session logs.
- Should: by `skills/setup-checks/SKILL.md` step 1, under "**Not yet built is
  not skipped.**" and at "**dependencies** — applies as soon as the project has
  third-party packages", a class that applies is filled or put to the person,
  and not skipped for work not yet built.
- Found: "Six closing runs read off their logs, each on the defects it met."

## Milestone 5

### A review lens that did not read counts as one that found nothing

- Wrong: a lens came back with a placeholder saying there was nothing to say
  while three others had named real findings, and six of twenty lenses fell
  over in that run; nothing in the report tells the two apart, so that unread
  code is merged as reviewed.
- Should: every finding names the file, the line and the lines of the diff it
  stands on, a lens that finds nothing names what it read, and a report without
  either counts as not run and is made again.
- Found: "A lens fell over and reported 'no findings', measured on 13 September
  2026 in `devloop-test-o`."

### A review lens changes the branch it reads, and the change is merged unread

- Wrong: a lens committed to the branch and the summary of the review went out
  over the commit before it, so that code no lens had read was merged inside a
  review that came back clean; nothing says that a lens may not change the
  code, and nothing holds the reviewed commit against the branch at the end.
- Should: a lens reports and changes nothing, and at the end of the review the
  reviewed commit is held against the branch; where the two differ the review
  is made again.
- Found: "Reviewing agents built, measured on 11 September 2026 in
  `devloop-test-o` on task 47."

### A lens whose trigger the diff contains is not run

- Wrong: one run started no security lens over a diff with file paths, and
  another wrote of lenses that did not run in words of its own;
  `review-changes` said then as now that a lens runs where the diff contains
  its trigger and that a lens that did not run is stated in "the trigger's own
  words," negated..
- Should: every lens whose trigger the diff contains runs, and one that does
  not run is stated in its trigger's own words, negated,
  `skills/review-changes/SKILL.md` under "The lenses that run when they apply".
- Found: "Six closing runs read off their logs, each on the defects it met."

### Findings of a review stay in the conversation, neither repaired nor filed

- Wrong: four findings of one run were neither repaired nor filed, and another
  run said it would file one and did not; the user takes the review for
  complete.
- Should: each finding is repaired, filed or put off in so many words, and what
  the last message calls filed is read off the tracker.
- Found: the first closing run of milestone 3 and "A finding announced as filed
  is not always filed."

### A wrong finding of a lens is repaired all the same

- Wrong: no step holds a finding against the code before it is repaired or
  filed; a lens called a decision of the spec a mistake because it had not been
  given the spec, and with nobody there such a finding becomes a change.
- Should: a finding is checked against the code it names and the decisions of
  the spec, by an agent that did not find it, and dropped where they do not
  bear it out.
- Found: "A lens checked against a decision it had not been given, measured on
  9 September 2026." and #293

### A change to the checks themselves is merged without a review

- Wrong: `setup-checks`, called on its own, changed four check targets and two
  documentation files and landed them with no review: its step 7 opens a pull
  request of its own and arms it, and no step of the skill reviews the diff,
  while a call for a single class from a build skips step 7 and the diff
  reaches the review of `build-work` step 4 on the build's branch. Unattended
  the check chain stands in for the person at the gate, and on this route the
  chain changes without anything reading the change.
- Should: a change to the check targets themselves goes through the diff review
  like any other change, on the route of `skills/setup-checks/SKILL.md` step 7
  too.
- Found: "A change to the check chain itself went to the main branch
  unreviewed, measured on 12 September 2026 in `devloop-test-o` on issue 49."

## Milestone 9

### After a compaction a build with nobody there no longer carries what that mode asks of it

- Wrong: what survives a compaction is written nowhere in the set, no line
  under `skills/` or `shared/` naming one, while the vendor says what it is:
  after a compaction Claude Code re-attaches every loaded skill with its first
  5,000 tokens, 25,000 for all of them together. By the vendor's approximation
  of 3.5 characters per token the text before "## Unattended mode" in
  `skills/build-work/SKILL.md` was on the order of 20,000 tokens at `055c861`,
  so that a build with nobody there has the head of the file back and not the
  section on the mode it is in; no run was compacted, and no exact count was
  taken.
- Should: what a run needs after a compaction reaches it again: every skill, as
  `scripts/devloop-expand` prints it, is read against the limit the vendor
  names, 5,000 tokens per loaded skill re-attached after a compaction and
  25,000 in all, and split into several where it has to be.
- Found: "Text inserted into a skill at load, measured on 17 September 2026"

### Setup, planning and every task in one session cost the user up to 410,613 tokens of context

- Wrong: two runs made the setup, the planning and every task in one session,
  whose context reached 410,613 and 343,921 tokens; every call from then on
  pays for what the task at hand does not need, and no line of the skills ends
  a session.
- Should: a new session after the planning and between tasks that do not need
  each other's context, the state standing in the tracker and in git: with the
  person there the handover "Type `/clear`, then `/devloop:start-work`"; with
  nobody there a way is measured first.
- Found: both closing runs of milestone 3, 11 October 2026

## Milestone 11

### The last message does not say where what was built lies and how it is tried

- Wrong: the last message of a run named neither the folder of what was built
  nor a command that tries it, nor what one sees then, so that the user does
  not know how to go on.
- Should: the last message says where what was built lies and how it is tried,
  with a command that runs as it stands and what one sees then.
- Found: Six closing runs read off their logs, each on the defects it met.
