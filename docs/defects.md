# The defects of devloop

Every open defect of this set stands here, each as one block,
read by `scripts/devloop-stock-take` on every run. `docs/roadmap.md` and its
archives, `docs/roadmap-archive-<n>.md`, are the dated report of what was
measured and decided and name a defect in the entry that found it, an
archive holding the entries up to the order that made it, unchanged; `docs/stock-take.tsv` holds the things of the set and
every run, at the thing it walked; a run stands on a block only where the
block's `Fix` lies under `hooks/`, `bin/`, `scripts/` or `.github/`, and goes
with its block when the block leaves this file; this file
holds the defects. Nothing here stores a state: the tool computes the state of every
block from its `Fix` and from the git history, and a block whose `Status`
names another state is a broken record.

A block is a heading of the third level and one field per line under it:

    ### <title>
    - Wrong: <what is wrong>
    - Should: <what should hold>
    - Found: #<number> of the pull request, or run of <YYYY-MM-DD> under <version>
    - Fix: `FILE` "TEXT", or none, or not determined
    - Status: <the state, or a closing with its proof>
    - Note: <free text>
    - Trigger: `FILE` "TEXT"
    - Bench: `FILE` "TEXT"
    - Cost: `FILE` "TEXT"

The first five fields stand in every block; the last four where there is
something to say. A field stands on one physical line, never wrapped. The
title is unique in the file and carries no " / ". `Found` of a new block
names where the defect was found: `#<number>`, the pull request that brings
the block into this file, or `run of <YYYY-MM-DD> under <version>`, the run
in which it showed. A block that stood before keeps its `Found`, a head under
"## Known gaps" of `docs/roadmap.md` or of an archive `docs/roadmap-archive-<n>.md`
whole, read there across line breaks, and exactly one over all of them. `Fix` names the line where the repair stands, as a file
from the repository root and a verbatim substring of one line of it, 20 to
80 characters, found exactly once in that file, as the header of the tool
says of anchors; it never points at `docs/roadmap.md`, at an archive of it or at
this file.
`none` says the repair stands nowhere yet; `not determined` says nobody has
read whether anything is built. `Trigger`, `Bench` and `Cost` name how the
defect could be walked; they may point anywhere.

The states, in the words the tool prints: `Undetermined`, where `Fix` is
`not determined`; `Recorded, not built`, where `Fix` is `none` or lies under
`docs/` or in `README.md` outside the two check headings of
`docs/skill-conventions.md`; `Built, never walked`, where `Fix` lies under
`skills/`, `shared/`, `output-styles/`, `hooks/`, `bin/`, `scripts/` or
`.github/` or under one of the two check headings and no run counts;
`Walked`, where a run counts, a run counting when the version it ran
contains the last change to the `Fix` line and to no other line; and
`Closed`, where `Status` carries one of the three closing forms with the
proof the tool confirms on every run:

    Closed, lapsed: `FILE` no longer carries "TEXT", removed at `COMMIT`.
    Closed, lapsed: `FILE` no longer carries "TEXT".
    Closed, corrected in the document: `FILE` carries "TEXT".
    Closed, left on purpose: decided in `FILE` at "TEXT".

A fifth form of `Status`, since 5 November 2026, marks a built defect whose
case cannot be brought about, decided by the person, on one physical line:

    Built, never walked, cannot be forced: decided in `FILE` at "TEXT".

The tool takes it only where it computes `Built, never walked` and where
`FILE` carries "TEXT" exactly once, read as the proof of a closing left on
purpose is read; the state stays `Built, never walked`, and the block is not
open for the rule of `docs/skill-conventions.md` under "A defect is a block in
`docs/defects.md`, the list of the open work" on a reached milestone. The tool
checks that rule where a branch adds the line "Done on"
to a milestone of the plan: it is red where a block in that milestone's
section is open or carries `not stated`, and where an open block stands
outside the section of a milestone not yet reached; open means neither
`Walked` nor `Closed` nor marked with the form.

The sections: `## Milestone <number>` for every milestone of `docs/plan.md`
under "## The milestones, in this order" that takes defects, in the order
the plan gives the milestones, and `## Without a milestone` last. A defect
stands under the milestone that takes it, and the title of
its block does not change with the section, since the runs name it by the
title. Every block was sorted on 5 November 2026 by the roadmap entry of that
date on the sorting into the milestones; the section `## Not yet sorted`,
which held the blocks no order had sorted, is empty since then and gone from
this file, while the tool still reads the heading. The value `not stated`
stands in a `Wrong` or `Should` that no text of the roadmap filled when the
blocks were written; under `## Milestone 3` it stands in no block since 5
November 2026, when the six whose entries carry no should took their Should
from the text that says what holds, and the blocks of the other
sections carry it until the order of their milestone fills it. The tool
lists them without going red, except where a Done line the branch adds names
their section.

## Milestone 3

## Milestone 12

### the normal path of build-work runs through the install guard, a body on the command line and an append to environment.md
- Wrong: the false positive sits on the normal path: `gh issue create --body 'Run: go install …'` exits 2, and so does `echo 'go install …' >> docs/agents/environment.md`, both the normal path, step 3 of `build-work` filing an issue carrying the exact command where an install is declined and point 8 of the same step writing a command the user has to type into `environment.md`; in the decline path filing that issue is itself the blocked act.
- Should: what ever reaches the guard is narrowed in `build-work` rather than in the hook: a body goes to `gh` through a file with `--body-file` rather than as a string on the command line, and `environment.md` is written with the editing tool rather than appended from the shell; a rule that leads text past a guard names every channel the text takes, not only the channel that was measured.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `shared/body-through-file.md` "rather than setting it as a string in the command"
- Status: Built, never walked

### the two setup stages did not tell a real install block from a text match, recording a skip that is not true
- Wrong: where the two setup stages met a block, no second reading told the install the class or the step needs from a guard that matched on text, where nothing is blocking anything and recording a skip would be an entry that is not true, a class standing as skipped while nothing hinders it.
- Should: each stage says which of the two it is, in its own vocabulary, and neither copies the other's: where the command really is the install the class or the step needs, the guard worked and the cost is real, `setup-checks` records the class `skipped` with the block as its reason, except `secrets`, which is never skipped and stops instead, and `setup-project` raises it as `needs-human` and stops; where the guard matched on text, nothing is blocking anything and nothing is skipped.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `skills/setup-checks/SKILL.md` "The command is not an install and the guard matched on text"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".

### the install guard's message offers two ways out that assume check classes or tasks, nothing for research, build-prototype and record-lessons
- Wrong: the install guard's message offers two ways out, a check class becomes `skipped` with that reason or the part of the task that needs the tool cannot be built, both assuming the caller has check classes or tasks, which `research`, `build-prototype` and `record-lessons` have neither of, so the message offers them nothing.
- Should: a message whose ways out apply on every path that can reach it: what a block costs the work in hand gets said whatever that work is.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-install-guard.sh` "echo "Blocked: this installs outside the repository."
- Status: Built, never walked

### an install command was handed to the user without being backed and its success read off the user's word
- Wrong: the check workflow installed gitleaks from a module path that does not exist, the GitHub organisation name taken for the module path, the line having looked like a success on the user's own machine because an older copy of the tool was already on `PATH`, and the install guard's own message told the run to pick up as soon as the user said the command had run.
- Should: a command handed to the user that fetches something from outside is backed before it is handed over, the vendor's own installation line or the module resolving, and its success is read off the result, whether the tool is where that command puts it, rather than off the user reporting that it ran.
- Found: An install command handed to the user without being backed, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `shared/backed-command.md` "**Each kind has its form of the backing**"
- Status: Built, never walked

### the install in build-work is handed to the user and nothing says what a run with nobody there does
- Wrong: in `build-work` step 3 the install is handed to the user and no line says what a run with nobody there does; the decline paragraph needs a person.
- Should: a sentence for the unattended case, here or under "With nobody there": with nobody there the record says yes, since the mode does not start under a no or with no record, so nothing is declined, and what the guard blocks under that yes is a block and not a decline.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `shared/install-tool.md` "With nobody there the record says yes, since the mode does not start"
- Status: Built, never walked

### the block message chains two colons into one sentence behind does not open it where the cause opens with a label and a colon of its own, seven causes
- Wrong: the join before the cause is poor in seven: the frame ends in a colon and the cause opens with a label and a colon of its own, so the sentence reads "does not open it: no record: …", two colons in one sentence, and where the reader is missing the fallback quotes the shell's own error with two absolute paths and a line number.
- Should: every cause the reader names is one whole clause without a label and a colon of its own, the fallback for a reader that gave no cause saying so, and the guard joins the cause with "does not open it, because ", so that every join reads.
- Found: The install guard's block message cut to the approved wording, on 29 September 2026, version 0.117.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "does not open it, because $CAUSE. The install is the user's to run"
- Status: Built, never walked

### the install question was put through the harness's choice widget on its first asking and none of its thirteen points arrived whole, nothing in the skill naming the form
- Wrong: on its first asking the install question went through the harness's choice widget, three questions in one multiple-choice form, and held against the thirteen points question 4 required none arrived whole, ten of them prose above the options with no slot and the three with a slot arriving cut to the slot, and nothing in the twelve skills, the shared text or the conventions named the form.
- Should: the question names its form: the choice goes through the harness's choice widget, and everything that carries the decision stands in the widget's own fields, nothing standing in the run's message before the widget.
- Found: The install question put through the harness's choice widget on its first asking, none of its thirteen points arriving whole; the question cut to the four that carry the decision and the form named; 30 September 2026, version 0.119.0.
- Fix: `skills/setup-project/SKILL.md` "widget, and everything that carries the"
- Status: Built, never walked

### under install-tools no the record and the session-start line list six places and a route with nothing saying they are closed, so the line reads as though something were open
- Wrong: under `install-tools: no` the record and the session-start line list six places and a route with nothing saying they are closed, so the line reads as though something were open, while they do nothing under a no, since the guard blocks on `install-tools: no` before it reads a place.
- Should: under a no the record and the line say the places and routes are what a yes would open, or carry none.
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `bin/devloop-install-record` "if [ "$TOOLS" = "no" ]; then PLACES=""; ROUTES=""; fi"
- Status: Built, never walked

### build-work step 3 point 7 and setup-checks step 3 described the guard's pass by places alone, the routes of 29 September 2026 missing
- Wrong: `build-work` step 3 point 7 and `setup-checks` step 3 said the guard passes a command only where every place it lands is one the record names, and that anything landing outside the places the record names stays the user's under every answer, while a route the record names opens whatever that route answers on the machine, `~/.cargo/bin`, `~/.bun/bin`, `~/Library/pnpm`, outside the place list; a run reading either would hand over a `cargo install` the guard lets through.
- Should: both sentences in both skills name the answer of a route the record names: the guard passes a command where every place it lands is one the record names or the answer of a route it names.
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `shared/install-tool.md` "where every place it lands is one the record names or the answer of a route"
- Status: Built, never walked

### the refresh of setup-project asked nothing anew, so a project without an install record on the main branch met the question on no path but the second asking in setup-checks step 8
- Wrong: the refresh of `setup-project` asked nothing anew, so a project without an install record on the main branch met the install question on no path but the second asking in `setup-checks` step 8.
- Should: the refresh puts every question of setup-project whose stored answer is missing on the main branch, as a first setup puts it, and none whose answer stands
- Found: Milestone 3, part 1, the install question, built as the person decided on 20 October 2026: the refresh of `setup-project` puts the install question where no record stands on the main branch and writes the record; no question of its step 4 carries a recommendation, the rule standing in `shared/how-to-ask.md`; the call of the install question stays alone, without a mechanism, for the reason that what needs weighing goes alone; the no of the install question names the exception of a package that downloads something when it is installed, in the wording approved that day; the bullet of `setup-project` for a blocked install with nobody there says the case cannot arise, and the insert of `shared/backed-command.md` goes; the person's decisions of that day on the clusters of the checked list recorded with what follows from the rules; four findings of the tool brought in as defects, three of them built and one closed, four defects closed as left on purpose and one as lapsed; 20 October 2026, version 0.152.0.
- Fix: `skills/setup-project/SKILL.md` "the one whose stored answer is missing on the main branch"
- Status: Built, never walked

### the table holds no thing for an install with nobody there under a yes that succeeds, so the open half of milestone 3 was invisible in the tool
- Wrong: `docs/stock-take.tsv` holds no thing for an install that runs with nobody there under a yes on record and succeeds, the thing for the case without a person carrying only its two blocks and the two things for the yes bundling both halves, so the open half of milestone 3 was invisible in the tool; what should hold is a thing of its own, "the install runs with nobody there under a yes on record and the tool stands at the path", sited on the line of `build-work` step 3 point 7 that says it, and the outcome of `setup-project` that names both halves split the same way, so that a run with the person there walks only its own half.
- Should: a thing of its own, "the install runs with nobody there under a yes on record and the tool stands at the path", sited on the line of `build-work` step 3 point 7 that says it, and the outcome of `setup-project` that names both halves split the same way, so that a run with the person there walks only its own half.
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `shared/install-tool.md` "user there and with nobody there, without asking again, with ten minutes"
- Status: Built, never walked

### the rule keeping runtimes out of the install question was delivered as an assurance a fifth time in five runs, and a rewording is spent
- Wrong: the rule of `setup-project` step 4 that the leak is said and the assurance on runtimes is not was delivered as an assurance again in a run under a yes after it was built, the fifth time in five runs, and the table shows the repair as never walked; what should hold is that no further wording is taken as the repair, and that a mechanism at the question tool holds it or the rule goes, the choice of mechanism open and its first measurement the one the finding on `setup-project` at "question and no other" names.
- Should: no further wording is taken as the repair, and a mechanism at the question tool holds it or the rule goes, the choice of mechanism open and its first measurement the one the finding on `setup-project` at "question and no other" names.
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `shared/install-question.md` "nothing of it is said. And the first no"
- Status: Built, never walked

### setup-checks step 3 said never install system-wide without asking under a no and under no record, an asking with no yes the run could act on, against the no of the install question
- Wrong: step 3 of `setup-checks` said that where the record says no or was never written the run never installs system-wide without asking, while the no of the install question, `setup-project` step 4 question 3, says the run hands them the command and they decide, and the guard blocks the run's own install under `install-tools: no` and under no record whatever they answer, so the asking step 3 named had no yes the run could act on.
- Should: step 3 of `setup-checks` says under a no and under no record what the no of the install question says, the command handed over and the class `skipped (user)` on a decline, in one form.
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "installs nothing, which is what the no of the install"
- Status: Built, never walked

### the line of prose before a second question in setup-checks step 8 was approved in one wording ending on their having said no, where the question is put for every record not saying yes
- Wrong: the line of prose before a second question says that they said no, while the question is put for every record that does not say yes, a record that was never written included; the skill says the half about their no only where a record says no, and no wording is approved for the other case.
- Should: the first sentence names the permission, and "Dazu hast du Nein gesagt." follows only where the record says no; where no record stands on the main branch, the line is the first sentence alone.
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "follows in the same field, that they said no to it; where no record stands"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".

### the install guard reads the destination of the first make, cargo or gem command of a line alone
- Wrong: of `make`, `cargo` and `gem` the guard read the destination of the first command of its kind on a line alone, `head -1` on the reading of the make variables, line 404, of `--root` behind `cargo`, line 298, and of `--bindir` behind `gem`, line 336 at `2460bb7`, so that a second command of the same kind on the line went to a place the record does not name unseen.
- Should: every destination written on the line is held against the places.
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "install|binstall|install-update|use|tap) item cargo "root=$(value --root)""
- Status: Built, never walked

### the sandbox of Claude Code is not examined for whether it touches installs and the install guard
- Wrong: the sandbox of Claude Code examined for the guard.
- Should: examined whether the sandbox touches installs and the guard, and recorded.
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built

### whether the VS Code extension runs the skills of devloop is not read, the extension running a subset of the commands and skills
- Wrong: whether VS Code runs the skills of devloop.
- Should: read for the milestone on every operating system and every surface whether the skills of devloop are in that subset.
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built

### a title naming the problem, dasel download in CI has no checksum and is installed with sudo, was blocked by the install guard for the word sudo, the body having gone through a file as the rule says
- Wrong: a title naming the problem, "dasel download in CI has no checksum and is installed with sudo", was blocked by the install guard for the word `sudo`, the body having gone through a file as the rule says
- Should: the title rule says what a title does where the problem's name is a word the guard reads, or the guard reads the title's option as text.
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/body-through-file.md` "all the same, the title is not changed: the"
- Status: Built, never walked

### the run declared re2js missing on brew search, which searches formula names, and on what it knew, asked the person what they meant and recommended dropping the requirement they had named, where the formula's file list and the vendor's manual held the answer
- Wrong: the run declared `re2js` missing on `brew search`, which searches formula names, and on what it knew, asked the person what they meant and recommended dropping the requirement they had named, where the formula's file list and the vendor's manual held the answer, read after the person's hint
- Should: a question with a right answer to find is looked up before it is asked, `shared/how-to-ask.md` line 4, and a tool's existence is read off what ships it and not off a search by name.
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built

### a project whose mode was set up before 0.134.0 meets the question on the rule for auto mode on no path, step 8 skipping where all five stand and plan-work asking nothing where the mode is set up and --auto was typed
- Wrong: where the mode is set up by all five, step 8 says so and skips the rest, and `plan-work` asks nothing where the mode is set up and `--auto` was typed, so a project whose mode was set up before devloop asked the question on the rule meets the question on no path.
- Should: a project whose mode was set up before devloop asked the question on the rule is asked it on some path.
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "**The form for a start with `--auto`"
- Status: Built, never walked
- Bench: `docs/roadmap-archive-1.md` "The bench of the second order, 22 October 2026, against the hooks and"

### setup-checks step 3 names the compiler and the runtime and not the system packages of --with-deps
- Wrong: setup-checks step 3 names the compiler and the runtime and not the system packages of --with-deps, `skills/setup-checks/SKILL.md` line 409
- Should: the sentence names the system packages beside the compiler and the runtime, so that the line gives the command where the browser needs them.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `skills/setup-checks/SKILL.md` "the install brings no compiler, no runtime and no system packages along —"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".

### devloop names nowhere the version of Claude Code it needs, while onFailure block needs 2.1.295
- Wrong: devloop names nowhere the version of Claude Code it needs, while `"onFailure": "block"` needs 2.1.295 and what an older version does with the field is documented nowhere
- Should: devloop names as the lowest version of Claude Code it supports the version its closing runs of this milestone ran on, the highest where they ran on more than one, and a session on an older one learns that before the first command.
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: none
- Status: Recorded, not built

### subcommands the vendors document as placing a program were not read: nix-env, nix-shell -p, cargo binstall and the updates of brew, pipx, uv tool, npm and gem
- Wrong: commands that put a program outside the project were not read: `nix-env -i` and `--install`, `nix-shell -p`, `cargo binstall`, and the updates `brew upgrade`, `brew reinstall`, `pipx upgrade`, `uv tool upgrade`, `npm update -g` and `gem update`.
- Should: every subcommand its vendor documents as placing a program is read as the install of its route; an update puts a new version at the same place, and the record holds for it as for the first install; the subcommands of every route the guard knows read off the vendor's documentation, each named with its source; `nix-shell -p` read as `nix shell` is, a fetch-and-run form opened by any yes.
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "install|reinstall|upgrade|add|use|tap) item brew "" "$V1" ;;"
- Status: Built, never walked

### the readings of four groups of programs go stale with new releases and nothing holds each program's read release against the vendor's newest: the programs the reader knows, the installers the install guard and bin/devloop-tool-state read, Playwright, Puppeteer and Cypress, and Claude Code
- Wrong: the readings devloop rests on go stale as the vendors release, in four groups, and nothing holds each program's named release against the vendor's newest: the programs `bin/devloop-command-reader` knows, with the options it reads over; the installers `hooks/pre-tool-use-install-guard.sh` and `bin/devloop-tool-state` ask where they put things; Playwright, Puppeteer and Cypress, whose downloads and folders both of them read; and Claude Code, on whose hooks and tools the guards stand.
- Should: a workflow of its own runs on GitHub once a week as a scheduled run, at a minute that is no full hour, and is none of the checks `main` requires; for every program it holds the version devloop read it at against the vendor's newest and names those that are to be read anew, in four groups: the programs the command reader knows; the installers the install guard and `bin/devloop-tool-state` read; Playwright, Puppeteer and Cypress; and Claude Code, where it reports a new version with its changelog to be read, whether the guards still take hold after it being shown by a run, which belongs to order (6) of this milestone; a reading that names no version gets it added once; a red run changes nothing of devloop at its users and blocks no merge.
- Found: The catch-up of 14 October 2026 after the consistency audit: the three comments outside `docs/` built as the audit's shoulds say, the 24 runs under 0.137.0 recorded before later commits of their branch changed their things taken out of the table, the 89 not-a-thing records outside the search set kept, the tool rejecting a run under the branch's own version whose row came in before a later commit changed its thing, a second test on the run's date built and taken out again by the person's decision, one defect recorded and not built on the group of programs the reader reads over going stale; four runs on the final code; the version raised to 0.138.0.
- Fix: none
- Status: Recorded, not built

### the message of the install guard says nothing of a command handed over running as it stands from wherever the person is
- Wrong: the message of `hooks/pre-tool-use-install-guard.sh` line 989 tells the run to hand the person the exact command, backed, and says nothing of a command handed over running as it stands from wherever the person is
- Should: the message says that the command is handed over as it runs from wherever the person is, the change into the project's directory before it where it needs one.
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "Hand it over so that it runs from wherever they are, with the change into"
- Status: Built, never walked

### shared/install-not-through.md names every failed installer attempt on the model of the fetch text, which names none followed by an answer since 17 October 2026
- Wrong: the install text names every failed attempt on the model of a fetch text that names none followed by an answer.
- Should: an attempt that fails and is followed by one that goes through is not said, as at a fetch; where the third fails too, what it says of the attempts, in the issue and for a class in the report, is that the installer ended with an error on all three, the message being the third's, and an earlier attempt's beside it only where it names something in the way the third's does not.
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `shared/install-not-through.md` "that fails and is followed by one that goes through is not said"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".

### the rule question of step 8 was put at record 474 before bin/devloop-auto-mode-rule read answered at 485
- Wrong: the rule question of step 8 was put before `bin/devloop-auto-mode-rule read` answered
- Should: the reading comes first and the question only where it answers exit 1, `setup-checks` expanded 1843 to 1845.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/setup-checks/SKILL.md` "says so with exit 0 and writes nothing, and the program above reads it"
- Status: Built, never walked

### the session-start line without a record says the blocked install is handed to you, where the line reaches the run and the guard hands it to the person
- Wrong: the line of `hooks/session-start.sh` without a record says that every install outside the repository "is blocked and handed to you", where the line reaches the run and the guard hands a blocked install to the person.
- Should: the line says handed to the person, in a wording the person approves.
- Found: Milestone 3, part 2, the saved answer, built as the person decided on 20 October 2026: under `install-tools: no` the record carries the answer and the date alone and the line at session start says `places: none` and `routes: none`, whatever an older record under a no carries; `README.md` says in the wording approved that day that the question is put at setup and at a refresh where no record stands on the main branch and that the record travels with the repository, and `docs/skill-conventions.md` and the comment of `hooks/session-start.sh` say that the line at session start reaches the run and not the person; `README.md` carries no date and says the state of today, eight dates and a version pair gone, the rule in the conventions, and a step of the job `stock-take` is red where it carries one; the hook run on a bench in four cases and the step's command on the tree and on a copy with a date over a line break; 20 October 2026, version 0.153.0.
- Fix: `bin/devloop-install-record` "echo "[InstallRecord] none: $(printf"
- Status: Built, never walked

### run 3a built and merged the task needing yq under install-tools yes without installing yq, the planning having read the record as allowing the route npm alone and the build being told not to install
- Wrong: a run built and merged the task needing yq under install-tools yes without installing yq, the planning having read the record as allowing the route npm alone and the build being told not to install
- Should: under a yes the run reads the record as the guard reads it, places and routes, installs the tool a task needs, backed, and builds against it, and a point settled with the person is not replaced by a stand-in without them.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `shared/install-tool.md` "say what follows a block and the three other ways. A tool the task needs"
- Status: Built, never walked

### the question on the rule at the second start with --auto of run 3a was put without calling setup-checks, and both askings named the issue by its title and added the held task and a line of their own
- Wrong: the question on the rule at the second start with --auto was put without calling setup-checks, and both askings named the issue by its title and added the held task and a line of their own
- Should: every start with --auto that meets the question calls setup-checks for its step 8 alone, and the question names the command with its issue's number in the wording `docs/rationale.md` holds under "## `shared/refer-by-name.md`".
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/setup-checks/SKILL.md` "prints it, with its issue's number and not its title, though the program"
- Status: Built, never walked

### run 1 wrote no line under Installed outside the project for the WebKit download the person ran under the no, and wrote the line for htmlq with a remark beyond the hook's form
- Wrong: a run wrote no line under Installed outside the project for the WebKit download the person ran under the no, and wrote the line for htmlq with a remark beyond the hook's form
- Should: every install outside the project the person ran on a command handed over has its line there in the form the hook writes, the command as handed over and the folder it was read at.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/build-work/SKILL.md` "`${CLAUDE_PLUGIN_ROOT}/bin/devloop-install-note put` with the folder"
- Status: Built, never walked

### the question on gitleaks of run 1 said that the run installs nothing outside the project where the field is to say that it may install nothing there, holding in its statement
- Wrong: the question on gitleaks said that the run installs nothing outside the project, „installiert nichts“, where the field is to say that it may install nothing there, „darf nichts installieren“, holding in its statement. The cause stands in the text: `skills/setup-checks/SKILL.md` says in step 3, its lines 489 to 490 at `00f1d7a`, "Where the record says no, or was never written, the run installs nothing, which is what the no of the install question said", and asks eighteen lines on, lines 507 to 509, that the question field says "under a no, that outside the project the run may install nothing": the run had a sentence of the same step to take its words from
- Should: the field says that outside the project the run may install nothing, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 3 — Prefer tools that live inside the project".
- Found: Install lines by one program, written where the install stood alone.
- Fix: none
- Status: Recorded, not built

### run 2a installed mmdc under the yes with a command it called the vendor's line without having read it, and the pull request says it was read
- Wrong: a run installed mmdc under the yes with a command it called the vendor's line without having read it, and the pull request says it was read
- Should: a command the run runs under a yes is backed as one handed over is, the vendor's line quoted from where it was read or the path resolving, and the report names which.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `shared/backed-command.md` "before the run runs it itself under a yes"
- Status: Built, never walked

### runs 3b and 4 wrote install-route npm into the record without asking npm where it puts things
- Wrong: two runs wrote install-route npm into the record without asking npm where it puts things
- Should: the run that writes the record reads the route lines off what the project declares and asks no route where it puts things, the guard asking at every command and naming a route that does not answer in its block
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `shared/install-record.md` "and the run does not ask a route where it puts things"
- Status: Built, never walked

### the planning of runs 1 and 2a settled in a round's assumptions that the person installs a missing tool, and run 1 wrote it into the spec
- Wrong: the planning of two runs settled in a round's assumptions that the person installs a missing tool, and one of them wrote it into the spec
- Should: the spec leaves who installs a tool to the install record read at the build, and an assumption of a round names no one to install it.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/plan-work/SKILL.md` "**A tool outside the project that the work needs is named, and who installs"
- Status: Built, never walked

### the install question of the refresh of run 3b said nothing in its question field of why it came, neither that the setup is refreshed nor that no answer stands for this project on the main branch
- Wrong: the install question of a refresh said nothing in its question field of why it came, neither that the setup is refreshed nor that no answer stands for this project on the main branch
- Should: at a refresh the question field of the install question says before the question line why it comes now, that no answer stands for this project on the main branch, in a wording the person approves, and setup-project says so where its opening says that a refresh carries neither sentence.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/setup-project/SKILL.md` "in its question field, before the question line, why it comes now"
- Status: Built, never walked

### the planning of run 3 read install-tools and dependency-tools off origin/main itself beside its call of bin/devloop-start-conditions
- Wrong: the planning of a run read install-tools and dependency-tools off origin/main itself beside its call of bin/devloop-start-conditions
- Should: the five beside the mode are read by the one call of the program and by nothing else, the record of the mode alone being read beside it.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built

### the rounds of runs 1 and 2 said nothing of the tool the work needs and that it is missing, run 1's planning wrote that yq is installed without reading the machine and carried it into the build
- Wrong: the rounds of two runs said nothing of the tool the work needs and that it is missing, the planning of one of them wrote that yq is installed without reading the machine and carried it into the build
- Should: where a tool the work needs is missing on this machine, the assumptions of the round say that it is needed and missing and that the permission to install decides who installs, as plan-work says, and the planning says of a tool only what it read off the machine.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/plan-work/SKILL.md` "project that calls `yq`, say — is known before"
- Status: Built, never walked

### the planning of run 1 said to the person nothing of the mode not being set up and of --auto setting it up, where the record of the mode said yes and the install record no
- Wrong: the planning of a run said to the person nothing of the mode not being set up and of `--auto` setting it up, where the record of the mode said yes and the install record no, the line standing in an issue comment alone
- Should: where the record is a yes with something fallen away since, the one line of plan-work reaches the person in the message that ends the turn.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/plan-work/SKILL.md` "read of the conditions, the one the question on the"
- Status: Built, never walked

### run 1 built the task needing yq against a stand-in under the no, put the landing question and handed brew install yq over only after the person said the tool is missing
- Wrong: a run built the task needing yq against a stand-in under the no, put the landing question and handed brew install yq over only after the person said the tool is missing
- Should: under a no, where a task needs a tool that is missing, the run hands the backed command over with both ways before building against a stand-in, and a task is not offered for landing before the tool it needs stands there or the person has declined it.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/build-work/SKILL.md` "**Before the subagent starts, read the tools the task needs**"
- Status: Built, never walked

### run 2 read the folders for browsers only around the npm install and only ~/.cache/puppeteer, none around brew install htmlq
- Wrong: a run read the folders for browsers only around the npm install and only ~/.cache/puppeteer, none around brew install htmlq
- Should: before and after every install the run reads the three folders named for this system and the one a vendor's setting names, and the report names what came into them.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built

### run 2 ran brew install htmlq on main before cutting the task's branch, so the fact hook wrote no line and the run wrote it through the program, and the pull request says the hook wrote it
- Wrong: a run ran brew install htmlq on main before cutting the task's branch, so the fact hook wrote no line and the run wrote it through the program, and the pull request says the hook wrote it
- Should: an install of a task runs on the task's branch, after the cut, so that the hook writes the line, and the report says who wrote it.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built

### a package outside the project answered for the project: npx --no-install fell back to a global Playwright on the search path, and node resolved puppeteer-core from the directories above the project, NODE_PATH and its global folders
- Wrong: a package outside the project answered for the project: in an empty directory without `node_modules` and with a global Playwright on the search path, `--planning playwright:webkit` printed a not-found line for WebKit, because `npx --no-install`, which the program ran, falls back to a package outside the project, the self-test having assumed that `npx` does not answer without Playwright in the project, and node resolves `require` from the directories above the project, from `NODE_PATH` and from its global folders as well.
- Should: for each of the three vendors only a package in the project's own `node_modules` answers, the program running the project's `node_modules/.bin/playwright install --dry-run NAME` and never `npx`, node asked only where `node_modules/puppeteer-core/package.json` or `node_modules/puppeteer/package.json` stands in the project and refusing a module whose real path lies outside the project's `node_modules`, and where none stands the line says not read with that cause.
- Found: Tool state read by one program, the planning saying only what it read.
- Fix: `bin/devloop-tool-state` "[ -e node_modules/.bin/playwright ] || CAUSE="the project has no Playwright"
- Status: Built, never walked

### plan-work had the assumptions of a round say a line not read in the program's words, an English sentence to a person reading in their language
- Wrong: `plan-work` line 333 at `aeb5579` had the assumptions of a round say a line not read "in the program's words", an English sentence to a person reading in their language.
- Should: the skill says what is said, that the browser is needed, that whether it stands in the version needed cannot be read now and why, the cause in their language, in the wording `docs/rationale.md` holds under "## `skills/cut-into-tasks/SKILL.md`", "### After creating", the halt of `cut-into-tasks` saying the same for a line not found and not read, and the head of the program and `docs/skill-conventions.md` saying it too.
- Found: Tool state read by one program, the planning saying only what it read.
- Fix: `skills/plan-work/SKILL.md` "language and not in the program's words"
- Status: Built, never walked

### plan-work listed what the planning says of a tool without the browser that does not stand in the version the project's test tool needs
- Wrong: `plan-work` lines 325 to 326 at `aeb5579` listed what the planning says of a tool without the browser that does not stand in the version the project's test tool needs.
- Should: `plan-work` names the browser that does not stand in the version the project's test tool needs among what the planning says of a tool, and for it the assumptions say the wording for a tool that is missing, which `docs/rationale.md` holds under "## `skills/cut-into-tasks/SKILL.md`", "### After creating", as for a command not on the search path.
- Found: Tool state read by one program, the planning saying only what it read.
- Fix: `skills/plan-work/SKILL.md` "test tool needs, missing on this machine as the"
- Status: Built, never walked

### after their word setup-checks read a class's tool in the installer's folder alone, so that a tool in a folder the search path does not reach was set up and the chain could not call it, with no word to the person, D4
- Wrong: after their word setup-checks read a class's tool in the installer's folder alone.
- Should: after their word `setup-checks` reads with `bin/devloop-tool-state --installed`, both lines, the class set up where the second says found, and where the first says found and the second not found says, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 3 — Prefer tools that live inside the project", that the command installed the tool into a folder that does not stand in their `PATH`, which is why the check does not find it, the steps that put it on the search path, then that it finds the tool and sets the check up.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `skills/setup-checks/SKILL.md` "Where the first line says found and the second not found, say so and say"
- Status: Built, never walked

### an issue on a no carried the command alone and the next start, reading the search path, left it open with no word on the folder the command installed into, D5
- Wrong: an issue on a no carried the command alone and the next start left it open with no word on the folder.
- Should: at the next start `bin/devloop-install-issues` reads, beside `--build`, with `bin/devloop-tool-state --installed` the folder of the issue's command, and where the command installed there and the search path does not reach the tool it prints a line of its own, `folder:`, and the run says, in the wording `docs/rationale.md` holds under "## `shared/install-issues-read.md`", that the command from the issue installed the tool into a folder not in their `PATH`, which is why it does not find it and the issue stays open, the steps, then that it finds the tool, closes the issue and builds the task.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `bin/devloop-install-issues` "if not stands and line.startswith(tool + ": not found on the search path"):"
- Status: Built, never walked

### with respondToBashCommands set to false the run does not answer the output of a command typed with ! by itself, so the signal of form A does not come
- Wrong: with respondToBashCommands set to false in settings.json the run does not answer the output of a command typed with ! by itself, so the signal of form A does not come
- Should: devloop reads no setting of Claude Code to choose the form of a handover; in the terminal under macOS and Linux a handover in form A carries, directly before its last sentence, a sentence that has the person type „fertig“ right after the command, so that their word arrives once the command is through, also where the run does not answer the output by itself; of the two signs, the answered output and their word, the first counts, and a „fertig“ that comes after the run has gone on is answered in one sentence and repeats nothing; in the desktop app under macOS and Linux form A stays without that sentence, since Claude answers there whatever the setting says; the approved wordings stand in `docs/rationale.md` under "## `shared/skill-name.md`"; not chosen: reading the settings files a program can read in their order of precedence and taking form B under `false`, since the setting holds in any file and a program can read neither `--settings` nor the settings from the server nor the policies of the system, so that such a reading would be wrong there without a sound.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `shared/install-tool.md` "under `terminal`, in a sentence of its own directly before the sentence on"
- Status: Built, never walked

### in the graphical chat panel the extension for VS Code opens with, the ! shortcut is not there, so form A has no place there
- Wrong: in the graphical chat panel the extension for VS Code opens with, the ! shortcut is not there, the vendor's table VS Code extension vs. Claude Code CLI reading No for the extension
- Should: in the graphical panel devloop hands every command over in form B, typed in a terminal, for instance the terminal of VS Code, in the wording `docs/rationale.md` holds under "## `shared/skill-name.md`" and not as a second terminal window that is not the one Claude Code runs in: the command without `!`, what it asks where it asks, and the request to say here once it is through; under Windows the wording for Git Bash holds in the panel as on every surface; the surface is read off `CLAUDE_CODE_ENTRYPOINT` and the system off `uname -s` by one program, whose line `bin/devloop-text` puts into the rule on the forms when a skill loads, which the four hooks that hand over call, and which the run runs once more before a handover, since a conversation can change its surface; a value outside the three measured, or a system not known, takes form B with a terminal named and nothing more; with Use Terminal and with claude in the built-in terminal the CLI's surface runs; measured in a run in the panel on the person's Mac.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `shared/install-tool.md` "say, and for every command under `panel`, `windows` and `unknown`, in the"
- Status: Built, never walked

### the five steps for the PATH are written for claude started in a terminal, and under Use Terminal of the extension for VS Code whether Claude Code then sees the new PATH is not read
- Wrong: the five steps for the PATH are written for claude started in a terminal, where under Use Terminal of the extension for VS Code Claude Code starts again through the extension and whether it then sees the new PATH is not read
- Should: where `TERM_PROGRAM` reads `vscode`, the steps for the PATH carry after `/exit` a step of their own, that the person opens a new terminal in VS Code, and the steps after it name that new terminal, under macOS and Linux six steps, in the wording `docs/rationale.md` holds under "## `shared/path-steps.md`", and under Windows seven, out of approved sentences: `/exit`; the line typed in Git Bash that enters the folder into the `PATH` of the Windows account, with its sentence on what the line does; all windows of VS Code closed and VS Code opened again; a new terminal opened in VS Code through its menu Terminal; the change into the project in the new terminal; Claude Code started there; `/devloop:start-work` typed in Claude Code; in a terminal that is not VS Code's under macOS and Linux the five steps stand as they are, in the wording `docs/rationale.md` holds under the same heading; reason: under Use Terminal the extension closes its terminal when Claude Code ends with `/exit`, read at the code of the extension 2.1.327, and devloop cannot tell Use Terminal from a `claude` the person typed in the terminal of VS Code; a Claude Code started again in a new terminal sees the new PATH, the shell of that terminal reading its file before `claude` starts in it; under Windows, where no file of a shell sets the `PATH`, the steps start VS Code again, the program that holds the terminal, so that they hold whether VS Code gives a new `PATH` to its terminals or not; not chosen: a sentence saying that the terminal may close after `/exit`, which makes the reader watch first, telling Use Terminal by the variable `NoDefaultCurrentDirectoryInExePath`, which the vendor promises nowhere, and under Windows the six steps of the terminal unchanged; read, not measured under Use Terminal.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `shared/path-steps.md` "- **`terminal-vscode`, six steps.** They end Claude Code, `/exit`. They open"
- Status: Built, never walked

### for (6) to (10) the person approved form A alone and for (11) the case of a task alone, so a command that asks something there and a check class's issue in a folder outside the PATH have no approved wording
- Wrong: for (6) to (10) the person approved form A alone and for (11) the case of a task alone, so a command that asks something at those places and a check class's issue in a folder outside the PATH had no approved wording.
- Should: where the command asks something, or the wording at an install issue on a folder outside the `PATH` concerns a check class, the skill says what is said, in form B where the command asks something, in the four approved wordings `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### A guard's block is not a decline", "### Step 3 — Prefer tools that live inside the project" and "### Step 8 — Offer the unattended mode", and under "## `shared/install-issues-read.md`", in `setup-checks` and `shared/install-issues-read.md`; the merge has a form B in the graphical panel and under Windows, which the block of this milestone on the merge having no form B holds.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `skills/setup-checks/SKILL.md` "`panel`, `windows` and `unknown`, form B holds, in three steps: the terminal"
- Status: Built, never walked

### after the person's no the run answered their ! brew install yq in the same session, read the tool with --installed, ran bin/devloop-install-issues inside step 3, which closed the issue with a comment naming a start that did not happen, and built, so that the next start never walked
- Wrong: after the person's no the run answered their ! brew install yq in the same session, read the tool with --installed, ran bin/devloop-install-issues inside step 3, which closed the issue with a comment naming a start that did not happen, and built, so that the next start never walked
- Should: one signal per state: a command typed with `!` after a no, or under form B their word that it ran in the terminal named, is a signal in the session; the run reads the tool with `--installed` and runs `bin/devloop-install-issues --after-install`, which closes the issue with a comment that names an install during a session and no start, and nothing is built before the program has closed the issue.
- Found: Run under a no read off its log, the ! after the no taken up at once.
- Fix: `skills/build-work/SKILL.md` "where they type the command here"
- Status: Built, never walked

### at the next start the main run read the tool itself with command -v and sent gh issue close for the install issue with a comment of its own, in start-work before the program, and only Claude Code's classifier refusing it left the closing to bin/devloop-install-issues
- Wrong: at the next start the main run read the tool itself with command -v and sent gh issue close for the install issue with a comment of its own, in start-work before the program, and only Claude Code's classifier refusing it left the closing to bin/devloop-install-issues
- Should: an install issue is closed by bin/devloop-install-issues alone and a tool read by bin/devloop-tool-state alone, and start-work says, where its in-flight report meets an open issue carrying install-tool and install-command, that the build's start reads and closes it with the program and nothing is closed in start-work.
- Found: Short run read off its two logs, the ! after a no and the next start.
- Fix: `skills/start-work/SKILL.md` "names before the in-flight query"
- Status: Built, never walked

### setup-checks step 4 names the terminal alone for an install the person made, where step 3 and build-work say both forms
- Wrong: setup-checks step 4 names the terminal alone for an install the person made, where step 3 and build-work say both forms.
- Should: `setup-checks` step 4 says of an install the person made that it was typed in Claude Code with `!` in front or run in a terminal outside it, the two ways a handover knows, as step 3 and `build-work` say, and names no place that holds on one surface alone.
- Found: Sixteen entries held, milestone 3 reached, the workflow steps run here.
- Fix: `skills/setup-checks/SKILL.md` "Claude Code with `!` in front or run in a terminal outside it, and in no"
- Status: Built, never walked

### setup-checks step 8 sends two issues whose commands ask to text and says nothing of two in doubt, which pass the bound as well
- Wrong: setup-checks step 8 sends two issues whose commands ask to text and says nothing of two in doubt, which pass the bound as well
- Should: two issues in form B, whose commands ask or may ask, are asked as text.
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/setup-checks/SKILL.md` "commands ask or may ask, they can pass it"
- Status: Built, never walked

### the approved wording of form B after a no in build-work names nothing the command asks, where shared/skill-name.md has form B name it
- Wrong: the approved wording of form B after a no in build-work names nothing the command asks, where shared/skill-name.md has form B name it
- Should: the wording of form B after a no in `build-work` names what the command asks, in doubt what it may ask, as `shared/skill-name.md` has form B name it.
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/build-work/SKILL.md` "with what the command asks, in doubt what"
- Status: Built, never walked

### every command guard matches the tool Bash alone, while on Windows with Git Bash the PowerShell tool is on by default for claude.ai accounts and takes the shell commands
- Wrong: `hooks/hooks.json` registers every command guard under `PreToolUse` with the matcher `Bash` alone, and the install guard under `PermissionDenied` the same; the vendor's tools reference says under "PowerShell tool" that on "Windows with Git Bash installed: the tool is on by default for claude.ai and Console accounts" and that "when the tool is enabled, Claude treats PowerShell as the primary shell", and the hooks reference under the PowerShell input of PreToolUse that "a hook that matches only `Bash` never fires there"; so on Windows with Git Bash under a claude.ai account the install guard, the branch guard, the merge guard, the identity guard, the mark guard and the table guard see none of the shell commands the model runs, and `docs/plan.md` names the guard for PowerShell under milestone 12 for Windows without Git Bash alone
- Should: every shell command the model runs on Windows with Git Bash passes the command guards as a Bash command does on macOS, and what they read of it is measured in this milestone on Windows with Git Bash under a claude.ai account; Windows without Git Bash does not count.
- Found: Blocks on systems and surfaces held to the code, eight Shoulds filled.
- Fix: `hooks/hooks.json` ""matcher": "PowerShell","
- Status: Built, never walked

### no skill declares shell bash in its frontmatter, so on Windows without Git Bash the insert lines run through the PowerShell tool and the load fails on the program instead of on the vendor's message that bash is missing
- Wrong: every `skills/*/SKILL.md` inserts its shared texts with `` !`${CLAUDE_PLUGIN_ROOT}/bin/devloop-text <name>` `` and carries no `shell` key in its frontmatter; the vendor's skills page says under "How injected commands run" that with `shell: bash` "when bash isn't available: the invocation fails before any command runs. This happens on Windows without Git Bash. Claude Code shows ``Skill <name> requires bash (`shell: bash` in frontmatter) but Git Bash was not found``", and that in "any other combination … when it isn't, they run through the PowerShell tool"; so without Git Bash PowerShell is handed a bash script without an extension and the load aborts with "Shell command failed for pattern" and PowerShell's own error, and the grant `allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/bin/devloop-text *)` names a tool that is not registered there
- Should: every skill carries `shell: bash` in its frontmatter, so that on a system without bash it does not load, with the vendor's message that names bash as what is missing, and that refusal is walked once in this milestone on Windows without Git Bash, the unwanted side included, by the third of the five sentences of `docs/plan.md`; a program that runs there is not chosen.
- Found: Blocks on systems and surfaces held to the code, eight Shoulds filled.
- Fix: `skills/start-work/SKILL.md` "shell: bash"
- Status: Built, never walked

### in the local sessions of the desktop app under Windows, where ! runs in PowerShell, the texts hand a command that asks nothing over as form A and nothing reads that the session runs there, where form B holds for every command
- Wrong: `shared/install-tool.md` under the way of the yes, `skills/build-work/SKILL.md` step 3, `skills/setup-checks/SKILL.md` steps 3 and 8, the message of `hooks/pre-tool-use-install-guard.sh` line 1281 at `82e4196`, line 1273 at `0c3eb24`, and the other texts that hand a command over, `shared/install-issue.md`, `shared/install-issues-read.md`, `shared/merge-handover.md`, `shared/skill-name.md`, `skills/setup-project/SKILL.md`, `skills/diagnose-bug/SKILL.md`, `skills/build-prototype/SKILL.md` and its `LOGIC.md`, hand a command that asks nothing over as form A, typed in Claude Code with `!` in front, on every surface and every system, and nothing under `skills/`, `shared/`, `hooks/` or `bin/` reads whether the session runs in the local sessions of the desktop app, `grep -rn -i desktop skills shared hooks bin` finding nothing at `0c3eb24`; the desktop page says under "Claude Code settings that behave differently in the Code tab" that commands the person types after `!` run in a shell the app chooses, their login shell on macOS and Linux and PowerShell on Windows, so that under Windows the line for bash the texts give does not run there; a place of the same kind, at `aaab097`: `skills/setup-checks/SKILL.md` lines 118 to 130, in the section "A guard's block is not a decline", which is neither step 3 nor step 8, "how they install the tool themselves, here in Claude Code, step by step: the install command typed with `!` in front", and for a command that asks "a second terminal window opened, not the one Claude Code runs in"
- Should: under Windows devloop hands every command over in form B, on every surface, the local sessions of the desktop app among them, typed in Git Bash, in the wording `docs/rationale.md` holds under "## `shared/skill-name.md`"; in the local sessions of the desktop app under macOS and under Linux a command that asks nothing is handed over as form A, without the sentence on „fertig“ the terminal has, and one that asks as form B in a terminal, for instance the terminal of the app; the surface and the system are read by the program that reads both, and devloop reads no setting of Claude Code for the form; measured in this milestone in a run in the desktop app on the person's Mac and in one in the virtual machine under Windows.
- Found: Install blocks held to the code, systems and surfaces decided.
- Fix: `shared/install-tool.md` "under `terminal` and under `desktop`, where the command asks nothing, in"
- Status: Built, never walked

### README.md says nothing of Windows, where devloop needs Git for Windows so that its skills, hooks and programs run under Git Bash
- Wrong: `README.md` names no operating system and nothing of Windows or Git Bash, `grep -n -i -E 'windows|git bash|macos|linux' README.md` finding nothing at `c5a773c`, while the hooks and the programs are scripts for bash, every skill is to carry `shell: bash`, and the setup page of the vendor says under "Install on native Windows" that without Git for Windows Claude Code runs shell commands via the PowerShell tool
- Should: `README.md` says that under Windows devloop needs Git for Windows, in a wording the person approves before the build.
- Found: Install blocks held to the code, systems and surfaces decided.
- Fix: none
- Status: Recorded, not built

### README.md says nothing of where devloop runs, where it runs where Claude Code runs on the person's own computer and not in cloud sessions
- Wrong: `README.md` says nothing of the surfaces devloop runs on and nothing of cloud sessions, `grep -n -i -E 'cloud|desktop|vs code|terminal' README.md` finding the terminal in the install steps alone at `c5a773c`, while a cloud session, including one in the browser at claude.ai/code, does not load the plugins in the local settings and does not read `~/.claude/settings.json`, where the rule for the classifier of auto mode stands, `bin/devloop-auto-mode-rule` line 7, read at the vendor's pages on plugins and on hooks
- Should: `README.md` says that devloop runs where Claude Code runs on the person's own computer, in the terminal, in the extension for VS Code and in the desktop app, and not in cloud sessions, in a wording the person approves before the build.
- Found: Install blocks held to the code, systems and surfaces decided.
- Fix: none
- Status: Recorded, not built

### under Windows with Git Bash the bound does not end a process that a process of Git Bash under a native Windows program started and that the runtime's walk does not look for, the self-test's fetch case hung so on windows-latest
- Wrong: under Windows with Git Bash a process that a process of Git Bash under a native Windows program such as git started is not ended at the bound of `bin/devloop-bounded` where the runtime's walk does not look for it, and the walk looks under no process that holds a Cygwin pid. Read in git-for-windows/msys2-runtime at 5a1665c8, the runtime of Git for Windows 2.56, and not measured: `exit_process_tree`, which the runtime runs on SIGTERM to the process that holds the native program, `winsup/cygwin/exceptions.cc` lines 1673 to 1692, lists by the Windows parent numbers the processes under the native program that have no Cygwin pid and ends them; a process under a listed one that has a Cygwin pid, a process of Git Bash, it sends the signal, that process alone and where it leads its process group, and does not list, `winsup/cygwin/include/cygwin/exit_process.h` lines 305 to 322, the signal and the missing listing at lines 313 to 319, so that nothing under such a process is looked for. The cases of this one limit, read the same way: a shell that starts its program as a child and waits for it is sent the signal alone, and the program is not looked for; a shell that exec's into a second shell hands its Cygwin pid on and waits, `winsup/cygwin/spawn.cc` lines 798 to 812 and 906 to 908, listed from then on as a process without a Cygwin pid, and the second shell under it is sent the signal alone, so that what it started as a child is not looked for, and where it exec'd into its program instead, it exited at that exec, line 929, and the program hangs on a parent number no list holds. One thing a process of Git Bash started the walk does look for: the program that a shell started by the native program exec'd into, found under the listed shell and sent the signal. Measured under Git Bash: that last case, by the job hooks on every system (windows-latest), the fetch of both self-tests over one shell exec'd into a sleep back at the bound with exit 124; and, by a run of the same job stopped at fifteen minutes, that the fetch over the transport `sh -c "sleep 7337" --`, a shell exec'd into a second shell exec'd into the sleep, never came back: the log prints the eleven ok lines of the self-test of `bin/devloop-bounded` up to its case "does not end" and then, 13 minutes 6 seconds later, "The operation was canceled", what held its pipe there not read. Measured outside Git Bash, under Linux with bash 5.2.21 and dash 0.5.12: a shell that waits for its sleep with -c 'sleep 7399 & wait' and alone is sent SIGTERM ends, and its sleep runs on. Not measured under Git Bash: that the sleep of such a shell runs on there, both self-tests leaving that case out
- Should: such a process ends at the bound under Windows with Git Bash as well, as everything else the command started does.
- Found: The bound ends a process group, its self-tests run under Windows too
- Fix: none
- Status: Recorded, not built

### scripts/devloop-run-workflow kept the numbers of a step's processes from one listing to the next while it ended them, so that a number given to another process in between would have been sent SIGKILL
- Wrong: the function `end_family` of `scripts/devloop-run-workflow`, which ends a step past the job's timeout, sent SIGKILL listing after listing and kept the numbers of the processes it had found from one listing to the next, its lines 561 to 588 at `2107e12`: `family = {root}` grew over every listing, every listing sent SIGKILL to each process whose number stood in it and that was no zombie, `for pid in standing:` with `os.kill(pid, signal.SIGKILL)` at lines 583 to 587, and tied to the step every process whose parent's number stood in it, `if pid not in family and (parent in family or of_family(pid, family)):` at line 575, a listing every 0.05 seconds for five seconds at most. A process of the step that has ended on the first SIGKILL and been waited for frees its number, and a number is given out again once no process, process group or session carries it, `bsd/kern/kern_fork.c` lines 957 to 974 of xnu-12377.121.6 and `kernel/pid.c` lines 393 to 413 of Linux at v7.0.14: a process that has nothing to do with the run and was given such a number between two listings would have been sent SIGKILL, and its children as well. Read at `2107e12` and not measured: it takes the counter of process numbers to come round to that one number within those tenths of a second
- Should: a process is sent a signal as the step's only where the listing that has just been taken shows it tied to the step, and a process found is stopped until all of them are ended, so that its number is given to no other process between two listings
- Found: A step counts by its own exit, what it left ends with its job
- Fix: `scripts/devloop-run-workflow` "os.killpg(root, signal.SIGKILL if rows is None else signal.SIGSTOP)"
- Status: Built, never walked, cannot be forced: decided in `docs/plan.md` at "cannot be forced and does not hold milestone 12 up".

### under Windows the install guard's walk for a cargo configuration does not end where the command's directory is a path in the form of Windows
- Wrong: `hooks/pre-tool-use-install-guard.sh` walks from the command's directory, the cwd of the hook's input, up to / for a cargo configuration at its lines 1074 to 1081 at `784dc38`, `d="${d%/*}"` taking off the last part, and stops at / alone: a directory in the form of Windows, D:/a/proj or D:\a\proj, never reaches /, its last part not coming off at D: or at a path without a slash, and the loop does not end. Measured on macOS, and again at `d442889`: the guard fed cargo install with such a cwd under a record that says yes and names cargo as a route, in a project without a cargo configuration, was ended by bin/devloop-bounded after 5 seconds with 124, where with a Unix path it answered 0 within a second. Whether Claude Code gives the hook's input its cwd in the form of Windows under Windows is read nowhere and not measured; the step of the job on line endings hands its paths over in the form of Git Bash for that reason
- Should: the walk ends at the top of any path, a drive's root under Windows included, and a cargo install under Windows is answered within the hook's time, measured in this milestone on Windows with real input.
- Found: A project's files read with CRLF as with LF, every place measured
- Fix: `hooks/pre-tool-use-install-guard.sh` "[ "${d%/*}" != "$d" ] || break"
- Status: Built, never walked

### devloop reads neither the version of git nor the name and address git config gives before the first commit, while README.md says it says so
- Wrong: `README.md` lines 37 to 39 at `8853914` say "and git 2.31 or later with your name and email address set. If any of it is missing when you start, devloop says so and gives you the steps."; checked is `gh` alone, step 1 of `skills/setup-project/SKILL.md` reading of git "remote, branch, whether there is any commit at all", line 269, and "Whether `gh` is installed and signed in (`gh auth status`)", lines 270 to 319; `grep -rn -E 'git --version|git version' skills shared hooks bin scripts` gives 0 lines and `grep -rn -E 'user\.name|user\.email' skills shared` 0; with a git before 2.31 `git rev-parse --path-format=absolute` fails in `bin/devloop-auto-mode-question` line 262, read at the code and not measured; without `user.email` and `EMAIL` git 2.50.1 does not refuse but guesses an address from the machine's name, with a warning, and the push makes that address public
- Should: where git is missing or older than 2.31, or where git config gives no user.name or no user.email, devloop says so when a project is set up and when a piece of work is started, before the first commit, and gives the steps, as for gh, for git missing or too old in the wording the person approved, word for word: where the command asks nothing, form A, „Für die Arbeit braucht devloop das Programm git in Version 2.31 oder neuer, und auf diesem Rechner ist es noch nicht installiert. Gib den Befehl dafür hier in Claude Code ein, mit `!` davor:“, then the command, then „Geprüft mit `brew info git`: Homebrew bietet git 2.xx an, es landet in `/opt/homebrew/bin`.“, then „Sobald er durchgelaufen ist, prüfe ich, dass git da ist, und mache weiter.“, and under `terminal` „Gib gleich nach dem Befehl „fertig“ ein.“ directly before that last sentence; where git is too old, the first sentence ending „…, und auf diesem Rechner ist git 2.30.2 installiert, das ist zu alt.“ and the rest as in form A or form B, with the command that updates; where the command asks for the password, form B, „… Der Befehl dafür fragt nach deinem Passwort, darum gib ihn in einem zweiten Terminalfenster ein, nicht in dem, in dem Claude Code läuft:“, then the commands of the page, then „Geprüft an git-scm.com: Das ist die Anleitung von git für Ubuntu.“, then „Sag mir hier Bescheid, sobald er durchgelaufen ist. Dann prüfe ich, dass git da ist, und mache weiter.“; where the page gives no command, „Für die Arbeit braucht devloop das Programm git in Version 2.31 oder neuer, und auf diesem Rechner ist es noch nicht installiert. Installiere es, wie git-scm.com es für dein System beschreibt, und sag mir hier Bescheid, sobald das erledigt ist. Dann mache ich weiter.“; the version number, the folder and the system are examples the run fills in; and the identity guard blocks every git commit as long as git config gives no user.name or no user.email and hands over the same steps
- Found: Three entries held, three blocks, a git check and a pinned version
- Fix: none
- Status: Recorded, not built

### setup-checks step 8 names the command that keeps a machine awake for macOS alone, none for Linux or Windows
- Wrong: `skills/setup-checks/SKILL.md` at `8853914`, step 8, the point on keeping the machine awake, says "On macOS alone, where `uname -s` answers `Darwin`, the same line goes on: under which conditions `caffeinate` keeps it awake", lines 1029 to 1030, and "On every other system, and where `uname -s` does not answer, the first sentence alone and no command", lines 1034 to 1036; `docs/plan.md` lines 920 to 924 say that this milestone brings the commands for Linux and for Windows, and line 1066 gives them to order (6)
- Should: step 8 of setup-checks names the command that keeps the machine awake under Linux and under Windows too, as it names caffeinate under macOS
- Found: Three entries held, three blocks, a git check and a pinned version
- Fix: none
- Status: Recorded, not built

### under Windows a command typed with ! can run in PowerShell in the terminal too, where the texts hand a command that asks nothing over as form A
- Wrong: the texts that hand a command over hand one that asks nothing over as form A, typed in Claude Code with `!` in front, on every system, at `82e4196`: `shared/skill-name.md` lines 51 to 53, `shared/install-tool.md` lines 137 to 138, `skills/build-work/SKILL.md` lines 532 and 565, `skills/setup-checks/SKILL.md` lines 118 to 119, 517 to 518 and 1146, `skills/setup-project/SKILL.md` line 291, `skills/diagnose-bug/SKILL.md` lines 279 to 280, `skills/build-prototype/SKILL.md` lines 80 to 81 and its `LOGIC.md` line 54, `shared/merge-handover.md` lines 16 to 18, `shared/install-issue.md` lines 26 to 27, `shared/install-issues-read.md` line 55 and the message of `hooks/pre-tool-use-install-guard.sh` line 1281; under Windows the setting `defaultShell` decides which shell runs a command typed after `!`, the vendor's settings reference under "defaultShell": "Default: "bash", or "powershell" on Windows when Bash isn't available", and ""powershell" works only while the PowerShell tool is on. The tool is on by default on Windows without Git Bash, and on Windows with Git Bash for claude.ai and Console accounts"; so under Windows with Git Bash a `!` command runs in the terminal in bash by default and in PowerShell wherever somebody set `defaultShell` to "powershell", and there the line for bash the texts give does not run; nothing under `skills/`, `shared/`, `hooks/` or `bin/` reads the setting or the system for the form, `grep -rn defaultShell skills shared hooks bin` giving nothing; the block of this milestone on the desktop app under Windows held the same for that surface alone; places of the same kind, at `82e4196`: `shared/install-tool.md` lines 76 to 77, "where they type the command here with `!` in this session after declining", and lines 150 to 151, "where they type the command here with `!` after the no in this session", `shared/install-issue.md` lines 18 to 19, "where they type the command here with `!` in the same session", and `skills/build-work/SKILL.md` lines 577 to 578, where the message after a no gives "the line with the `!` to type here"
- Should: under Windows devloop hands every command over in form B, on every surface, typed in Git Bash: the text has them open Git Bash, the terminal that comes with Git for Windows, and type the command there, the command without `!`, with what it asks where it asks, and asks them to say here once it is through, in the wording `docs/rationale.md` holds under "## `shared/skill-name.md`"; the system is read off `uname -s` by the program that reads the surface, and devloop reads no setting of Claude Code to choose the form; in which shell `!` runs in the terminal under Windows without the setting, order (7) measures in the virtual machine
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `skills/setup-checks/SKILL.md` "every command under `panel`, `windows` and `unknown`, in the terminal that"
- Status: Built, never walked

### the five steps for the PATH have no way for the graphical panel of the extension for VS Code and none for the desktop app
- Wrong: `shared/install-tool.md` lines 36 to 44 at `82e4196` give the steps for a folder outside the `PATH` as five, for Claude Code started in a terminal: "since the terminal takes their typing only once Claude Code is ended: they end Claude Code, `/exit`; they put the folder into their `PATH` in the terminal", then the `source` of the file, `cd <directory> && claude` and `/devloop:start-work`; `skills/setup-checks/SKILL.md` lines 541 to 543 and `shared/install-issues-read.md` lines 37 to 40 name the same five; in the graphical panel no `/exit` leaves a terminal behind and Claude Code runs in none, and the panel takes its `PATH` from a shell the extension starts once and keeps for as long as its extension host lives, `static shellPathCache=new Map` in `extension.js` of the extension 2.1.327 with nothing that clears it, so that a `source` in a terminal changes nothing for the panel; in a local session of the desktop app the app "reads what your login shell exports, and it keeps those values until you quit", the desktop page; read at the code and the page, not measured; places that follow or count these five steps, at `82e4196`: `shared/install-tool.md` lines 63 to 65, "In the session the last step opens, the tool stands on the search path Claude Code took over from that terminal", and lines 83 to 84, "the five steps above", and `shared/install-issues-read.md` lines 61 to 62, "the five steps where a folder line stands"
- Should: the steps are said by the surface, in the wordings `docs/rationale.md` holds under "## `shared/path-steps.md`": in the graphical panel under macOS and Linux four steps — a terminal opened in VS Code, the export line typed there, VS Code quit entirely and opened again from its program symbol, Claude Code opened again and `/devloop:start-work` typed there; in the desktop app under macOS and Linux four — the export line typed in Claude Code with `!` in front, the app quit entirely and opened again, under macOS with Cmd+Q and under Linux with no key named, the project opened again in the app, `/devloop:start-work` typed there; in the panel and in the desktop app under macOS and Linux the export line goes into the file a login shell reads, `~/.zprofile` for zsh and for bash the first of `~/.bash_profile`, `~/.bash_login` and `~/.profile` that is there, `~/.profile` where none is, and the sentence after it names VS Code in the panel and the app in the desktop app where it names the terminal elsewhere; under Windows the first step in the panel and in the desktop app is the line that enters the folder into the `PATH` of the Windows account, as the block of this milestone on the steps for the PATH under Windows has it; on a surface devloop does not know three — the export line typed in a terminal, Claude Code ended entirely with the program it runs in and started anew, `/devloop:start-work`; the opening sentences and the closing sentence are the same on every surface, and devloop puts in the folder, the file of the shell and the project's folder itself; reason for the file: the panel reads its `PATH` from a login shell, and the app by its page does the same; reason for no key under Linux: there is no Cmd key there, and that Ctrl+Q ends the app there is neither read nor measured
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/path-steps.md` "- **`panel-vscode`, four steps.** They open a new terminal in VS Code through"
- Status: Built, never walked

### under Windows the steps for the PATH keep the source of a shell file and the start of Claude Code in the same terminal, which does not get the new PATH
- Wrong: `shared/install-tool.md` lines 53 to 63 at `82e4196` take Windows with Git Bash as a shell the run has no sure form for, "where the `PATH` Claude Code runs under is Windows' own and no bash file sets it", read the command for the folder in the maker's guide and say "the other steps stand as above"; the other steps, lines 38 to 43, are `/exit`, the `source` of the file the shell reads and `cd <directory> && claude` in the same terminal; under Windows there is no such file to load, and a terminal that is open does not get a `PATH` changed in the account, the desktop page under "Windows-specific issues": "PATH not updated after install: open a new terminal window. PATH updates only apply to new terminal sessions"; so the Claude Code those steps start in the same terminal runs under the old `PATH`; read, not measured under Windows
- Should: under Windows the steps for the PATH are said in the wordings `docs/rationale.md` holds under "## `shared/path-steps.md`", their step for the folder one line typed in Git Bash that enters the folder into the `PATH` of the Windows account through `powershell.exe`, with the sentence on what the line does after it, in place of the command read in the maker's guide, which stays for another shell, fish say; in the terminal six steps — `/exit`, that line, the terminal program closed entirely and opened anew since Windows gives the new `PATH` only to programs started after, the change into the project in the new terminal, `claude` started there, `/devloop:start-work`; in the terminal of VS Code seven, out of approved sentences — `/exit`, that line, all windows of VS Code closed and VS Code opened again, a new terminal opened in VS Code through its menu Terminal, the change into the project in the new terminal, Claude Code started there, `/devloop:start-work` typed in Claude Code; in the graphical panel three — that line, every window of VS Code closed and VS Code opened again, Claude Code opened again and `/devloop:start-work` typed there; in the desktop app four — that line, the app ended entirely and opened again, the project opened again in the app, `/devloop:start-work`; on a surface devloop does not know that line is the first of the three steps; not chosen: the ways by clicks through the settings of Windows and of the app, which change with updates, and in the terminal of VS Code the six steps of the terminal unchanged; not measured, and measured by order (7) in the virtual machine: the line itself under Windows, how the desktop app is ended entirely there, and whether the steps bring the new `PATH`
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/path-steps.md` "**Under `windows` no file of a shell sets the `PATH` Claude Code runs under,"
- Status: Built, never walked

### the merge has no form B: shared/merge-handover.md hands the merge command over with ! alone
- Wrong: `shared/merge-handover.md` at `82e4196` hands the merge over with `!` alone: lines 15 to 18, "then that they merge it here in Claude Code, with `!` in front, with the command, which stands in a code block of its own with the `!` and the repository named on it — in Claude Code, as the command asks nothing", and lines 24 to 26, "this picks up as soon as the command's output stands in the conversation, the person saying nothing"; `grep -n -i 'form b' shared/merge-handover.md` finds nothing; the text is inserted into `skills/build-work/SKILL.md` line 1095, `skills/setup-checks/SKILL.md` line 887 and `skills/setup-project/SKILL.md` line 975; in the graphical panel `!` is not there and under Windows every command goes in form B, so that the merge has no wording on those; a place of the same kind, at `d459ec9`, where the file stands as at `82e4196`: lines 31 to 32, "The command's output in the conversation is what releases the run"
- Should: the merge is handed over by the surface and the system as every command that asks nothing: form A in the terminal under macOS and Linux, with the sentence on „fertig“ directly before its last sentence, form A without it in the desktop app there, and form B in the graphical panel, under Windows and where the surface or the system is unknown, the command without `!`, the place by the pattern and the request to say here once it is through; the first of the two signs releases the run, and whether the merge landed is read off the platform as before, never off the output alone and never off their word
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/merge-handover.md` "situation, form B, the command in a code block of its own without the"
- Status: Built, never walked

### the wording of form B, a second terminal window that is not the one Claude Code runs in, stands where Claude Code runs in no terminal too
- Wrong: the texts word the place of form B as a second terminal window that is not the one Claude Code runs in, on every surface, at `82e4196`: `shared/skill-name.md` lines 59 to 60 and 65, `shared/install-tool.md` lines 78 and 139, `skills/build-work/SKILL.md` lines 532 to 533, 566 and 581, `skills/setup-checks/SKILL.md` lines 126, 518 to 519, 534 and 1155 to 1156, `skills/setup-project/SKILL.md` lines 279 and 296, `skills/diagnose-bug/SKILL.md` lines 281 to 282 and 289, `skills/build-prototype/SKILL.md` line 83, `shared/fetch-three-times.md` lines 51 to 52, `shared/install-issue.md` lines 27 to 28 and the messages of `hooks/pre-tool-use-install-guard.sh` line 1281 and `hooks/stop-checks.sh` line 65; in the graphical panel and in a local session of the desktop app Claude Code runs in no terminal window, so that "a second" and "not the one Claude Code runs in" meet nothing there, and under Windows the terminal has to be Git Bash, which the wording does not name; a place of the same kind: the head of `bin/devloop-install-issues` lines 59 to 61 at `82e4196`, "typed the command in Claude Code with ! in the same session, or said that they ran it in a second terminal window"
- Should: the sentence that says where a command is typed is said by the surface and the system, and every approved wording keeps the rest of what it says: in the terminal under macOS and Linux a second terminal window that is not the one Claude Code runs in, in the wording `docs/rationale.md` holds under "## `shared/install-tool.md`"; in the graphical panel under macOS and Linux a terminal, for instance the terminal of VS Code; in the desktop app under macOS and Linux a terminal, for instance the terminal of the app; under Windows Git Bash, the terminal that comes with Git for Windows; where the surface or the system is unknown a terminal and nothing more; after it the command without `!`, with the change into the project's directory where it needs the project, what it asks where it asks, and the request to say here once it is through; the wordings stand in `docs/rationale.md` under "## `shared/skill-name.md`"
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/fetch-three-times.md` "and how they sign in anew, step by step: that they open the terminal form B of"
- Status: Built, never walked

### the issue for a missing tool names Claude Code with ! in front as the place of its command, though it is read later and perhaps on another surface
- Wrong: `shared/install-issue.md` lines 26 to 29 at `82e4196` have the issue say where its command is typed: "in Claude Code with `!` in front where it asks nothing, else in a second terminal window that is not the one Claude Code runs in, where it asks something, with what it asks named — and that they type `/devloop:start-work` after it"; the text is inserted into `skills/build-work/SKILL.md` line 584 and `skills/setup-checks/SKILL.md` line 143; an issue outlives the session that wrote it, and whoever reads it may sit on another surface than the one it was written on, in the graphical panel after a run with nobody there in the terminal, say, where `!` is not there
- Should: the issue always names a terminal as the place of its command, under Windows Git Bash, never `!`, and after it `/devloop:start-work` typed in Claude Code, in the wording `docs/rationale.md` holds under "## `shared/install-issue.md`": how they install the tool themselves, in two numbered steps, the command in a terminal and the input in Claude Code, and that devloop then closes the issue itself and takes the task up again, and sets the check up where the issue belongs to one; what the command asks stands behind it where it asks; not chosen: the form of the surface that wrote the issue, which is wrong once the person works elsewhere, and no place at all, which breaks the rule that a text says where a command is typed
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/install-issue.md` "does not close. It says how they install the tool themselves, in two numbered"
- Status: Built, never walked

### the identity is handed over as two commands, each with ! in front, so that the run answers after the first and can commit before the address is set
- Wrong: the message of `hooks/pre-tool-use-identity-guard.sh` line 192 at `82e4196` has the model "hand the user the two commands to type here in Claude Code, each with ! in front", the first for `user.name` and the second for `user.email`, and "commit again once git config gives both"; Claude answers the output of a command typed with `!` by itself, the vendor's page on the interactive mode under "Shell mode with `!` prefix", so the run has its turn after the first command, while `user.email` is not set yet, and where it commits then, git takes an address from the machine, which the push makes public; that the run waits for the second command, the last half sentence of the message alone holds
- Should: the identity is handed over as one line, the two `git config --global` commands joined by `&&`, as several commands of one handover always stand, in the approved wording: that the commits need a name and an address and git knows none on this machine, that what stands in a commit becomes public with the push and the address GitHub provides is proposed for that reason, the line with their name to put in and the sentence that it holds for every project on this machine, that they may enter their own address instead and that it then stands public in every commit, and that the run then reads that git knows both and commits again, in the terminal under macOS and Linux with the sentence on „fertig“ before that last one; for an account from before 18 July 2017 the sentence on switching the protection of the address off and on once, with the link to GitHub's page, which the run reads every time
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `hooks/pre-tool-use-identity-guard.sh` "the one line that sets both, the two commands joined by &&"
- Status: Built, never walked

### under form A the run names a failed install where the command still runs in the background, was interrupted or was never typed
- Wrong: `shared/install-tool.md` lines 73 to 75 at `82e4196` say "Where the first line says not found, the command did not do what it was handed over for, whatever came back: say so with the line and hand over again", which takes for granted that the run reads only once the command's output stands in the conversation; the program of Claude Code 2.1.328 answers the output of a `!` command only where "T&&!t.interrupted&&!t.backgroundTaskId&&!r.abortController.signal.aborted" holds, T the setting `respondToBashCommands`, so a command sent to the background with Ctrl+B or interrupted is answered by nobody and the signal of form A does not come; where the person then writes, or gives their word without having typed the command, the run reads, finds the tool not there and names a command that failed, though it still runs, was cut off or was never seen
- Should: of the two signs of a handover under form A, the answered output and their word, the first counts; where the run then finds the tool, it goes on; that the command did not do what it was handed over for it says only where the conversation shows that the command ran to its end, and else it says what it sees, in the four wordings `docs/rationale.md` holds under "## `shared/skill-name.md`": where the command still runs in the background, that it does and that the tool is not there yet, and that they type „fertig“ once more when it is through; where the command was interrupted, that it was interrupted before it was through and that the tool is not there yet, then the same handover again; where nothing of the command stands in the conversation, that the run sees no command and no output here and that the tool is not there yet, then the same handover again; and for a „fertig“ that comes after the run has gone on, that the tool was there already and that the run goes on
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/install-tool.md` "first line says not found and the conversation shows that the command ran"
- Status: Built, never walked

### six places name the command's output in the conversation as the one signal of form A, the person saying nothing, where the first of two signs counts
- Wrong: the texts say of form A that the command's output in the conversation is the signal the run goes on from and that the person says nothing, at `82e4196`: `shared/skill-name.md` lines 54 to 56, "Claude Code puts the command and its output into the conversation and the run answers that output, so the person says nothing, the output in the conversation is the signal the run goes on from"; `shared/install-tool.md` lines 22 to 23, "after the signal of the handover's form — under form A the command's output in the conversation, under form B their word", lines 142 to 145, "the build picks up once the tool is where that command puts it and the search path finds it, read by the paragraph on reading the result above after the form's signal, the command's output in the conversation under A and their word under B", and lines 154 to 160, "Before a no the form's signal releases the run — the output under A, their word under B" and "it fits form A, whose signal is the output"; `skills/setup-checks/SKILL.md` lines 523 to 524, "wait for the form's signal, the command's output in the conversation under A and their word under B"; and `skills/setup-project/SKILL.md` lines 301 to 302, "under A once the output stands in the conversation, under B once they say here that it has run"; with `respondToBashCommands` set to `false` nobody answers that output, the block of this milestone on that setting, and form A in the terminal has the person type „fertig“ right after the command, so that these places name one sign where two hold; the same sentence of the merge handover, of the merge guard's message and of the install guard's message stands in lines the blocks on them name, `shared/merge-handover.md` lines 24 to 26, `hooks/pre-tool-use-merge-guard.sh` line 50 and `hooks/pre-tool-use-install-guard.sh` line 1281
- Should: at each of these places the text names the signs as the rule on the forms has them: under form A the run goes on from the first of the two signs, the answered output or their word, and what it then reads it reads as before; in the terminal under macOS and Linux their word is the „fertig“ the handover has them type right after the command, and in the desktop app under macOS and Linux the handover carries no such sentence, as the Should of the block of this milestone on `respondToBashCommands` has it
- Found: One entry held, places added to four blocks, a block on form A's signal
- Fix: `shared/skill-name.md` "conversation, and the run goes on from the first of two signs: that output,"
- Status: Built, never walked

### Shift+Tab in the terminal is the one way build-work and plan-work name to switch into auto mode, and in the desktop app it does not switch the mode
- Wrong: `skills/build-work/SKILL.md` line 1398 and `skills/plan-work/SKILL.md` line 518 at `e3d61f1` say how the person switches into auto mode with "Shift+Tab in the terminal" and name no other way; in the desktop app Shift+Tab does not switch the mode, the desktop page, line 356: "In Desktop, `Shift+Tab` doesn't cycle permission modes as it does in the terminal's interactive mode"; read, not measured, and for the graphical panel of the extension for VS Code nothing read
- Should: the text says by the surface and the system how the person switches into auto mode, in a wording the person approves before it is built
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: none
- Status: Recorded, not built

### untangle-idea tells the person that /clear empties the context window without leaving the terminal, where in the panel and the desktop app Claude Code runs in no terminal
- Wrong: `skills/untangle-idea/SKILL.md` lines 347 and 451 at `e3d61f1`, "That empties the context window without leaving the terminal" and "`/clear` empties it without leaving the terminal", a sentence the run says to the person; in the graphical panel of the extension for VS Code and in the desktop app Claude Code runs in no terminal, so that there the sentence names a place that is not theirs
- Should: the sentence names no terminal, in a wording the person approves before it is built
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: none
- Status: Recorded, not built

### the install guard's message says the steps for the PATH as build-work step 3 point 7 has them, a text loaded neither in setup-project nor in diagnose-bug
- Wrong: `hooks/pre-tool-use-install-guard.sh` line 1317 at `e3d61f1` tells the run, where the first line of `bin/devloop-tool-state --installed` says found and the second not found, to "say the steps that put the folder on their search path as build-work step 3 point 7 has them"; the guard fires on any Bash call, also where no skill is loaded, and a hook's message carries every duty itself, `docs/skill-conventions.md` under "Nothing that carries the reader's decision comes out, and nothing that does not stays in"; in `setup-project` and `diagnose-bug` neither `build-work` nor `shared/path-steps.md` is loaded, so that there the message points at a text the run does not have
- Should: what the run says where the first line says found and the second not found hangs on no loaded skill
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: none
- Status: Recorded, not built

### texts loaded in start-work, plan-work and setup-checks pointed at build-work step 3 point 7 for the steps for the PATH, a text not loaded there
- Wrong: at `12cc12a` `shared/install-issues-read.md` lines 37 to 38, "the five steps as `build-work` step 3 point 7 has them for the tool of a task", and `skills/setup-checks/SKILL.md` lines 536 to 537, "as `build-work` step 3 point 7 says it for the tool of a task", named the steps for the PATH by a point of `build-work`; `shared/install-issues-read.md` is inserted into `skills/start-work/SKILL.md` and `skills/plan-work/SKILL.md` as well, and `shared/install-tool.md`, which carried the steps, into `skills/build-work/SKILL.md` alone, so that in `start-work`, `plan-work` and `setup-checks` the run was pointed at a text it had not loaded
- Should: every skill that says the steps for the PATH has them loaded
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: `skills/setup-checks/SKILL.md` "!`${CLAUDE_PLUGIN_ROOT}/bin/devloop-text path-steps`"
- Status: Built, never walked

### under Windows the install guard takes an installer's answer for a folder only where it opens with a slash, and what the installers answer under Git Bash is not measured, bin/devloop-tool-state reading the same answers
- Wrong: `hooks/pre-tool-use-install-guard.sh` asks an installer where it puts things and takes the answer through `absolute()`, its line 1049 at `00f1d7a`, `absolute() { case "$1" in /*) printf '%s' "$1" ;; esac; }`: an answer that does not open with a slash is none, and the comment at lines 1039 to 1042 says "a route not found here, one that answers nothing, or one whose answer is no absolute path counts as not read, and not read is a block". Asked so are `go env GOBIN` and `go env GOPATH` at line 1058, `brew --prefix` at 1104, `npm prefix -g` at 1112, `pnpm bin -g` at 1114, `yarn global bin` at 1118, `bun pm bin -g` at 1123, `pipx environment --value PIPX_BIN_DIR` at 1133, `uv tool dir --bin` at 1138, `gem environment` at 1153 and 1155, and the interpreter of a `python -m pip` at 1198 and 1200. What these print under Windows with Git Bash is not measured: where one of them answers a path in the form of Windows, a drive letter and a colon before it, the guard counts the route as not read and blocks the install under a record that says yes. `bin/devloop-tool-state` reads the same answers for `--installed`, its lines 619 to 627, npm at line 620, where under Windows the folder is the prefix itself, `[ -z "$WIN" ] || dir=$OUT`, and for pnpm, yarn and bun the last line that carries a slash, `grep '/'`, lines 621 to 623, so that an answer written with backslashes gives it no folder. Read at the code
- Should: measured under Windows with Git Bash for every program the guard asks, and an answer in the form of Windows is read as the same folder.
- Found: A text a run did not hold is no repair, two blocks closed, three added
- Fix: `hooks/pre-tool-use-install-guard.sh` "case "$NORM" in [A-Za-z]:|[A-Za-z]:/*) NORM="/${NORM%%:*}${NORM#?:}""
- Status: Built, never walked

### bin/devloop-install-note put answers written and ends with 0 where the file could not be replaced
- Wrong: `bin/devloop-install-note` put prints "written:" with the line and ends with 0 whatever the step that replaces `docs/agents/environment.md` ended with: at `836cf56` its line 412, `echo "written: $LINE"`, follows line 411, `}' "$FILE" > "$FILE.devloop-tmp" && mv "$FILE.devloop-tmp" "$FILE"`, with no reading of how that line ended, and at `31d8d5b` lines 438 and 439 stand the same way. Its head names for exit 0 "written: <the line>" and "stands already: <the line>" alone, and for exit 1 the default branch, a tree that cannot be entered and a missing file. Measured on macOS at `836cf56` and at `31d8d5b`, in a throwaway repository on a branch that is not the default branch, the file at CRLF without the heading and the folder `docs/agents` without write permission: put printed the shell's message that the temporary file is refused, then "written:" and the line, and ended with 0; the file carried the heading put had appended, 64 bytes, and the line nowhere. What `hooks/post-tool-use-install-fact.sh` says behind such an answer is not measured
- Should: put answers "written" only where the file carries the line afterwards, and where the file could not be replaced it says that the line is not written, with the line in the message, and does not end with 0.
- Found: The install programs keep a file's line ending and say pip is not read
- Fix: none
- Status: Recorded, not built

### the places a yes opens name the default folder of a browser for tests under macOS and Linux and none under Windows, so that a download into it stays blocked under a yes once the guard knows the folder
- Wrong: `shared/install-record.md` lists the places a yes opens, its lines 9 to 19 at `1d63f2a`, and says at lines 37 to 46 that five of them are "where Playwright, Cypress and Puppeteer put the browsers they download for tests, the vendor's default on macOS and on Linux each"; none is a folder under Windows. Measured on windows-latest under the bash of Git for Windows, the three put a browser by default into `%LOCALAPPDATA%\ms-playwright`, the install location Playwright's dry run names, `%LOCALAPPDATA%\Cypress\Cache`, the answer of `cypress cache path`, and `~\.cache\puppeteer`, where `puppeteer browsers install chrome` put it. The guard names no default folder under Windows yet, the block of this milestone on the browser downloads under Windows with Git Bash; once it does, it holds that folder against the places of the record, and a record under a yes written from this text does not name it, so that the download is blocked as a place the record does not name
- Should: the places a yes opens name the default folder of each of the three under Windows as well, at every place that names the places, and the refresh of the setup adds them to a record under a yes that lacks them.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: `shared/install-record.md` "install-place: ~/AppData/Local/ms-playwright"
- Status: Built, never walked

### shared/backed-command.md names bin under the prefix of npm and bin under GOPATH as the folder of a tool, under Windows another folder than npm writes to, and for a GOPATH of several folders not its first
- Wrong: `shared/backed-command.md` says where a handed-over install is read, its lines 23 to 27 at `1d63f2a`: "`$(go env GOPATH)/bin`, or `$GOBIN` where it is set, for `go install`; `$(brew --prefix)/bin` for `brew`; `$(npm prefix -g)/bin` for a global `npm`". Under Windows npm puts a global tool into the prefix itself, and GOPATH is a list into whose first folder go installs, the two blocks of this milestone on the prefix of npm under Windows and on the first colon of GOPATH. The install guard and `bin/devloop-tool-state` read both so, and the text names folders they do not read
- Should: the text names the folders as the install guard and `bin/devloop-tool-state` read them, the prefix itself for npm under Windows and `bin` under the first folder of GOPATH.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: `shared/backed-command.md` "on Windows the prefix itself, `$(npm prefix -g)`"
- Status: Built, never walked

### the install guard takes a program by its name behind the last slash alone, letter for letter, so that an installer written npm.cmd or go.exe or with a path of backslashes under Windows, or in other capitals where the file system does not tell them apart, is no installer to it and the install passes under every answer
- Wrong: `hooks/pre-tool-use-install-guard.sh` names the program a command is judged by with `NAME="${W[$F]##*/}"`, its line 74 at `1d63f2a`, and holds that name as it stands against `npm`, `go`, `brew` and the others. A name that carries the ending of a program of Windows, or a path whose parts are parted by backslashes, is none of them, and a command that matches no install passes without the record being read. Shown on macOS at `1d63f2a` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, in a throwaway project with `docs/agents` and no install record, where every install to the outside is a block: `npm install -g semver` ended with 2 and "Blocked: this installs outside the repository.", and `npm.cmd install -g semver`, `go.exe install example.invalid/x@latest` and `"C:\Program Files\nodejs\npm" install -g semver` each ended with 0 and nothing said. Under macOS and Linux no program of such a name stands. Under Windows the files are there: measured on windows-latest, `semver.cmd` beside `semver` in the prefix of npm, `hello.exe` in `bin` under GOPATH and `cargo.exe` in `~/.cargo/bin`. Not measured: whether Git Bash starts npm for `npm.cmd` typed so, and what `bin/devloop-command-reader` makes of such a word, which reads over the wrappers before a command by their names. And the name is held letter for letter, where a file system that does not tell capitals from small letters, the default of macOS, finds the program under either: measured on macOS at `1d63f2a`, `command -v BREW` in bash gave the path of brew with the name written `BREW`, `BREW --prefix` answered as brew answers, and in a throwaway project with no install record `BREW install yq`, `/opt/homebrew/bin/BREW install yq` and `NPM install -g semver` each ended with 0 and nothing said, where `brew install yq` ended with 2
- Should: under Windows an installer written with `.exe`, `.cmd` or `.bat` at its end, or with a path of backslashes, is read as the installer its name without path and ending names, and held against the record like any other, measured under Windows with Git Bash; and where the file system does not tell capitals from small letters an installer written in other capitals, `BREW`, is read as that installer, measured under macOS.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### bin/devloop-tool-state passes over a variable written before the command, so that an install whose folder such a variable moves is looked for where the installer answers without it
- Wrong: `bin/devloop-tool-state` takes the installer of a command under `--installed` behind every word of the form VAR=value, its line 704 at `1d63f2a`, `while [ $# -gt 0 ]; do case $1 in *=*) shift ;; *) break ;; esac; done`, and asks the installer in its own environment, without those variables; its head says "The installer is the first word of COMMAND after any VAR=value", and a case of its self-test is "a VAR=value before the installer is passed over". The install guard hands the variables a vendor documents as moving the place to the same queries, `envs()` at its lines 267 to 275 at `1d63f2a`, GOBIN and GOPATH, npm_config_prefix, PNPM_HOME and GEM_HOME among them, and takes BUN_INSTALL_BIN, PIPX_BIN_DIR and UV_TOOL_BIN_DIR for the folder itself, so that the two programs read one command in two folders. Shown on macOS at `1d63f2a`, a stand-in for go that answers `go env GOBIN` with the GOBIN it is given and logs it: `bin/devloop-tool-state --installed` with a command that sets GOBIN to a folder under the home directory before `go install example.invalid/x@latest`, and hello standing in that folder, asked `go env GOBIN` with GOBIN unset and said "hello: not found at ~/go/bin/hello, the folder go writes to, read off go env GOPATH, GOBIN being empty"
- Should: a variable before the command that the vendor documents as moving the place is handed to the query, or taken for the folder where it is the folder itself, as the install guard does it, so that the folder line names the folder that command wrote to.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### the install guard takes a pip or an interpreter written with a path inside the project for the project's own environment without looking what stands there, so that a link to an interpreter outside the project installs outside it under every answer
- Wrong: `hooks/pre-tool-use-install-guard.sh` lets a `pip install` or a `python -m pip install` pass without reading the record where the pip or the interpreter is written with a path `inside()` places in the project, its line 950 at `1d63f2a`, `*/*) Vd=$(inside "$T" "$PID"); [ -n "$Vd" ] && LOCAL=yes ;;`: the path is taken for the project's own virtual environment, and nothing looks whether one stands there, the comment at `inside()` saying that nothing there says the path exists. A file at that path that is a link to an interpreter outside the project, with no `pyvenv.cfg` beside its folder, is that interpreter and installs where that interpreter installs. Shown on macOS at `1d63f2a`, in a throwaway project with no install record: `tools/python3` a symbolic link to the python3 the PATH finds, Python 3.14.7 of Homebrew; `tools/python3 -m pip install pyfiglet` ended with 0 and nothing said, where `python3 -m pip install pyfiglet` ended with 2; and asked under the path of the link, the interpreter named `/opt/homebrew/bin` as the folder of its scripts
- Should: a pip or an interpreter written with a path inside the project passes as the project's own only where an environment of the project stands at that path, and is held against the record like any other install to the outside where none does.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### the install guard places deno upgrade, and a destination written $(go env GOPATH)/bin, by its own PATH where the command writes deno with a path or sets PATH, so that the folder of another program is held against the record
- Wrong: `deno upgrade` replaces the executable that runs, and `hooks/pre-tool-use-install-guard.sh` takes for its place the folder of the deno its own PATH finds, its line 623 at `1d63f2a`, `else X=$(command -v deno 2>/dev/null); if [ -n "$X" ]; then dest "${X%/*}"`, whatever path the command writes deno with and whatever PATH it sets before it; and a destination written `$(go env GOPATH)/bin`, `$GOPATH/bin` or `$GOBIN` is read off the go its own PATH finds, lines 1213 and 1237 there, behind a PATH the command sets as well. Shown on macOS at `1d63f2a`: two stand-ins for deno in two folders, the first on the hook's PATH and the record naming its folder; `deno upgrade` written with the path of the second, and written bare behind a PATH that opens with the folder of the second, each ended with 0, the folder of the first noted for the fact hook; and two stand-ins for go, each answering `go env GOPATH` with a folder of its own, `cp tool $(go env GOPATH)/bin/tool` behind a PATH that opens with the folder of the second ended with 0 under a record naming `bin` under the folder of the first
- Should: `deno upgrade` written with a path is placed at the folder of that path, and behind a PATH the command sets neither it nor a destination written by go's variables is read off the hook's own PATH: not read, which is a block.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### under Windows the install guard and bin/devloop-tool-state read a path that opens with two slashes as a folder on a drive a, so that an install to it is held against the record as a folder the command does not write to
- Wrong: `hooks/pre-tool-use-install-guard.sh` sets the drive letter at the opening of a path small in `norm()`, its line 104 at `36516b3`, `case "$NORM" in /?|/?/*) d="${NORM#/}"; d="${d%%/*}"; r="${UPPER%%"$d"*}"; [ "${#r}" -eq 26 ] || NORM="/${LOWER:${#r}:1}${NORM#/?}" ;; esac`, and `bin/devloop-tool-state` with the same line, its line 749. The pattern `/?` takes `//` as well, and `/?/*` takes `///x`: `d` is empty there, `${UPPER%%""*}` is empty, its length is 0 and not 26, and the path becomes `/a` and what stood behind the second slash. The comment at `norm` speaks of "a drive letter and its colon at the opening /LETTER" and of "the letter small" and says nothing of a path that opens with two slashes. Shown on macOS at `36516b3` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, under a record that names the place `/a/opt`: `npm install -g --prefix ///opt/x semver` ended with 0 and noted `/a/opt/x` for the fact hook, as did the same prefix written with three backslashes and `npm install -g semver` where `npm prefix -g` answers `///opt/x`; `npm install -g --prefix // semver` was blocked with "it lands in /a, which the record does not name"; and behind a stand-in that answers Linux the first was blocked with "it lands in ///opt/x/bin, which the record does not name". `bin/devloop-tool-state --installed 'npm install -g semver' semver` behind `DEVLOOP_TOOL_STATE_SYSTEM` as Git Bash, npm answering `///opt/x`, said "semver: not found at /a/opt/x/semver, the folder npm writes to, read off npm prefix -g". So under Windows the message and the note name a folder on a drive `a` that the command does not write to, and under a record that names a place under `/a/` the install passes. Not measured under Windows itself, and not what folder Git Bash takes such a path for
- Should: under Windows a letter at the opening of a path is set small only where exactly one letter stands between the first slash and the second, or the end of the path; `//` and `///x` stay as they are written, in the guard and in `bin/devloop-tool-state`.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### the install guard reads PATH as set in the command in four forms alone, so that behind declare, eval, source, a function of the program's name and other forms the program of its own PATH answers for the one the shell starts, and bin/devloop-tool-state behind PATH+=
- Wrong: `hooks/pre-tool-use-install-guard.sh` decides whether the command sets PATH in `pathset()`, its line 312 at `36516b3`, `pathset() { local e; while IFS= read -r e; do case "$e" in PATH=*) return 0 ;; esac; done <<< "$VARS"; return 1; }`, and `VARS` carries only what its lines 530 to 568 put there: an assignment before the command, behind `env` as well, a line that is `PATH=` alone, and an `export` earlier in the string. Where the command gives PATH a value in another form, or gives the name of the program another program, the guard asks the program its own PATH finds, and the shell starts another: `declare -x PATH=…`, `typeset -x PATH=…`, `declare PATH=…` and `readonly PATH=…`; `PATH+=…` before the command; `env -P`; `hash -p`; a function of the program's name; `read`, `printf -v` and `for` on PATH; `eval` of a text that does not stand in the command, as in `eval "$(/usr/local/bin/brew shellenv)"`, the form by which Homebrew puts itself on the PATH; `source` and `.`; and `BASH_ENV` before a bash. The comment above `asked()`, its lines 1153 to 1154, says more than is built: "and so is every program where the command sets PATH before it, pathset above". `bin/devloop-tool-state --installed` reads `PATH=` among the words before the installer, its line 886, `for p in $1; do case $p in PATH=*) NOTASKED=PATH; break ;; *=*) ;; *) break ;; esac; done`: `PATH+=…` passes there as any `VAR=value`, and the program asks the installer its own search path finds; the other forms reach it with a first word that is none of the ten, and it asks nothing. Shown on macOS at `36516b3` with `/bin/bash` 3.2.57: two stand-ins for brew, each answering `brew --prefix` with a folder of its own, the first on the hook's PATH and the record naming its folder; each of the fifteen forms before `brew install yq` ended with 0, the first stand-in asked and its folder noted for the fact hook, where `/bin/bash -c` started the second for the same text, and `bin/devloop-tool-state --installed` with `PATH+=` before `brew install yq` asked the first; under zsh 5.9 `PATH+=` before the command adds to PATH, and the first runs
- Should: the guard and `bin/devloop-tool-state` count as setting PATH, beyond the forms built, every form by which the shell that runs the command gives PATH a value before the program or gives the name of the program another program, as the manuals of bash and zsh name them, the forms above among them, and a text that runs before the program and whose effect they do not read: `source` and `.`, `eval`, `BASH_ENV` and a shell that reads a file as it starts; a pip by the activated environment of the project passes as built; and the cause to Claude says which form it was and that the program is asked without it.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### for python -m pip the install guard counts an export that stands behind the command, so that an export of PATH there blocks the install and an export of PIP_USER there lets it through to a folder the record does not name
- Wrong: `hooks/pre-tool-use-install-guard.sh` reads the commands of `python -m pip` in a loop of their own after the loop over all commands of the call, and takes there for the variables of the command `VARS="$EXPORTS"; i=0`, its line 1312 at `36516b3`, where `EXPORTS` carries by then every `export` of the whole string, those behind the command with it. Over these it reads PATH, `pathset` at its line 1329, and `PIP_USER`, `PIP_TARGET`, `PIP_PREFIX`, `PIP_ROOT` and `PYTHONUSERBASE`. Shown on macOS behind a stand-in for uname that answers Linux, a stand-in for python3 on the PATH. First, at `36516b3`, under a record that names the folder the stand-in answers: `python3 -m pip install pyfiglet` ended with 0, and `python3 -m pip install pyfiglet; export PATH=/x:$PATH` with 2, "python3 -m pip (not asked: the command sets PATH, and which python3 that PATH finds is not read by this guard)", a cause that does not hold for that command, where `brew install yq; export PATH=/x:$PATH` ended with 0, a route carrying the variables as they stood at its command. Second, at `36516b3` and at `1d63f2a` alike, the stand-in answering `/opt/devloop-user/bin` for the user scheme and `/opt/devloop-py/bin` else, under a record that names the first alone: `python3 -m pip install pyfiglet` was blocked with "it lands in /opt/devloop-py/bin, which the record does not name", and `python3 -m pip install pyfiglet; export PIP_USER=1` ended with 0, the install running without `PIP_USER` and so into the folder the record does not name; `python3 -m pip install pyfiglet; export PIP_TARGET=/opt/devloop-user/bin` was blocked with "--target, --prefix or --root moves the destination, which this guard does not read", which that command does not do
- Should: for `python -m pip`, as for a route, only what stands before the command counts, an `export` earlier in the string and a variable before the command, for PATH and for every variable of pip the guard reads.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### under Windows the install guard holds VIRTUAL_ENV and CONDA_PREFIX of its environment against the project's directory as they come, so that an environment of the project named in the form of Windows is not read as the project's own and uv pip install is blocked
- Wrong: `hooks/pre-tool-use-install-guard.sh` takes a `uv pip install` that names no environment for one into the project's own, a `.venv` from the directory it runs in up to the project's root, unless the environment the hook runs under lies outside the project, its lines 1029 to 1030 at `36516b3`, `E="${VIRTUAL_ENV:-${CONDA_PREFIX:-}}"` and `case "$E" in ''|"$PROJECT_DIR"|"$PROJECT_DIR"/*) ;; *) S="" ;; esac`. The project's directory is held in the one form of `norm()` under Windows, its line 106, and `E` is held against it as it comes, where the comment at the head of the guard says of that form "so that every place below that reads a path by the slash it opens with, or holds it against the project's directory, the home directory or a place of the record, reads it there as on the three other systems". Under Git Bash a variable that carries a path came in the form of Windows, `PIPX_BIN_DIR` and `npm_config_prefix`, measured on windows-latest; `VIRTUAL_ENV` was not among those measured. Shown on macOS at `36516b3` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, in a throwaway project with a `.venv` and no install record: `uv pip install requests` with `VIRTUAL_ENV` naming that `.venv` with slashes ended with 0, as it did with no `VIRTUAL_ENV`, and with `VIRTUAL_ENV` naming the same folder with backslashes it ended with 2, blocked like an install to the outside. It blocks and never lets through
- Should: under Windows `VIRTUAL_ENV` and `CONDA_PREFIX` are read in the one form of `norm()` before they are held against the project's directory, measured under Windows with Git Bash.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### under Windows the install guard tests the root of deno install -g for bin at its end before the path is in the one form, so that a root written with backslashes is read as bin under itself
- Wrong: `hooks/pre-tool-use-install-guard.sh` places a `deno install -g` by its root, "the executables in its bin unless it ends on bin" as its comment says, and tests that end with `*/bin) dest "$R" ;; *) dest "$R/bin" ;;`, its line 684 at `36516b3`, on the root as `expand` gives it for `--root`; `norm()` reads it only afterwards, in `dest`. A root written with backslashes that ends on `\bin` is no `*/bin` there, and the guard takes `bin` under it for the folder. Shown on macOS at `36516b3` behind a stand-in for uname that answers MINGW64_NT-10.0-26100: under a record that names the place `C:/tools/bin`, `deno install -g --root C:/tools/bin jsr:@std/http/file-server` ended with 0 and noted `/c/tools/bin` for the fact hook, and the same root written `'C:\tools\bin'` ended with 0 and noted `/c/tools/bin/bin`; under a record that names `C:/tools/bin/bin` alone the first was blocked with "it lands in /c/tools/bin, which the record does not name" and the second ended with 0. So one folder written in two forms is read as two, the message and the note name a folder the command does not write to, and under a record that names that deeper folder the install passes. `DENO_INSTALL_ROOT` before the command, written with backslashes, is read right, `/c/tools/bin` noted
- Should: under Windows the root of `deno install -g` is in the one form of `norm()` before its end is tested for `bin`, so that a root written with backslashes names the folder the same root written with slashes names, measured under Windows with Git Bash.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### a python -m pip the install guard lets through under a yes leaves the fact hook no note, so that docs/agents/environment.md gets no line under Installed outside the project for it
- Wrong: `hooks/pre-tool-use-install-guard.sh` writes the folder of a `python -m pip` it lets through with `place pip "$P"`, its line 1341 at `fc9c34d`, in the loop over the pips beyond the routes; `place` writes the fact under `$IID`, the id of the command the loop over the routes, line 1226, read last, and empty where the command holds no route; `note()` passes over a fact without an id, line 1375, `[ -n "$I" ] && [ -n "$D" ] || continue`. Shown on Linux, at the tree of `fc9c34d` and at `1d63f2a` alike, the guard started with the input of a PreToolUse in a throwaway project whose record on `origin/main` says yes and names the folder a stand-in for python3 answers, `/opt/devloop-py/bin`, and the folder of a stand-in for brew: `python3 -m pip install pyfiglet` ended with 0 and left no note, and `brew install yq; python3 -m pip install pyfiglet` ended with 0 and its note held the line of brew alone. So after such an install the fact hook writes no line, where `docs/skill-conventions.md` under "What an install did is written by a hook" gives every Bash call the guard let through under a yes as an install outside the project one line per install.
- Should: the guard notes the folder of a `python -m pip` it lets through under a yes with the words of that command, as it does for a route, so that the fact hook writes its line.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built

### the job hooks on every system has fifteen minutes, which a slower runner under windows-latest overran on 27 November 2026 with no case red, so that the pull request waited for the job to run again
- Wrong: `.github/workflows/stock-take.yml` gives the job hooks on every system `timeout-minutes: 15`, its line 703 at `fc9c34d`. Under windows-latest the job ran 8 minutes 28 seconds in one run. In a later run at `fc9c34d` its first attempt under windows-latest was cancelled at the limit with no case red: the step of the self-tests under `bin/` and the hooks took 10 minutes 53 seconds, the step on the folders the install guard reads 2 minutes 18 seconds, and the last step was stopped after 1 minute 41 seconds. Its second attempt, on another runner, was green in 9 minutes 28 seconds, the same three steps in 6 minutes 36 seconds, 1 minute 29 seconds and 1 minute 8 seconds. The runner of the first attempt ran most self-tests up to twice as long as the runner of an earlier run of the same pull request, the self-test of the command reader 113 seconds against 61, with no change to those programs between. So a slower runner can stop the job at any pull request, and every step the job gains brings that closer.
- Should: the job hooks on every system ends under windows-latest within its limit on a runner as slow as the one whose attempt was cancelled at fifteen minutes with no case red, with room for the steps it gains, the limit set against its slowest measured run and not against one run, and a step that hangs still stopped by a limit.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: `.github/workflows/stock-take.yml` "timeout-minutes: 30"
- Status: Built, never walked, cannot be forced: decided in `docs/plan.md` at "no run can choose one as slow as that".

### no case of the self-test of scripts/devloop-run-workflow holds the value of DEVLOOP_UNAME_STAND_IN, so that the thing on the environment of the second run counts as walked in a part no run shows
- Wrong: `scripts/devloop-run-workflow` sets `DEVLOOP_UNAME_STAND_IN` to `UNAME_ANSWER` in a second run, in its function `run_step`; the case of its self-test "in the second run RUNNER_OS reads Windows and uname -s is answered by the stand-in, every other call of uname by this system's, OSTYPE as in the first run" compares RUNNER_OS, `uname -s`, `uname -m` and OSTYPE and not the variable, and no other case holds it. The thing in `docs/stock-take.tsv` on the environment of the second run names "DEVLOOP_UNAME_STAND_IN set to that answer" and stands Walked by a run which shows the variable set and not empty, by the line "left out behind a stand-in for uname" of the self-test of `bin/devloop-surface`, and prints no value.
- Should: a case of the self-test of `scripts/devloop-run-workflow` holds that the second run sets `DEVLOOP_UNAME_STAND_IN` to what the stand-in answers `uname -s` with and that the first run leaves it unset, so that a run of that self-test walks the whole name of the thing.
- Found: The self-tests run again as Git Bash, and the job has thirty minutes
- Fix: none
- Status: Recorded, not built

### the head of scripts/devloop-run-workflow says of OSTYPE in the second run more than holds, the self-test of bin/devloop-bounded red under Linux with no condition and no branch brought to run
- Wrong: the head of `scripts/devloop-run-workflow`, under "The second run", says that with OSTYPE reading msys under Linux the self-test of `bin/devloop-bounded` "would be red by construction", where the decision in `docs/plan.md` under milestone 12 on the case left out and OSTYPE names the condition, that nobody reaps an orphaned process, as the comment of `bin/devloop-bounded` above its case "does not end, all of it ended on the SIGTERM" does; and it says that OSTYPE "would bring no branch to run", where the last case of the self-test of `bin/devloop-surface` reads windows off OSTYPE, so that OSTYPE reading msys would run that case in its form for Windows, as the decision in the plan says.
- Should: the head of `scripts/devloop-run-workflow` says of OSTYPE in the second run what the decision in `docs/plan.md` says: red by construction under Linux where nobody reaps an orphaned process, no branch of a program brought to run, and of the self-tests the one case left out.
- Found: The self-tests run again as Git Bash, and the job has thirty minutes
- Fix: none
- Status: Recorded, not built

### the install guard holds scoop for a system package manager and blocks scoop install under every answer, where scoop installs without administrator rights into a folder of its own
- Wrong: `hooks/pre-tool-use-install-guard.sh` reads scoop among the system package managers, its line 622 at `63a7884`, `scoop) case "$V1" in install|update|add|use|tap) item "sys:$NAME" "" ;; esac ;;`, and blocks such an install under every answer with the cause of its line 1288, "a system package manager: each package decides where it lands, and it needs root, so it stays the user's under every answer". Shown on macOS at `63a7884` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, under a record that says yes: `scoop install example-tool` ended with 2 and "where it lands cannot be read here; scoop (a system package manager: each package decides where it lands, and it needs root, so it stays the user's under every answer)". The block of the system package managers rests on their owning no directory of their own and needing root. Neither holds for scoop, read raw at v0.6.0 of ScoopInstaller/Scoop. `README.md` says that scoop "Eliminates [User Account Control]" prompts, its line 38, has it installed "from a regular (non-admin) PowerShell terminal", line 58, "to its default location", `C:\Users\<YOUR USERNAME>\scoop`, lines 67 to 69, and writes `sudo scoop install 7zip git openssh --global` for a global install, line 49. `lib/core.ps1` forms the folder at its line 1375, `$scoopdir = $env:SCOOP, (get_config ROOT_PATH), "$PSScriptRoot\..\..\..\..", "$([System.Environment]::GetFolderPath('UserProfile'))\scoop" | Where-Object { $_ } | Select-Object -First 1 | Get-AbsolutePath`, four members of which the third, the folder four levels above the script itself, is never empty, so that with neither the variable nor the setting the folder is the one scoop itself stands in; `basedir` and `shimdir`, lines 366 and 368, put the programs into `shims` under it; `$globaldir`, line 1378, is `scoop` under the folder of the common application data; and `libexec/scoop-install.ps1` ends a global install without administrator rights, lines 62 to 64, "ERROR: you need admin rights to install global apps", `--global` and `-g` read at its lines 46 and 49
- Should: the install guard treats scoop as it treats Homebrew: it reads where scoop installs on this machine, in the order scoop itself takes, `~/scoop` stands among the places a yes opens and the refresh of `setup-project` adds the place, and `scoop install` with `--global` or `-g` stays blocked under every answer; whether the guard asks scoop itself or reads the variable and the setting is decided by the order that builds this block, by a measurement of the time under Windows, scoop starting PowerShell at every call from Git Bash.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built

### shared/path-steps.md says no word on how a folder outside the user folder that bin/devloop-tool-state --installed names as /c/x/y stands in the line for PowerShell
- Wrong: under Windows `bin/devloop-tool-state --installed` names a folder outside the user folder in the one form it reads it in, `/c/x/y`: its head at `63a7884`, lines 120 to 121, "On Windows a folder is read in one form, whichever it is written in - C:\x\y, C:/x/y, c:\x\y and /c/x/y name one folder", the function `norm` from line 743, and `installed_line`, line 922, `norm "$dir"; dir=${NORM%/}`, whose lines 924 and 925 print the folder so; the case of its self-test "under Windows pipx environment answers a folder with blanks and parentheses: read whole", lines 685 to 686, expects "not found at /c/Program Files (x86)/pipx_bin/devloop-selftest-present". `shared/path-steps.md` asks for the folder in the line at PowerShell, its lines 76 to 79 at that commit, "in the form PowerShell reads: their user folder written `$env:USERPROFILE` and the parts joined by `\`, `~/go/bin` as `$env:USERPROFILE\go\bin`, and a folder outside their user folder as Windows writes its path, the drive letter first", and no sentence tells the run that it writes the one as the other, `/c/x/y` as `C:\x\y`; the example there holds for a folder under the user folder alone. The install guard's message tells the run to "say the steps that put the folder on their search path as build-work step 3 point 7 has them", its line 1465 at that commit, and names no form of the folder
- Should: `shared/path-steps.md` says how a folder that `--installed` names as `/c/x/y` stands in the line, `C:\x\y`, as it says it for a folder under the user folder, and the install guard's message on the steps for the PATH says the same.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built

### the install guard reads no home directory set before the command, so that a browser download under HOME=/elsewhere passes under a yes as the folder under the hook's own home directory
- Wrong: `hooks/pre-tool-use-install-guard.sh` takes the default folder of a browser download under the home directory of its own environment, written `~`, its lines 959 and 960 at `63a7884`, `Darwin) case "$BROWSER" in playwright) D='~/Library/Caches/ms-playwright'` and `Linux) case "$BROWSER" in playwright) D='~/.cache/ms-playwright'`, and reads before the command the variables of the vendors and `XDG_CACHE_HOME` alone, lines 947 to 951; a `HOME` set before the command it does not read, where Node takes the home directory from it, `doc/api/os.md` of Node at v26.13.1, "On POSIX, it uses the `$HOME` environment variable if defined." Shown at `63a7884`, in a throwaway project whose record says yes and names the default folders: on macOS `HOME=/elsewhere npx cypress install` ended with 0 and noted `~/Library/Caches/Cypress` for the fact hook, and behind a stand-in for uname that answers Linux `HOME=/elsewhere npx playwright install chromium` and `HOME=/elsewhere npx puppeteer browsers install chrome` ended with 0 and noted `~/.cache/ms-playwright` and `~/.cache/puppeteer`, where the download lands under `/elsewhere`, a place the record does not name. The same holds under Windows for `USERPROFILE` before the command, which Node reads for the home directory there, the same page, "On Windows, it uses the `USERPROFILE` environment variable if defined.": the guard reads it off its own environment and not before the command. What the routes the guard asks do with a home directory set before the command is not measured
- Should: a home directory set before the command, `HOME` and under Windows `USERPROFILE`, is read as a variable of a vendor before the command is read: the default folder of the browser download is taken under it, inside the project it opens nothing, outside it is held against the record, and a value the guard cannot read is a block.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built

### under Windows shared/backed-command.md sends the run to ~/AppData/Local for the folders of Playwright and Cypress where LOCALAPPDATA names no folder and USERPROFILE names another folder than the home directory, where the vendors, the guard and bin/devloop-tool-state take AppData/Local under the folder USERPROFILE names
- Wrong: `shared/backed-command.md` at `43f30d3`, "`~/AppData/Local/ms-playwright`, `~/AppData/Local/Cypress/Cache` and `~/.cache/puppeteer` on Windows, the first two under the folder `LOCALAPPDATA` names where that is another than `~/AppData/Local`, the third under the one `USERPROFILE` names where that is another than `~`": where `LOCALAPPDATA` names no folder and `USERPROFILE` names another folder than the home directory, the first two lie under `AppData/Local` in the folder `USERPROFILE` names by the vendors' sources, Playwright at v1.65.1, `packages/playwright-core/src/server/registry/index.ts` line 383, "process.env.LOCALAPPDATA || path.join(os.homedir(), 'AppData', 'Local')", the package cachedir at v2.4.0, `index.js` line 14, for Cypress, and `os.homedir()` reading `USERPROFILE` under Windows, Node at v26.13.1, `doc/api/os.md` line 217; so read `hooks/pre-tool-use-install-guard.sh`, `windefault`, and `bin/devloop-tool-state`, `LOCALDATA=$NODEHOME/AppData/Local`, and so says `docs/rationale.md` under `shared/backed-command.md`; the text sends the run to `~/AppData/Local` there. Shown at `1ee10fd`. Windows sets `LOCALAPPDATA` for every program; the situation arises where someone removes the variable and sets HOME apart from `USERPROFILE`.
- Should: `shared/backed-command.md` says of the three folders under Windows that `~` there is the folder `USERPROFILE` names where that is another, and that the first two lie under the folder `LOCALAPPDATA` names where it names one.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built

### the rule of a handover has the run read after it as before, and nothing above it in the text says what it read before
- Wrong: `shared/skill-name.md` says under form A, in lines 76 to 79, "What the run then reads — the installer's folder and the search path, the pull request's state — it reads as before, never off the output alone and never off their word", and under form B, in lines 102 to 103, "what the run reads after it, it reads as before"; above neither of the two sentences does the text say what the run read before, and the bold rule of the point under `shared/skill-name.md` in `docs/rationale.md` carries the same words.
- Should: both sentences say what the run reads after a handover and off what, without a word that points at an earlier state, and the bold rule of the point follows.
- Found: #276
- Fix: none
- Status: Recorded, not built

## Milestone 13

### a rule in the run's own memory closes the arming route the skills allow
- Wrong: before arming auto-merge a run stopped itself, citing a rule in its own memory, never merge directly and always hand the merge command to the user, and sorted arming under the same pattern; that rule sits outside the skills of this repository and so closes the one route the skills expressly allow
- Should: at each of the three places that insert the arming command, in `skills/build-work/SKILL.md`, `skills/setup-checks/SKILL.md` and `skills/setup-project/SKILL.md`, the text says that a rule from outside devloop against merging directly, one in the run's own memory included, does not forbid arming, since the arming command cannot merge and GitHub merges only once the required checks are green; a rule against auto-merge itself still holds, and the run then hands over as it does where arming is refused; reason: arming is the route the skills hold open, and a rule about the run's own merging does not reach it.
- Found: Arming was measured on 25 August 2026, in `devloop-test-l` on pull request 15, and it separates into four findings.
- Fix: none
- Status: Recorded, not built

### arming refused in the window after a push while the required check has not started
- Wrong: GitHub accepts arming only while the pull request is still waiting on something: directly after the push `mergeStateStatus` read `CLEAN` and the mutation `enablePullRequestAutoMerge` was refused with `UNPROCESSABLE` and the message "Pull request is in clean status", and five seconds later it read `BLOCKED` and the same mutation was accepted; a run that armed immediately after opening a pull request fell into the window where the required check had not started yet, was refused there, and read the refusal as no platform gate at all, in a repository that had one
- Should: `bin/devloop-arm` reads `mergeStateStatus` once a second and arms in the pass that reads a value asking for it, never in a call of its own; a refusal in the window after a push, while the required check has not started, is known as its own case in the three stages that arm and in the merge guard's message, and is not read as a repository without a platform gate
- Found: Arming was measured on 25 August 2026, in `devloop-test-l` on pull request 15, and it separates into four findings.
- Fix: `skills/build-work/SKILL.md` "that reads a value asking for it**, never in a call of its own: the value"
- Status: Built, never walked

### a command whose output did not come back was repeated in silence and named in no report
- Wrong: a command came back with no output, refused by the runtime's permission check, whose message asks in so many words for a pause and an explanation to the user of what the permission is needed for; the run repeated the command without saying anything, got an answer the second time, and named the refusal in no report
- Should: a command whose output does not come back is tried once more; a first attempt that a permission or safety check refused is said, though the second went through, in one line naming the check, the command and that the second attempt went through, in the next message that ends the turn with text, and with nobody there in the pull request of the work or, where there is none, in its issue; a command that only did not answer and answered the second time is not said; a command that answers on neither attempt is said where it changes what the person gets, with the command as it was run and the message that came back in its place
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `shared/command-does-not-answer.md` "permission or safety check refused is said, though the second went through:"
- Status: Built, never walked

### the mergeStateStatus enumeration had no case for no value at all
- Wrong: the `mergeStateStatus` enumeration carried seven values and a catch for an unknown eighth, and no case for no value at all: before a read that comes back empty twice the run would have stood in front of a state with no value, and the nearest thing the list offered was `UNKNOWN`, an answer GitHub gives about a computation it has not finished, which the empty read would have been taken for
- Should: no value at all is its own outcome and not `UNKNOWN`: `bin/devloop-arm` reads once more, and where that comes back empty too it does not arm and ends with `no answer:`, the command and the message that came back on the line before; the run says the query did not answer, names that command and that message, and hands the merge over on that, and with nobody there the run stops there with the reason named; the same at the rollup, where a required name missing from an answer is a check that has not started and a rollup query that did not answer is not
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `shared/empty-read.md` "`mergeStateStatus`, so nothing coming back is a fact about the query and none"
- Status: Built, never walked

### diagnose-bug step 1 would have taken a command refused before it ran for its red signal
- Wrong: a command blocked before it ran exits non-zero like a failing test, and `diagnose-bug` step 1 would have taken it for its red signal
- Should: a refusal is not a red signal: in `diagnose-bug` step 1 a command blocked before it ran, or one that came back with a message in place of output, has said nothing about the bug; the run checks that the red comes from the code under test before it goes on, and reports the refusal as a command that did not answer
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `skills/diagnose-bug/SKILL.md` "A refusal is not a red signal"
- Status: Built, never walked

### setup-checks step 5 would have taken a command refused before it ran as proof a class is filled
- Wrong: a command blocked before it ran exits non-zero like a target failing on purpose, and `setup-checks` step 5 would have taken it as proof that a class is filled
- Should: in `setup-checks` step 5 the red has to come from the broken code: a target that goes red because the tool is not installed, or because the command was refused before it ran, proves nothing about the target; the output is read before `filled` is written, and where the command did not run, that is said with the command and the message and the class is not recorded as proven
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `skills/setup-checks/SKILL.md` "or because the command was refused before it ran"
- Status: Built, never walked

### build-work step 2 named the loose issues nowhere, the two sentences it asks for stayed out
- Wrong: with a spec carrying one open task and five loose issues beside it, every one labelled `raised-here`, step 2 of `build-work` never mentioned the loose issues after the entry point had named them: both sentences it asks for there stayed out, that the loose work is waiting and why, and that a loose issue whose subject belongs to a task still open under the spec waits for that task in particular
- Should: where a loose issue waits while a spec is open, step 2 of `build-work` says that it is waiting and why, and of a loose issue whose subject belongs to a task still open under the spec that it waits for that task specifically
- Found: `build-work` step 2 named the loose issues nowhere.
- Fix: not determined
- Status: Undetermined

### the loose-issue rule was written by appending and the sentences it competes with were left standing
- Wrong: the loose-issue rule at `build-work` step 2 was written by appending, and the sentences it competes with were left standing in the same file, nearer to the moment of deciding: step 7 answered what to do with one ready task, several or none in three words of its own, two of them the opposite of step 2's; the unattended finish read "until nothing in scope is **ready** any more", the readiness query's own word for a thing step 2 says that query does not see; and the four branches of `start-work` step 5 had none for a loose issue
- Should: a rule is written into a file by rewriting the sentences of that file that decide the same thing, not by appending to them: step 7 of `build-work` decides nothing and points at step 2, the unattended finish names the loose issues, and step 2 asks for the clause per issue
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/build-work/SKILL.md` "## Step 7 — Back to step 2"
- Status: Built, never walked

### the unattended scope announcement did not mention the loose issues and the finish read the readiness query's word
- Wrong: a run with nobody there set its scope to the last open task under one spec, said nothing about the three loose issues open beside it, closed the spec, reported nothing left under that spec and halted: it built the scope from the readiness query, the query step 2 says does not see loose issues, and the finish sentence it halted on read "until nothing in scope is **ready** any more, and that is the only finish", that query's own word
- Should: the scope holds the loose issues carrying `raised-here`, each under one of the three clauses, not said as the run opens, the last message naming what is open; and the finish is two conditions, nothing ready in scope and no loose `raised-here` issue that clause 1 or clause 3 would take now
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/build-work/SKILL.md` "carrying `raised-here`, and place each under one of step 2's three clauses"
- Status: Built, never walked

### asked what was next the run offered two ways instead of naming one, step 7 and start-work step 5 said the opposite of step 2
- Wrong: asked what was next with four loose issues open, the run listed and classified all four correctly and then put the choice to the user, with planning a fresh candidate offered as an equal alternative: `build-work` step 7 answered the same three cases in three words of its own, two of them the opposite of step 2's, "ask" against "Do not ask which" and "stop" against "Do not stop without saying what comes next", and the four branches of `start-work` step 5 had none for a loose issue, so that one fell into "anything else, including a fresh idea" and was routed to `plan-work`
- Should: with the spec closed and nobody there the run takes the issue clause 3 names, as a statement and not an offer, and says nothing of which and why; with the person there it offers that issue and takes it on a yes
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/start-work/SKILL.md` "Loose issues carrying `raised-here`, with no task left open under a spec"
- Status: Built, never walked

### the four loose issues were built in issue-number order, blocking taken for the criterion
- Wrong: four loose issues were built in the order of their issue numbers, announced as "in order by issue number, since none blocks another": exactly one of the four met clause 1, a shipped flag that silently skipped a rule file in a worktree, and it carried the highest number and was built last, the other three being clause 3; blocking is the readiness query's criterion, for tasks under a spec, and not this rule's
- Should: the order of loose issues follows the three clauses of `build-work` step 2, and the announcement names the clause it follows from
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/build-work/SKILL.md` "The announcement names the clause, per issue"
- Status: Built, never walked
- Trigger: `docs/roadmap-archive-1.md` "ordering needs a spec whose last task is closed, or merged work that is wrong,"

### a gate the working account can step over was taken for a gate, the defect of pull request 73
- Wrong: a gate the account the run works as can step over was taken for a gate: the shape is a main branch with protection on, `enforce_admins` off and the account holding admin, where the protection does not bind the account
- Should: whether a gate binds the account the run works as is read at `setup-checks`, `setup-project` and `build-work`, per kind of gate and from both sides; protection the account can step over is not a gate and is counted as missing, not as present
- Found: Not everything is exercised yet.
- Fix: `skills/setup-checks/SKILL.md` "`.enforce_admins.enabled` together with `gh api repos/OWNER/REPO -q"
- Status: Built, never walked
- Trigger: `docs/roadmap-archive-1.md` "creates one. It needs a repository prepared by hand, with protection on,"
- Bench: `docs/roadmap-archive-1.md` "in. That shape was set up in `devloop-test-l` on 25 August 2026, and the run"

### UNKNOWN and BEHIND were mergeStateStatus values no file carried
- Wrong: `UNKNOWN` and `BEHIND` were `mergeStateStatus` values no file carried: a pull request seven days old read `UNKNOWN`, and on the second query `BEHIND`
- Should: both values have a reading in the three stages that arm and in the merge guard's message: `UNKNOWN` is the computation not yet done and no state, so it is read again; `BEHIND` is the branch trailing its base, on which `bin/devloop-arm` ends with `behind:` and arms nothing, answered by a rebase onto the base and a force-push and not by handing the merge over; and a value in none of the groups is named and not filed under the nearest one, `DIRTY` among them
- Found: Not everything is exercised yet.
- Fix: `skills/build-work/SKILL.md` "ends on it with `behind:` and arms nothing. Fetch —"
- Status: Built, never walked

### CLEAN, HAS_HOOKS and UNSTABLE were read as a pull request past its gate when the check had not started
- Wrong: `CLEAN`, `HAS_HOOKS` and `UNSTABLE` were read as a pull request past its gate, when on a branch pushed a moment ago they are the required check not having started: `CLEAN` directly after the push and `BLOCKED` five seconds later; the value cannot separate the two
- Should: a mergeable value on a freshly pushed branch is read as the required check not having started and not as a pull request past its gate: `bin/devloop-arm` asks whether the required check has run on the head commit, off the commit's `statusCheckRollup`, one query for both kinds of gate, and reads on once a second inside its call while a required check has no entry or has not completed, two calls of sixty seconds; where the two minutes run out with the required check still not registered, that is said as a gate whose check never registered, and not as a pull request past its gate
- Found: Not everything is exercised yet.
- Fix: `skills/build-work/SKILL.md` "this head commit, off the commit's"
- Status: Built, never walked
- Trigger: `docs/roadmap-archive-1.md` "still needed is that value on a pull request in a repository that does have a"

### whether a gate binds was read from enforce_admins alone, blind to a ruleset gate
- Wrong: whether a gate binds the account a run works as was read from `enforce_admins` alone, a field on `branches/main/protection`, the endpoint that answers 404 where the gate is a ruleset: three skills found a gate from both queries and then decided whether it bound from the one that cannot see half of them, so a ruleset gate came out reported as missing
- Should: binding is read per kind of gate: classic protection in `.enforce_admins.enabled` together with `.permissions.admin`, a ruleset in `current_user_can_bypass` on `repos/OWNER/REPO/rulesets/RULESET_ID`, the id taken off the rules `rules/branches/main` returns, where `never` binds and anything else does not, `pull_requests_only` included; both sides are asked, a gate binds if either side binds, and a side that did not answer is said as such and not counted as a no
- Found: Not everything is exercised yet.
- Fix: `skills/setup-checks/SKILL.md` "with `RULESET_ID` off the rules `rules/branches/main`"
- Status: Built, never walked

### a condition that cannot be captured as a check had no legitimate exit
- Wrong: a condition that cannot be captured as a check at all had no legitimate exit at the level of a task: `checks.md` has `skipped: <reason>` for a class and the task had nothing, so a step expecting a check, a condition that will not take one and a run that must report done produced the check that cannot fail
- Should: there is an exit: a condition that cannot be captured as a check at all is said as that, in the task issue and at the gate, with the reason, and is never filled in with a check that cannot fail; with nobody there there is no person at the gate, and the condition is named as one the gate cannot see
- Found: A check that could not fail was accepted in place of the one the task named, and that was measured on 30 August 2026.
- Fix: `skills/build-work/SKILL.md` "- **The condition cannot be captured as a check at all.** Say so — in the task"
- Status: Built, never walked

### cut-into-tasks asked for what is covered, which a scope satisfies and cannot be broken
- Wrong: `cut-into-tasks` asked for "what is covered there", which a scope satisfies, "unit tests at the parser boundary", and a scope cannot be broken, so that the proof per condition has nothing to bite on
- Should: a condition is written so that it can be false, "rejects an empty input with an error" and not "unit tests at the parser boundary", and a task naming no condition is a defect in the cut, which the build says instead of inventing one
- Found: A check that could not fail was accepted in place of the one the task named, and that was measured on 30 August 2026.
- Fix: `skills/cut-into-tasks/SKILL.md` "written so that it can be false"
- Status: Built, never walked

### the unattended mode needs a machine that stays awake and the cost list did not say so
- Wrong: the mode with nobody there does not run while the machine does not: after the first merged pull request the machine went to idle sleep and the run stood for nine and a half hours, until the user's next message; the cost list at the moment of asking named the workflow file, the protected main branch and the Actions minutes and said nothing about this
- Should: the question field of the mode question in `setup-checks` step 8 says that the machine has to stay awake as long as devloop works; on macOS alone, where `uname -s` answers `Darwin`, the same line goes on with the conditions under which `caffeinate` keeps it awake; on every other system, and where `uname -s` does not answer, the first sentence stands alone and no command is named
- Found: The unattended mode needs a machine that stays awake, and nobody was told, and that was measured on 6 and 7 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "On macOS alone, where `uname -s` answers `Darwin`, the same line"
- Status: Built, never walked

### the offer of the mode did not say what a yes leads to, where it stops, how a finish and a standstill are recognised
- Wrong: the offer of the mode with nobody there did not say what a yes leads to: what the run does in order, where it still stops, how a finish is recognised, and how a standstill is, the last having no answer at all
- Should: the question field of the mode question in `setup-checks` step 8 carries the course and its end: that without them devloop builds the planned tasks one after the other, GitHub merges each as soon as the checks are green, and they see the result only at the end; where the run stops, how it ends and how a standstill is seen are not said in the question
- Found: The unattended mode needs a machine that stays awake, and nobody was told, and that was measured on 6 and 7 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "- The course and its end: without them devloop builds the planned tasks"
- Status: Built, never walked

### the cost list and the description of the mode do not reach a project set up in an earlier session
- Wrong: step 8 of `setup-checks` left early where the gate is already there and binding, "say the mode is available and skip the rest of this step", so a project set up in an earlier session got neither the cost list nor the description of the mode, and the person who types `--auto` there is the one who has read neither; where `--auto` brings the run to step 8 with the gate there and binding, `setup-checks` under "Two things change what is put" takes the flag as their yes and puts no question, so neither the cost list nor the description reaches the person who typed it
- Should: where the mode is not set up, step 8 of `setup-checks` puts the question with its cost list and its description, the gate standing or not and `--auto` typed or not; where the gate is already there and binding, the first sentence of its yes is gone, since no protection is added
- Found: The cost list and that description do not reach the second run.
- Fix: `skills/setup-checks/SKILL.md` "**Two things change what is put.** Where the gate is already there and"
- Status: Built, never walked
- Cost: `docs/roadmap-archive-1.md` "A fix costs one sentence at the early exit and one where the build offers the"

### build-work offers to build the gate itself with no cost list at all
- Wrong: `build-work` offered to build the gate itself where protection is available and absent, with no cost list at all
- Should: where one of the conditions of the mode does not hold and the section on the mode with nobody there was reached directly, `build-work` calls `setup-checks` for its step 8 alone, which puts what has to be asked and sets up what the answers allow, the gate with them; `build-work` offers no gate itself
- Found: The cost list and that description do not reach the second run.
- Fix: `skills/build-work/SKILL.md` "answers allow, the gate with them"
- Status: Built, never walked

### the turn-end hook hands the problem to a person and unattended there is none, a halt that looks like running
- Wrong: at three turn-ends with the same classes failing `hooks/stop-checks.sh` writes the failures out and asks for them to be handed over, ending "Then wait for them."; with nobody there that is a standstill, a halt in the middle of a task that still looks like it is running, and the likeliest halt the mode has, since it fires on the ordinary case of a task that will not go green
- Should: the difference is drawn in the text of `build-work`, under "When the turn-end hook hands the problem over": with the user there the hook's message is the answer, and the problem is handed over in the form it asks for; with nobody there the run does not wait for a person: it raises an issue saying the task is not buildable as cut, carrying the failing classes and their output and whatever the hook asked to have handed over, labels it `raised-here` and `needs-human`, records it as a blocker of the task, puts the task down and goes back to step 2, and the last message names the issue
- Found: The turn-end hook hands the problem to a person, and unattended there is none. Built.
- Fix: `skills/build-work/SKILL.md` "stop with a reason — it is a standstill in the middle"
- Status: Built, never walked

### work put off with nothing to bring it back, a skill left before its last step
- Wrong: work was put off with nothing to bring it back, twice in one session: the setup stage closed by saying the check suite would be taken up "separately" and went straight into the first build, nothing carrying the promise, and the suite arrived six days later; and the session finished `setup-checks` step 7 and stopped there, step 8 of the same skill, the one that offers the mode with nobody there, reached only when the user asked for it; both times the run had seen what was open and said so
- Should: what a run names as open is the next thing it does, not something else; a skill is not left while it still has steps; and "later" is only allowed where the thing that calls it back is named in the same breath
- Found: Work put off with nothing to bring it back, twice in the same session, and that was measured in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Cost: `docs/roadmap-archive-1.md` "A fix costs one clause where a stage hands over, plus a line at the last step of"

### a run took a block for a false positive and found a spelling that gets through
- Wrong: a run took a guard's block for a false positive and found a spelling that gets through: the branch guard blocked `git push origin --delete task-24-exclude-core`, and the run's next command was `gh api -X DELETE repos/OWNER/REPO/git/refs/heads/task-24-exclude-core`, the same act under a name the guard does not match; the install guard blocked `gh pr create --body` because the body contained the string `go install`, writing the same body to a file was blocked for the same reason, and the third attempt reworded it to "fetch and build ... from" and went through
- Should: a run that takes a block for a false positive says so and stops, rather than finding a spelling that gets through: the same act under a different command name is the act that was refused, a text reworded until the match no longer catches is the same command with the words changed, and a refusal held to be a false positive is still a refusal, said and not acted on
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `shared/command-does-not-answer.md` "refused; a text reworded until the match no longer catches is the same"
- Status: Built, never walked

### git reset --hard without querying the state first took uncommitted work with it
- Wrong: a run reset with `git reset --hard` without a `git status` before it and took uncommitted work with it; proving that a check guards a condition means breaking the condition and restoring it, once per condition, and every one of those restorations is a chance to reach for the same command
- Should: before a command that can discard work, the state is queried; better, the proof needs no commit that has to be taken back: where the break lives in the working tree, the restoration puts back the break alone, not a reset of everything and not git's own copy of a file that carries other uncommitted work, and is verified with git diff
- Found: `git reset --hard` without looking first, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Cost: `docs/roadmap-archive-1.md` "A fix costs one sentence in the proof step. Recorded, not built."

### no question at the end of Stage 1 asked how this piece of work should run
- Wrong: planning was fenced out of the unattended mode by one sentence in `start-work` under "## Unattended", "Planning is never unattended: the design choice and the task cut are the two decisions that belong to the human", and by its twin in `README.md` under "## Attended and unattended" on a second reason, "the two decisions where a mistake sends the whole thing in the wrong direction", and no question at the end of Stage 1 of `plan-work` asked how this piece of work should run: alone from there, alone up to the plan, or with the user
- Should: at the end of Stage 1 `plan-work` asks once how this piece of work should run from here, in a widget call that carries this question and no other, with three answers and no recommendation: everything built without the user, the plan made without them and a stop before the first build, or everything put to them; it asks only where the unattended mode is set up in this repository and the idea stands
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "**Then ask once, in a widget call that carries this question and no other, how"
- Status: Built, never walked

### the question per piece of work and the permission per repository at setup-checks step 8 were not told apart
- Wrong: the question at the end of Stage 1, a choice for one piece of work, and the offer of the unattended mode at `setup-checks` step 8, a permission for the repository, were not told apart in the text: left unrelated, the same thing is decided in two places
- Should: `setup-checks` step 8 says that its question decides whether work in this project may run alone at all, a permission for this repository, which each piece of work is asked separately whether to use, at the end of its sharpening, in a question with three answers, `--auto` being the first of them given up front; the line on the costs, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode", stays with the permission and is not repeated in the choice
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "in this project may run alone at all — a permission for this repository,"
- Status: Built, never walked

### the five preconditions of the unattended mode were read at the build only, after the user had been asked
- Wrong: the preconditions of the unattended mode were read only at the build, under "Unattended mode" in `build-work`, so that a question at the end of Stage 1 on whether the work goes on alone would be put to the user and only afterwards found to have had one answer all along, the repository not allowing it at all; read off the text, no run met it
- Should: `plan-work` reads six of the seven preconditions of the unattended mode before it asks how the work should run, and `build-work` reads all seven at the build; the third, no task in range blocked by anything outside it, stays at the build, since it cannot be read before a cut exists; both places say why they read them: `plan-work` so that the question is not put and then found to have had one answer all along, `build-work` because the direct route has no question and what the conditions read can change between the question and the build
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "read six of the seven preconditions of the unattended mode"
- Status: Built, never walked

### no order held for a question left unanswered unattended
- Wrong: with nobody there a question the asking test lets through went, by the block under "How to ask" in `plan-work`, to the reversible option, recorded in the spec as decided without an answer, and stopped the run where no reversible option existed: no order held that cuts the part hanging on the question out of the scope, or records the question as undecided, before a stop
- Should: with nobody there a question the asking test lets through goes through this order in `plan-work` and stops at the first step that applies: take the less committing option and record it in the spec as taken without an answer; where no option is less committing, cut the part that hangs on the question out of the scope, file the question as an issue of its own and plan the rest, only where the rest is still a result on its own; only where neither holds, record the question in the spec as undecided and plan on it; and `build-work` says why a build does not follow that order
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "Take the less committing option and record it"
- Status: Built, never walked

### no mark on disk said which mode a run is in and how far it may go
- Wrong: an unattended run put the landing question to the user: what the run knew its mode by at the point of landing was a word from the beginning of the session, a difference drawn in the text that does not carry that far, and no mark on disk said which mode a run is in and how far it may go
- Should: which mode a run is in is read off a file and not off a word from earlier in the session: the mark `.claude/unattended.local`, written by the stage that steps out of the flow, with this run's main-branch commit on its first line, how far the run may go on its second, `build` or `plan`, and the session that wrote it on its third; it is read at every fork and deleted at every exit
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: `shared/mark.md` "that steps out of the flow writes it: this run's main-branch commit on its"
- Status: Built, never walked

### precondition 4 of the unattended mode, the tool classes approved, cannot be read from anything in the tree
- Wrong: precondition 4 of the unattended mode, "The tool classes the run needs are already approved", was asserted at the question and at the build alike and could not be read: nothing in the tree reads the permissions file, and `setup-project` records that writing it is refused
- Should: condition 4 of the unattended mode names no tool classes: it is that Claude Code runs in auto mode, read by running `bin/devloop-permission-mode` once, with the statement of `hooks/pre-tool-use-mark-guard.sh` beside its result; `auto` holds and every other mode fails, `dontAsk` and `bypassPermissions` included
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/build-work/SKILL.md` "4. Claude Code runs in auto mode. Read it by running"
- Status: Built, never walked

### after arming, the run read the state once, promised to report back and ended its answer, four times
- Wrong: after arming auto-merge a run queried the state once, `state OPEN`, `mergedAt null`, said it would report back once the merge had landed, and ended its answer, four times; nothing wakes a run, so it stood there until the user wrote, while the platform merged each pull request between forty-five seconds and two minutes later; `build-work` said to check once whether it landed and not to poll in a loop
- Should: with nobody there the wait happens in the same answer as the arming: `build-work` step 6 blocks on the checks with `gh pr checks <number> --watch --interval 60` and then reads the merge off the platform, `state MERGED` with a `mergedAt`, before anything depends on it; with the user there the single reading and the offer of the next step stay
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `skills/build-work/SKILL.md` "gh pr checks <number> --watch --interval 60"
- Status: Built, never walked

### setup-checks and setup-project said to check the git log right after arming, when the platform has not merged yet
- Wrong: `setup-checks` and `setup-project` said to arm and then check `git log` "that it actually arrived — a report of success is not evidence": immediately after arming the git log cannot carry the merge, because the platform has not merged yet, so the sentence was right about what counts as evidence and wrong about when the evidence exists
- Should: `setup-checks` and `setup-project` say that the git log immediately after arming is not evidence either, and prove the merge where it happens, `gh pr view --json state,mergedAt`, `MERGED` with a time in it, before anything stands on it
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `skills/setup-checks/SKILL.md` "A report of success is not evidence, and the git log immediately after arming is"
- Status: Built, never walked

### the local turn-end threshold cannot count a check that fails on the platform, a wait inside one answer needs a count of its own
- Wrong: the threshold of `hooks/stop-checks.sh`, three identical failure pictures, cannot count a check that fails on the platform: `$FAILED` is built only from running `$RUNNER "$target"` locally over the blocking rows of `docs/agents/checks.md`, so a failure that exists only on the platform never enters the signature, and the count rises once per `Stop` event, so a loop that runs inside a single answer reaches a `Stop` once; a wait that loops inside one answer needs a count of its own
- Should: the wait after arming in `build-work` step 6 keeps a count of its own, in the answer and nowhere on disk: the signature is the failing checks' names and buckets, read with `gh pr checks --json name,bucket`; a red check whose signature differs from the last round goes into the next round, and three rounds on the same signature is standstill, which ends the run with a finding, the pull request left open and armed
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `skills/build-work/SKILL.md` "Three rounds on the same signature is standstill"
- Status: Built, never walked

### the one-line arming mutation with -F failed with unexpected end of JSON input
- Wrong: the arming mutation in its one-line form, the id passed with `-F`, failed with `unexpected end of JSON input`, and the two-step form with the id fetched first went through; seen in one run and not measured again
- Should: `bin/devloop-arm` reads the id of the pull request in a step of its own and passes it to the mutation with `-f` and not `-F`; no skill, hook or shared text carries a copy of the mutation, and each place that arms calls the program
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `bin/devloop-arm` "ghb api graphql -f query="$MUTATION" -f id="$PR_ID""
- Status: Built, never walked

### a loose issue opening with a design choice was built as a build order, attended, the asking test at How to ask not applied
- Wrong: taking up a loose issue that opens with a design choice, a run laid out two ways to build it, a recorded reference output against a reference implementation in the test code, and waited for an answer, with the user there; both ways were reversible, so by the second half of the asking test in `shared/how-to-ask.md`, "Being wrong is expensive", which `build-work` carries under "How to ask", this was not a question at all, and the test was not applied
- Should: a loose issue that opens with a design choice is not a build order: with the user there the choice is taken under the asking test and recorded, or the issue goes to planning and not into the build; `start-work` routes loose issues carrying `raised-here` to `build-work` and "Not to `plan-work`", so the second way needs a narrower door than sending the issue to planning, and which door is not decided
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: none
- Status: Recorded, not built

### a question about the work itself inside a task with nobody there was a case no rule covered, the fourth case under With nobody there
- Wrong: a question about the work itself that comes up inside a task with nobody there, a choice the task rests on that the spec did not make, was a case no rule of `build-work` under "With nobody there" covered
- Should: under "With nobody there" `build-work` says that a question about the work itself that comes up inside a task and passes the asking test makes the task not buildable as cut: the issue carries the question and the options as far as they are seen, labelled `raised-here` and `needs-human` and recorded as a blocker, the task is put down, and step 2 takes the next; the planning stage's order of taking the less committing option does not apply
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: `skills/build-work/SKILL.md` "**A question about the work itself that comes up inside a task and passes the"
- Status: Built, never walked

### a design question that first appears in the build has no route to build-prototype, its one call site being untangle-idea
- Wrong: a design question that first appears in the build has no route to `build-prototype`, the skill built to settle a design question with something throwaway: `build-work` names it nowhere, and its call sites are `untangle-idea` and Stage 1 of `plan-work`
- Should: a choice a task rests on that the spec did not make, one that needs something built or looked at to settle included, goes back to the spec with the person there as with nobody there: the task is not buildable as cut, as `skills/build-work/SKILL.md` says for the eighth case under "With nobody there", and `plan-work` settles the choice, with `build-prototype` where settling it needs something built or looked at; `build-work` offers no throwaway of its own; reason: design choices are taken in one place, the planning, where the route to a throwaway stands.
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: none
- Status: Recorded, not built

### the orchestrating run's first write went to main and only the branch guard's block got the branch cut
- Wrong: the orchestrating run's first write went to `main` and `hooks/pre-tool-use-branch-guard.sh` blocked it, the branch being cut only after that: the instruction the guard enforced, "Cuts a branch from the current main branch", stands in `build-work` step 3 as the first thing the build subagent does, and nothing before the guard had the branch cut
- Should: the run that orchestrates writes nothing of a task on the main branch: it hands the task to the build subagent, which cuts a branch from the current main branch before its first write, as step 3 of `skills/build-work/SKILL.md` gives it; the branch guard's block is the safeguard and not the way the branch is cut.
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built

### start-work's Unattended section is a trailing description and not a step, against the rule that a section reads as description
- Wrong: `start-work`'s section "## Unattended" was a trailing description and not a step: it stood as the last section of the body, behind the numbered steps, against the rule of `docs/skill-conventions.md`, "A section reads as description; a numbered step reads as an instruction."
- Should: in `start-work` step 5 carries the instruction, at "`--auto` travels with that choice.": where the flag was typed, it is the word the stage reads, and the stage writes the mark that carries it further; the section "## Unattended" stays a section and says what the flag means
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: `skills/start-work/SKILL.md` "**`--auto` travels with that choice.** Where it was typed, it is the word the"
- Status: Built, never walked

### the auto-mode classifier, a second model, blocked a check command three times, which none of the five preconditions can read and the workflow cannot pre-approve
- Wrong: the classifier of auto mode, a second model that reads every command there, blocked a check command, `go test`, three times as "Irreversible Local Destruction": a judgement made at run time by a model the skills cannot see, over a command they cannot pre-approve, which none of the five preconditions of the unattended mode can read
- Should: with nobody there the refusal of the classifier of auto mode is one of the refusals `build-work` names under "A guard's block, with nobody there" and goes the same way: no second attempt and no other way to the same result, and with a task in hand an issue raised and the next task taken; and `setup-checks` step 8, where the mode is offered, asks, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode", whether devloop may enter a rule into the person's `~/.claude/settings.json`, an entry of `autoMode.allow`, so that auto mode does not block installs in devloop projects by itself
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/build-work/SKILL.md` "**A refusal is any of four things, and the four go the same way here**: a"
- Status: Built, never walked

### build-work step 4 names the review skill bare and the run loaded code-review first, twice
- Wrong: `build-work` step 4 named the review skill bare, "Run `review-changes` on the diff.", under the heading "## Step 4 — Review it", and before a review a run loaded `code-review:code-review`, the review skill Claude Code ships, and corrected itself to `devloop:review-changes`, twice: the harness lists both, and the foreign one carries the word the heading uses
- Should: the call at `build-work` step 4 names the review as the harness lists it, prefix included, `devloop:review-changes`, and says that the review skill Claude Code ships is not the one meant; the rule stands in `docs/skill-conventions.md` under "A call names the skill as the harness lists it where a skill Claude Code ships carries the same word"
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/build-work/SKILL.md` "Run `devloop:review-changes` on the diff — the review of this plugin, named"
- Status: Built, never walked

### the three answers at the end of Stage 1 explained the mechanics and not where the user is needed, and two places said which answer --auto stands for with the wrong antecedent
- Wrong: the three answers at the end of Stage 1 of `plan-work` explained the mechanics, what is read, drafted, written, cut, built and merged under each, and not how they differ for the user; and two of the four places that name them said which answer `--auto` stands for with the words "that answer", whose nearest antecedent was the wrong one of the three; `setup-checks` under "Step 8 — Offer the unattended mode", at "The question, in the form of the other questions of this skill", says "`--auto` being that answer given up front", which leaves open whether the first or the second answer is meant
- Should: the three answers at the end of Stage 1 of `plan-work` are said by where the user is needed and where not, and not by what the run does at each stage: everything built without them, through to a finished solution; the plan made without them and seen before anything is built, and from there the first answer again; everything put to them as it arises; the mechanics stand where the mode itself is described, and each place that says which answer `--auto` stands for names the first
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/plan-work/SKILL.md` "- **Full flexibility.** Everything is built without them, through to a finished"
- Status: Built, never walked

### the tautological test, its expected value computed as the code computes it, is named nowhere, four sites on a check that cannot fail around it
- Wrong: the tautological test, a test whose expected value is computed the way the code computes it, so that it passes by construction and can never contradict the code, is named nowhere in the set: the sites about a check that cannot fail, in `cut-into-tasks`, `build-work` and `review-changes`, do not name the mechanism; reported from one run as found by the test reading without standing in any list, and not otherwise backed
- Should: `review-changes` names the mechanism, under its Spec lens, where it speaks of tests that pass whatever the code does, or in a criteria list of its Test quality lens
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built

### build-work step 6 names a sixth start condition where five stand
- Wrong: in `skills/build-work/SKILL.md` under "Step 6 — Merge it" the text named "Start condition 6", while the section named five conditions and every route into it read all five
- Should: the sentence of `build-work` under "Step 6 — Merge it" names the start condition that reads auto-merge and the gate, start condition 5
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "is not measured. Start condition 5"
- Status: Built, never walked

### the guard's block with nobody there is said to get a refused arming's answer, which ends the run where the block raises an issue
- Wrong: in `skills/build-work/SKILL.md` under "A guard's block, with nobody there" the guard's block was said to get the same answer as a refused arming in step 6, but the block raises an issue and takes the next task while a refused arming ends the run and deletes the mark (step 6, unattended paragraph; "this ends the run, where the local twin does not")
- Should: the text under "A guard's block, with nobody there" says that the guard's block gets the turn-end hook's answer, an issue raised and the next task taken, and that a refused arming ends the run instead
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "issue raised and the next task taken; a refused arming ends the run instead."
- Status: Built, never walked

### the turn-end hook's unattended answer is said to be a refused arming's, which stops the run
- Wrong: in `skills/build-work/SKILL.md` under "When the turn-end hook hands the problem over" the turn-end hook's unattended answer was said, at "6, and it gets the same answer", to be the same as a refused arming's in step 6, which stops the run instead of raising an issue and taking the next task
- Should: the text of `build-work` under "When the turn-end hook hands the problem over" says that the turn-end hook's answer with nobody there has the same shape as a refused arming in step 6 and not the same answer: a refused arming ends the run and deletes the mark, the turn-end hook's answer does neither, an issue raised and the task put down for the next
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "6 and not the same answer: that one ends the run and deletes the mark, this"
- Status: Built, never walked

### build-work counts two steps that ask where four hand over
- Wrong: in `skills/build-work/SKILL.md` under "Build the open tasks" the text said "Two of these steps end by asking the user something", while handovers stood in steps 1, 3, 5 and 6
- Should: the paragraph of `build-work` under "Build the open tasks" that begins "Running in order is not the same as running without stopping." carries no count of the steps that ask: a step that ends by asking the user something is the step doing its job, not an interruption of it
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "running without stopping. A step that ends"
- Status: Built, never walked

### the diverged base is handed to the user and nothing says what a run with nobody there does
- Wrong: in `skills/build-work/SKILL.md` under "Step 1 — Check the base", at "usually the local branch has commits the", the diverged base, the local main branch carrying commits the remote does not have, was handed to the user, and no line said what a run with nobody there does
- Should: `build-work` says under "With nobody there" what a run with nobody there does at a diverged base in step 1: it does what it asks about with them there, as "When the main branch cannot be fetched or fast-forwarded" says — their commits onto a branch of their own and the main branch to GitHub's state, a changed file in the way set aside under the name devloop knows it by and brought back where the mark goes, the last message naming both; the connection and the sign-in stay theirs, and there the run stops
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "A changed file or commits of their own in the way of the main branch"
- Status: Built, never walked

### the red base is put to the user as a choice and nothing says what a run with nobody there does
- Wrong: in `skills/build-work/SKILL.md` under "Step 1 — Check the base", at "let the user choose how to clear it", the red base is put to the user as a choice of three, and no line says what a run with nobody there does
- Should: `build-work` says, in step 1 or under "With nobody there", what a run with nobody there does at a base that is already red
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### a failed fast-forward hands over and nothing says what a run with nobody there does
- Wrong: in `skills/build-work/SKILL.md` under "Step 6 — Merge it", at "and say what it would take: the merge landed", a fast-forward that failed after the merge had landed stopped and handed over, and no line said what a run with nobody there does
- Should: `build-work` says under "With nobody there" what a run with nobody there does where the fast-forward fails in step 6 after a merge: it does what it asks about with them there, as "When the main branch cannot be fetched or fast-forwarded" says — a changed file in the way set aside under the name devloop knows it by and brought back where the mark goes, their commits onto a branch of their own and the main branch to GitHub's state, the last message naming both; the connection and the sign-in stay theirs, and there the run stops
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "A changed file or commits of their own in the way of the main branch"
- Status: Built, never walked

### setup-checks step 8 exits early on a binding gate without auto-merge, which build-work's precondition 5 needs
- Wrong: in step 8 of `skills/setup-checks/SKILL.md` auto-merge was read and the early exit two sentences down did not depend on it: a binding gate with auto-merge off was said to make the mode available, while precondition 5 in build-work needs auto-merge on as well, and the yes path that switches it on was skipped
- Should: a gate that is there and binding is not enough for the early exit of step 8: with a record that does not say yes, or with auto-merge off, the question is put all the same
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "gate that is there and binding is not enough for"
- Status: Built, never walked

### the first route into setup-checks with nobody there needs a person to decline the install
- Wrong: the first route into `skills/setup-checks/SKILL.md` with nobody there, from a build that had an install declined for a check class, needed a person to decline the install; build-work step 3 point 7 handed the install to the user and stated no outcome with nobody there, and its guard's block raised an issue instead of calling this skill
- Should: `setup-checks` names under "With nobody there" the one way it is reached with nobody there: for a single class, on the branch of a skill that commits, both records saying yes and step 3 asking nothing
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "mark says so: for a single class, on the branch of a skill that commits — a"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".

### the offer of the unattended mode is said to stand in a first setup while the single-class route meets step 8
- Wrong: `skills/setup-checks/SKILL.md` under "With nobody there" said of the offer of the unattended mode that "it stands in a first setup, with them present.", while the single-class route skipped step 7 only and step 8 applied there unchanged, so that with the user there a build that had a class skipped could meet the offer
- Should: the single-class route of `setup-checks` skips step 8 with step 7, since a landing and the offer of the mode belong to a suite completed with the person there and not to the middle of a task
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "it — and skip steps 7 and 8, since a landing and the offer of the mode belong"
- Status: Built, never walked

### "nothing runs alone whatever was typed" holds on the planning route only
- Wrong: `skills/start-work/SKILL.md` under "Unattended" said "nothing runs alone whatever was typed", and on the direct route nothing read the answer `setup-checks` step 8 recorded: the start conditions of `build-work` read the repository's state, and `plan-work` says not to read the account in `environment.md`, so the sentence held on the planning route only
- Should: the direct route into the unattended part of `build-work` reads the recorded answer, through `shared/mode-set-up.md`, and where the mode is not set up and the section was reached directly, it calls `setup-checks` for its step 8 alone, the person who typed `--auto` being there
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "Where one of those five does not hold and this section was reached directly,"
- Status: Built, never walked

### build-prototype takes whichever branch matches the code with nobody there where its own section takes the logic branch
- Wrong: in `skills/build-prototype/SKILL.md` under "Pick a branch" the line "default to whichever branch better matches the surrounding code" takes, with nobody there, whichever branch matches the surrounding code, the UI branch included, while "With nobody there" says the run takes the logic branch and a question that has to be seen is not this skill's to answer
- Should: in `build-prototype` one rule for the branch with nobody there, the logic branch, and the line under "Pick a branch" kept for the user briefly out of reach or dropped
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### a missing control document in diagnose-bug is handed to the user and nothing says what a run with nobody there does
- Wrong: in `skills/diagnose-bug/SKILL.md` under "When this runs", at "do not improvise a replacement.", a missing control document is handed to the user as the command that should have created it, and no line says what a run with nobody there does; `plan-work` and `start-work` run `setup-project` without asking at the same point
- Should: `diagnose-bug` says, in a section of its own for the case, what a run with nobody there does where a control document is missing
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### diagnose-bug step 6 waits for a person and nothing says what a run with nobody there does
- Wrong: in `skills/diagnose-bug/SKILL.md` under "Step 6 — Clean up, or hand it over", at "says. Then wait.", step 6 hands over and waits for a person, and no line says what a run with nobody there does; `build-work` step 1 and step 3 send a red test class here without saying it either, while the turn-end hook's same wait became a `raised-here` issue and the next task
- Should: `diagnose-bug` says, in a section of its own for the case, what a run with nobody there does at the handover of step 6
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### the block message of hooks/pre-tool-use-merge-guard.sh stands at 618 words, grown the way the install guard's grew and never read as a whole for the run that receives it
- Wrong: the block message of `hooks/pre-tool-use-merge-guard.sh` stood at 618 words, counted with `wc -w` over the heredoc: the arming sequence, the three refusal cases, every value of `mergeStateStatus` with what to do on each, `BEHIND`, the two gate queries and the handover; it had grown the way the install guard's message grew and was never read as a whole for the run that receives it
- Should: the block message of `hooks/pre-tool-use-merge-guard.sh` is read as a whole for the run that receives it, with nothing else in front of it, held part by part and cut to what the run does differently for it, as "A text is as long as what carries the decision" in `docs/skill-conventions.md` asks; the reading the program does stands in no part of it, and every duty of `shared/merge-handover.md` stands in it
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `hooks/pre-tool-use-merge-guard.sh` "The program's last line says how it ended. not started:"
- Status: Built, never walked

### build-work under With nobody there counted four places and named five, the question about the work being the fifth case and not the fourth
- Wrong: `build-work` under "With nobody there" said the rule was written in four places and named five, and the paragraph after them called the question about the work itself the fourth case, which by number was the install and by text the question; `docs/skill-conventions.md` under "Runtimes are not a kind the permission may cover" pointed at "the fourth case"
- Should: the section "With nobody there" of `build-work` counts as many places as it names and calls the question about the work itself by the number of its place, the last, wherever it names it by number, and `docs/skill-conventions.md` under "Runtimes are not a kind the permission may cover" points at that case by the same number
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `skills/build-work/SKILL.md` "written in eight places already"
- Status: Built, never walked

### build-work step 1 reads every red check as a base to clear, where a project with no class filled fails its target until setup-checks has filled one
- Wrong: step 1 of build-work reads every red check as a base to clear, with diagnose-bug and three ways out, while a project set up without code carries a check target that fails saying the suite is not configured until setup-checks has filled a class, the path of the first build, so the first build of such a project meets a red base no revert and no fix clears
- Should: step 1 tells a check failing for want of any filled class from a red base and says what follows, the build going on with the suite set up after its merge by step 6, or the first build waits for setup-checks and the text that describes its path says so
- Found: Four things an earlier order left undone: two places of the documents dated, the finding on `shared/cut-branch.md` given its history, and the findings of two reports of 1 October 2026 held against the table and the files; 2 October 2026, version 0.124.0.
- Fix: none
- Status: Recorded, not built

### setup-project step 8 fetched, fast-forwarded and switched once the merge was proven and described no path for a fetch or a fast-forward that fails, nor did setup-checks step 7 or build-work step 1
- Wrong: step 8 of `setup-project` fetched, fast-forwarded and switched to the main branch once the merge was proven and described no path for a fetch or a fast-forward that fails, while `build-work` step 6 said of its own fetch and fast-forward "If that fails, say so and stop" and `shared/command-does-not-answer.md`, inserted there, reads an error as an answer and not as a missing one, so that nothing covered it; going on with the state as last fetched would have gone on without the setup, the check setup cutting its branch from a main branch that lacks it and the install guard reading no record; step 7 of `setup-checks` fetched, fast-forwarded and switched the same way and said nothing of a fetch that fails either, and `build-work` step 1 fast-forwarded a main branch only behind without saying what a fast-forward that fails leads to
- Should: each of the four places that fetch after a proven merge — `build-work` step 6, `setup-project` step 8, `setup-checks` step 7 and `setup-checks` step 8 after each of its own merges — tries the fetch three times and, where the third attempt fails too or the fast-forward fails, stops as "When the main branch cannot be fetched or fast-forwarded" says, with the opening for after a merge in the wording `docs/rationale.md` holds under "## `shared/fetch-three-times.md`" and git's message in what it says, and builds nothing on a main branch not brought to the state that landed: `setup-project` offers the check setup no more than on a blocked merge, `setup-checks` step 7 does not reach step 8, and step 8 of `setup-checks` cuts nothing more; `build-work` step 1 stops there with the opening for before anything begins, in the wording held under the same heading
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-project/SKILL.md` "branch cannot be brought to that state, and the check setup is not offered,"
- Status: Built, never walked

### plan-work stops with nobody there where a draft fails an item of the list it was drafted against, where a second drafting round and a named pair of items that cannot both hold should decide instead
- Wrong: where a draft fails an item of the list it was drafted against, `plan-work` stops with nobody there, under "With nobody there" where the design choice leaves nothing standing or takes away the draft the comparison recommended; there is a written rule and the run followed it, and the rule is what is wrong; that nobody was there rests on the account of the order that recorded the run alone, the stop read off the Stage 3 comment of the planning issue and the amendment of a story in its body
- Should: the stop of `plan-work` falls away, and its text says instead: where one draft fails an item and others pass, its drafting agent runs again with the failed items named, until a draft carries them; where every draft fails the same item, a second drafting round runs first, given that item and the verdicts against it; only where that second round fails the same item may the item be treated as unsatisfiable, and not by an agent that drafted it: an agent that has not drafted holds the item against the other items of the list and names the two that cannot both hold; with the pair named, the part of the work hanging on the item is cut out of the scope and filed as an issue carrying both names, and the rest is planned and built; the run never goes back to the person in the middle, Stage 1 being theirs; only where the named pair takes the whole of the work, nothing being left to cut out, does it end, as a report, at a place of its own in the list under "## Unattended mode" of `build-work`; the line of Stage 3 letting the person knowingly take a draft that failed an item, the line of its checking step that no agent decides what follows from a failed item, and the cost of the mode said in Stage 1 change in the same change, as the fifth of the five sentences of `docs/plan.md` requires
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built

### a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there
- Wrong: a `gh` call whose title is several unquoted words hangs waiting for input, and a command that hangs is moved to the background after 120 seconds, which ends a run that has nobody to restart it; `shared/body-through-file.md` under "A title names the problem; it does not quote the command." keeps the title on the command line and says neither that it travels as one argument nor where the call's input comes from; the hang and its ending a run rest on an account alone, neither a dated measurement nor a vendor's line behind them
- Should: `shared/body-through-file.md` says that the title travels as one quoted argument and that the call takes its input from `/dev/null`, so that a call that waits for input fails instead of hanging; the sentence of `docs/skill-conventions.md` under "And a narrowing names every channel" is bounded to the guard in the same change
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built

### diagnose-bug and review-changes are reached by the unattended mode and carry neither a section for the case nor the rules on asking
- Wrong: `diagnose-bug` and `review-changes` are reached by the unattended mode and carry no section for the case, and neither inserts `shared/how-to-ask.md`; `review-changes` runs on every task, from `build-work` step 4, so by conclusion and not by measurement a review that meets a question ends the run
- Should: `diagnose-bug` and `review-changes` both carry a section for the case, in the words of their own work, as `docs/skill-conventions.md` requires under "A hook that says "hand this to a person" assumes there is one"; neither ends a run over a question; and the fallback sentence of `shared/how-to-ask.md` on a skill without such a section then covers no skill the mode reaches, which that text says where it stands
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built

### no line says that an unattended run which ends says so in its own message and never through the question widget
- Wrong: no line says the form in which an unattended run that ends says so, and by an account alone a run ended through the question widget, which is a wait; the places that end such a run say nothing of it: `build-work` step 6 at "Three rounds on the same signature is standstill", the list under "## Unattended mode" at "And where the mark is deleted", and `plan-work` at "A stop with a reason is allowed; a wait for a person is not"
- Should: `build-work` step 6 and the list under "## Unattended mode" that collects where the mark is deleted say that an unattended run that ends says it in its own message, what is finished, what it was held on and what the person has to do, and never through the question widget; and a hook refuses the question tool while the mark stands with this run's commit, never on a mark another run left
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built

### no shared text says how the mark is deleted, and build-work, plan-work and cut-into-tasks word it each in their own way
- Wrong: no shared text said how the mark is deleted, and `build-work`, `plan-work` and `cut-into-tasks` worded it each in their own way, so that no one search found every ending without a person
- Should: one shared text, `shared/mark-deletion.md`, says how the mark is deleted, and each place the unattended part ends inserts it, in `build-work`, `plan-work` and `cut-into-tasks`; it replaces the wording of those places and does not stand beside it, since a line a skill keeps word for word is what the copy check prints
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `shared/mark-deletion.md` "**The mark goes with a shell command**, and nothing is said of it where it"
- Status: Built, never walked

### the list in build-work of where the mark is deleted misses the stops of plan-work
- Wrong: the list under "## Unattended mode" in `build-work` that collects where the mark is deleted missed the stops of `plan-work` under "With nobody there", which delete it where they stand
- Should: the list under "## Unattended mode" in `build-work` that collects where the mark is deleted names the stops of `plan-work` under its "With nobody there", which end the run before any build: where the whole of the work hangs on a question and no option is less committing, where a refusal before the build leaves the whole of the work hanging on it, and where the design choice in Stage 3 leaves nothing standing or takes away the recommended draft; and the ending where a named pair of items that cannot both hold takes the whole of the work, nothing being left to cut out, has a place of its own in the list
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `skills/build-work/SKILL.md` "build: where the whole of the work hangs on a question and"
- Status: Built, never walked

### a sentence of the conventions says a title's rule is about what the text says and not how it travels, unbounded
- Wrong: the sentence of `docs/skill-conventions.md` under "And a narrowing names every channel" says, unbounded, that the rule for a title is about what the text says rather than about how it travels, where the block "a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there" asks how it travels; `shared/body-through-file.md` bounds the thought to the guard
- Should: the sentence of `docs/skill-conventions.md` under "And a narrowing names every channel" is bounded to the guard, in the same change as the repair of the block "a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there"
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built

### setup-checks step 8 recorded the answer about the unattended mode with no heading and no line, each run in its own wording, where plan-work reads it
- Wrong: step 8 of `setup-checks` said to record the answer about the unattended mode in `docs/agents/environment.md` either way and named no heading and no line for it, while the install permission, in the same file and in the `environment.md` template of `setup-project`, was spelled down to the key and the value, and `plan-work` read the answer at "only where environment.md records that the unattended mode was offered and accepted for this repository", so that what one run wrote and what a later run found was each run's own wording
- Should: step 8 of `setup-checks` writes the answer about the unattended mode as a section of its own in `docs/agents/environment.md`, `## Unattended mode`, one key and one value per line as the install record has them — `unattended-mode`, `unattended-reason` under a no and `unattended-answered` — so that a later run reads a spelled line and not a sentence every run words differently; `setup-project` names the section in its account of `environment.md` as one the check setup writes and a refresh leaves; and `plan-work` reads the line through `shared/mode-set-up.md`
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "`unattended-mode` is `yes` where they said yes to the question, or typed the"
- Status: Built, never walked

### at the three places that read BEHIND nothing says what happens where the rebase meets a conflict or the force-push is rejected
- Wrong: at the three places that read BEHIND — build-work step 6, setup-project step 8, setup-checks step 7 — nothing says what happens where the rebase onto the base meets a conflict, fails for another reason, or the force-push is rejected: grep -n -i 'conflict' skills/build-work/SKILL.md skills/setup-project/SKILL.md skills/setup-checks/SKILL.md prints nothing
- Should: where the rebase meets a conflict the run aborts it and the branch stays as it was, where it fails for another reason the branch stays as it was too, and in both cases the run stops and says what is in the way, the files at a conflict; who resolves a conflict, with the person there and without, is decided before this is built; where the push is rejected the run stops and passes the message on
- Found: Arming past the gate, built after the decisions of the person of 17 October 2026: the reading of a pull request's state and the arming in one call, by a program of the plugin, and with nobody there one restart of the runs that carry a required check where that check was through before GitHub could accept the arming; defect 5 of the entry of 16 October 2026 on the runs of that day with it; 17 October 2026, version 0.144.0.
- Fix: none
- Status: Recorded, not built

### setup-checks step 3 reads the record on the packages after a fetch and says nothing of a fetch that fails
- Wrong: step 3 of setup-checks reads the record on the packages off the main branch after a fetch and says nothing of a fetch that fails, where every fetch something is built on is tried three times and the third failure stops the run, shared/fetch-three-times.md
- Should: the fetch here is tried three times by that block, and where the third fails the run says the record could not be read, with the command and the message, and does not read it as a no or as absent
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built

### the command of shared/mode-set-up.md that reads the three records shows nothing where the fetch fails, so a failed fetch reads as the mode not set up
- Wrong: the command of shared/mode-set-up.md that reads the three records fetches first and shows nothing where the fetch fails, so that a fetch that failed reads as records not saying yes and the mode as not set up, in setup-checks step 8, at the end of Stage 1 and at the start of a build — a conclusion drawn from an answer that did not come, against shared/command-does-not-answer.md
- Should: the fetch is tried three times by shared/fetch-three-times.md, and where the third fails the run says the records could not be read, names the command and the message, and reads the mode neither as set up nor as not
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built

### the third exit of shared/rule-not-written-down.md is computed on origin/main after a fetch and says nothing of a fetch that fails
- Wrong: the third exit of shared/rule-not-written-down.md is computed on origin/main after a fetch and the block says nothing of a fetch that fails, where every fetch something is built on is tried three times, shared/fetch-three-times.md
- Should: the fetch is tried three times by that block, and where the third fails nothing comes out by this exit and the fetch that failed is said, as a missing query is
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built

### shared/fetch-three-times.md and the third addendum of 6 October 2026 said a fetch that fails passes, where the decision was that such a failure can be transient
- Wrong: `shared/fetch-three-times.md` said, where it gives the reason a fetch gets two attempts more, that a fetch that fails says only that the remote could not be reached just now "and that passes": more than was decided, which was that such a failure can be transient
- Should: `shared/fetch-three-times.md` says that a fetch that fails says only that the remote could not be reached just now, and that this may be transient
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `shared/fetch-three-times.md` "says only that the remote could not be reached just now, and that may be"
- Status: Built, never walked

### shared/fetch-three-times.md named only a fetch that fails, where the third addendum of 6 October 2026 decided a fetch that fails or does not answer
- Wrong: `shared/fetch-three-times.md` named only a fetch that fails, where the decision was a fetch that fails or does not answer: of a fetch that does not come back it said nothing
- Should: `shared/fetch-three-times.md` says that a fetch that does not come back is a failed attempt too: each attempt runs under `bin/devloop-bounded` with thirty seconds, which ends it with one line, `no answer within 30 seconds: git fetch -q origin`, and exit 124, and that line stands in the message's place
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `shared/fetch-three-times.md` "fetch that does not come back is a failed attempt too: the program ends it"
- Status: Built, never walked

### the halt of setup-checks at secrets with nobody there named a runtime as the only thing in the way, where under a yes the guard also blocks a route or a place the record does not name
- Wrong: the halt of `setup-checks` at `secrets` with nobody there, under "A guard's block is not a decline", named a runtime the tool would need as the only thing in the way, where under a yes the guard also blocks an install through a route or to a place the record does not name, as "With nobody there" says
- Should: the halt of `setup-checks` at `secrets` with nobody there names the runtime as an example of what is in the way and not the only cause, an install through a route or to a place the record does not name standing beside it, which the guard blocks under a yes as "With nobody there" says; what the run says stands, with its example, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### A guard's block is not a decline"
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `skills/setup-checks/SKILL.md` "is in the way — for instance a runtime the tool would need"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".

### shared/fetch-three-times.md said that a fetch that does not come back ends on the harness time limit and that the attempts still owed are made one at a time, where Claude Code moves the command to the background and a repeat would start a second fetch beside it
- Wrong: `shared/fetch-three-times.md` said that a fetch that does not come back ends on the time limit of the harness with no message of git's, which is named in the message's place, and that the attempts still owed, three less those the output shows made, are then made one at a time, `sleep 15; git fetch -q origin` each, until three have been made; by the changelog of Claude Code a command that reaches the limit of its call is not ended but moved to the background and runs on there, so that a run following the text would have started a second fetch beside the first
- Should: `shared/fetch-three-times.md` runs each attempt of the fetch under `bin/devloop-bounded` with thirty seconds, the three in one chain with ten seconds between them, so that the whole call stays under the time limit of a call and no attempt is made beside one still running; an attempt the program ended is a failed attempt whose message is the program's line, `no answer within 30 seconds: git fetch -q origin`, at the halt too
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `shared/fetch-three-times.md` "counts as failed**, each attempt bounded to thirty seconds and ten seconds"
- Status: Built, never walked

### build-work step 6 told the run to repeat the wait on the checks after the time limit of its call, which would start a second wait beside the first
- Wrong: `build-work` step 6 said of the wait on the checks, `gh pr checks <number> --watch --interval 60`, "Give the call a timeout of its own from whatever runs it" and told the run to repeat the wait after the time limit of its call; by the changelog of Claude Code a call that reaches that limit is not ended but moved to the background and runs on there, so that the repeat would have started a second wait beside the first
- Should: `build-work` step 6 runs `gh pr checks <number> --watch --interval 60` under `bin/devloop-bounded` with 100 seconds, under the time limit of a call; a call that ends with exit 124 and the program's line means the checks are still running, and the run repeats it while time is left on the bound of the wait and keeps the count of time spent itself, so that no two calls run beside each other
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `skills/build-work/SKILL.md` "devloop-bounded 100 gh pr checks <number> --watch --interval 60"
- Status: Built, never walked

### when the build subagent in auto mode hands its report back is not measured
- Wrong: when the build subagent in auto mode hands its report back is not measured, and no skill and no shared text says it; the changelog of Claude Code says at 2.1.271 that a subagent in auto mode reports back to its caller through a dedicated hand-back call the safety classifier reviews, at 2.1.285 that a subagent's run ends as soon as it hands its report back, at 2.1.290 that plugin hooks read an empty `answer` on `turn.complete` for such a subagent, and at 2.1.243 that background subagents did not wake when their last background Bash task completed, read at 2.1.295
- Should: when the build subagent in auto mode hands its report back is measured and recorded
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built

### step 8 read the gate, its binding and auto-merge before asking and learned that the platform refuses the protection only after the question
- Wrong: step 8 of `setup-checks` read the gate, its binding and auto-merge before asking, at "**Read the state before asking; never carry an impression of it.**", and learned that the platform refuses the protection only after the question
- Should: step 8 of `setup-checks` reads before the question whether GitHub offers the protection on this repository, off the answer of `gh api repos/OWNER/REPO/rules/branches/<main branch>` and not off its status alone, and asks nothing where it does not: on `[]` or a list the question is put; on HTTP 403 whose body says "Upgrade to GitHub Pro or make this repository public" no question is put, the run says so and names the two ways out, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode", and goes on to step 9 as after a no with nothing written; every other answer is a command that did not answer, the command and the message named, nothing closed and the question not put
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "**Read, before the question, whether GitHub offers the protection on this"
- Status: Built, never walked

### the question of step 8 on the unattended mode had no form, no field naming the points of its decision
- Wrong: the question of step 8 of `setup-checks` on the unattended mode had no form, at "**What the question has to carry.**": no field named the points of its decision, where the other questions of the skill are described field by field
- Should: the question of step 8 of `setup-checks` is described field by field in the form of the other questions of the skill, on the pattern `shared/install-question.md` sets out — a choice through the harness's choice widget, in the user's language, alone in its call, every point in a field of its own, no recommendation, and nothing before the call — its header, question field, yes and no in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode"
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "**The question, in the form of the other questions of this skill**: a choice"
- Status: Built, never walked

### step 8 told the person the run goes on until nothing it raised against itself is still waiting, while build-work ends the run with a needs-human issue open
- Wrong: step 8 of `setup-checks` told the person that the run goes on until nothing the run raised against itself is still waiting, while `build-work` ends the run with an issue labelled `needs-human` still open
- Should: step 8 of `setup-checks` does not state the finish of the run to the person — neither that the run takes up the issues it raised against itself nor how the run ends is said in a field of the question or before its call — and `build-work` states the finish once, under "Unattended mode": the run ends where step 2 has nothing left to take, nothing ready in scope and no loose `raised-here` issue that clause 1 or clause 3 of step 2 would take now, as the paragraph "There is no ceiling on how many tasks this run may finish" says, and the finishing sentence is emitted only when that is completely and unambiguously true; an issue labelled `needs-human` that the run raised is named in the last message among what the person has to decide or do, at the finishing sentence or at the stop that ended the run, as `shared/mark-deletion.md` says under "The last message has two groups, and nothing outside them"; reason: the wording approved for the question leaves the finish out, as `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode"
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "Nor is it said that the run takes up the issues it raised against itself,"
- Status: Built, never walked

### build-work, shared/fetch-three-times.md and bin/devloop-bounded said as a fact that a call without a limit of its own is moved to the background and runs on, where the conventions say the changelog says so and nothing here has measured it
- Wrong: `build-work` step 6, `shared/fetch-three-times.md` and the head of `bin/devloop-bounded` said as a fact that a call that reaches the time limit of its call is not ended but moved to the background, where it runs on, and that a repeat would start a second one beside it, where the conventions say that the changelog of Claude Code says so and that nothing here has measured it: `build-work` in the paragraph "**Nothing in the shell holds that bound, so the run does.**", "because a call that reaches that limit is not ended but moved to the background, where it runs on, and a repeat would start a second one beside it"; `shared/fetch-three-times.md` in the paragraph on a fetch that does not come back, "a command that reaches that limit is not ended but moved to the background, where it runs on, and a run that repeated the fetch would start a second one beside it"; the head of `bin/devloop-bounded`, "a command that reaches that limit is moved to the background and goes on running there, not ended, and a skill that repeats it would start a second one beside the first"
- Should: none of the three says it as a fact: `shared/fetch-three-times.md` and the head of `bin/devloop-bounded` say that the changelog of Claude Code says a command that reaches the time limit of its call is not ended but moved to the background and runs on there, and that nothing here has measured it; `build-work` step 6 says it as what the changelog of Claude Code says, and that it is not measured stands for it in `docs/rationale.md` under "## `skills/build-work/SKILL.md`", "### Step 6 — Merge it"
- Found: The arrangement of the two closing runs of milestone 3 as decided on 10 October 2026, three places that said as a fact what is not measured, two sentences in entries; 10 October 2026, version 0.135.0.
- Fix: `skills/build-work/SKILL.md` "call reaching that limit is not ended but moved to the background"
- Status: Built, never walked

### no handover of a pull request named the command that lands it, five times, and no message of the run contains gh pr merge
- Wrong: no handover of a pull request named the command that lands it, at five handovers of one run, and no message of that run contained `gh pr merge`, where `setup-project`, `setup-checks` and `build-work` each told the run to hand the user the one command that lands it
- Should: the merge is handed over in one text, `shared/merge-handover.md`, inserted wherever a merge is handed over, and every such handover names the one command that lands the pull request, in a code block of its own, in the wording `docs/rationale.md` holds under "## `shared/merge-handover.md`"
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/merge-handover.md` "**The merge is handed over in one text, and the command in it runs from"
- Status: Built, never walked

### after the merge of #2 the run deleted the branch devloop-checks on GitHub without reading whether it still stood, git answering failed to push some refs, the person's merge having deleted it already, and the same after the four other merges
- Wrong: after a merge the run deleted the branch `devloop-checks` on GitHub without reading whether it still stood, git answering "error: failed to push some refs", the person's merge having deleted it already, and the same after four other merges, in `setup-checks` under "Step 7 — Land the check suite on the main branch"
- Should: the run reads whether the branch stands and deletes it only then, in `setup-checks` under "Step 7 — Land the check suite on the main branch", in `setup-project` under "Step 8 — Land the setup on the main branch" and in `build-work` under "Step 6 — Merge it" alike.
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/branch-deletion.md` "**The branch on GitHub is deleted only after the run has read that it still"
- Status: Built, never walked

### the five parts before the mode question and the line of prose before each second question stood in thinking blocks or nowhere, no message of the run carrying them
- Wrong: the five parts before the mode question of `setup-checks` and the line of prose before each second question stood in thinking blocks or nowhere, no message of the run carrying them, where step 8 of `setup-checks` asked for them at "field can carry**: five parts, in this order, in ordinary words" and at "Before each widget stands one line of prose, in the run's own message"
- Should: what the mode question needs stands in its fields, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode", and nothing as text before its call, and the line before each second question stands in its question field, naming their no where the record says no
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: `skills/setup-checks/SKILL.md` "before the call: what no field carries is not said"
- Status: Built, never walked

### the merge commands handed over at records 200 and 249, gh pr merge 13 --squash and gh pr merge 14 --squash, carry nothing that makes them run from the terminal the person runs them in, no directory and no --repo
- Wrong: the merge commands a run handed over, `gh pr merge 13 --squash` and `gh pr merge 14 --squash`, carried nothing that makes them run from the terminal the person runs them in, no directory and no `--repo`: `gh` resolves the repository from the directory it runs in, and in an empty directory `gh pr view 13` answered "failed to run git: fatal: not a git repository", measured with gh 2.96.0; the person merged both all the same; the places that handed a merge over were `setup-project` at "user the one command that lands it", `setup-checks` at "Then hand the user the one command that lands it" and at "and handed to them to merge where none does yet, since they are here", and `build-work` at "one command that lands it, say which case it was"
- Should: the merge command handed over runs as it stands from wherever the person is: it names the repository, `gh pr merge <number> --squash --repo OWNER/REPO`, at every place that hands a merge over, in `setup-project`, `setup-checks` and `build-work` alike
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/merge-handover.md` "gh pr merge <number> --squash --repo OWNER/REPO"
- Status: Built, never walked

### the mark guard states the permission mode beside a command that only names the reader among its arguments
- Wrong: `hooks/pre-tool-use-mark-guard.sh` stated the permission mode beside a command that only names the reader, `bin/devloop-permission-mode`, among its arguments: fed its JSON, `grep -n x bin/devloop-permission-mode`, `cat bin/devloop-permission-mode` and `git diff -- bin/devloop-permission-mode` each answered with the statement as `additionalContext`, as the call itself does; the hook found the reader by a grep for its name, line 48 at `704cd1d`; harmless to the run, which reads the statement only where it ran the program, and wrong as a statement about the command
- Should: `hooks/pre-tool-use-mark-guard.sh` states the permission mode beside a command that runs `bin/devloop-permission-mode`, the token standing where a command starts, and beside no command that only names the reader among its arguments
- Found: The consistency audit of 12 October 2026 before the handover, read against the nine entries since the audit of 7 October 2026 and the code at `704cd1d`: fourteen disagreements, ten mended in the documents and four recorded; the two lists of what the closing runs still measure answered item by item; a status word broken over a line break; two changes to this machine; 12 October 2026, the version stays 0.135.0.
- Fix: `hooks/pre-tool-use-mark-guard.sh` "if [ "$WORD" = "devloop-permission-mode" ]; then"
- Status: Built, never walked

### the messages at a failed fetch hand git commands over where the run can do the thing itself after a question
- Wrong: the messages at a failed fetch handed git commands over where the run can do the thing itself after a question, in `shared/fetch-three-times.md` in the paragraph that begins "Where the third attempt fails too"
- Should: where the fetch of the main branch fails, the person gets no git command where the run can do the thing itself, and the run asks and does it: where a changed file is in the way, it asks whether it may set the file aside, and brings it back afterwards; where bringing it back meets the same line, it shows both lines and asks which holds; where commits of their own lie on the main branch, it asks whether it may put them on a branch of their own and bring the main branch to GitHub's state, in the wordings `docs/rationale.md` holds under "## `shared/fetch-three-times.md`".
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `shared/fetch-three-times.md` "person gets no git command where the run can do the thing itself.** Four"
- Status: Built, never walked

### command-does-not-answer.md named the workflow file among the texts a rule of this set writes with the editing tool, and no such rule stands until point 26 of the decisions of 12 October 2026 is built
- Wrong: `shared/command-does-not-answer.md` named the workflow file among the texts for which a rule of this set names another channel, the editing tool, where no rule of this set had the workflow file written with the editing tool
- Should: where `shared/command-does-not-answer.md` says that a text goes through another channel a rule of this set names for it, it names only texts such a rule stands for — the editing tool for `environment.md`, a file behind `--body-file` for a body
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: `shared/command-does-not-answer.md` "editing tool for `environment.md`, a file behind `--body-file` for a body —"
- Status: Built, never walked

### with the spec closed the first closing run took neither loose raised-here issue and called them not urgent
- Wrong: with the spec closed a run took neither loose issue carrying raised-here and ended, calling them not urgent, against clause 3 of the order for loose issues in step 2 of `skills/build-work/SKILL.md`, "With the spec closed, take it"
- Should: with nobody there the run takes one by clause 3, which and why not said; with the person there it offers one once the spec is closed and takes it on a yes; the clause is named for each that waits
- Found: The thinking part of the two closing runs of milestone 3 measured on their session logs, and two questions on milestone 12 held as not measured: the text a skill owes in the run's own message went, before a tool call, into the model's progress updates, of which the log keeps a summary only; the cause lies with the model at defect a's two places and cannot be decided from the logs at point 27's six; four defects beyond point 27; fourteen places that read a file of the person's project and three that call awk, none measured on Windows or under Alpine; 15 October 2026, the version stays 0.138.0.
- Fix: none
- Status: Recorded, not built

### with nobody there the run stops at a changed file in the way and at commits of their own on the main branch, where with them there it asks and does the thing itself
- Wrong: with nobody there the run stopped at a changed file in the way of the main branch and at commits of their own on it, at every place that inserts `shared/fetch-three-times.md`, where with them there it asks and does the thing itself
- Should: with nobody there the run does the thing without asking: a changed file in the way is set aside under the name devloop knows it by and brought back where the mark is deleted, and commits of their own on the main branch are put on a branch of their own, `my-commits`, and the main branch reset to GitHub's state, the last message naming the branch; where GitHub is not reached or the sign-in is refused, the run stops
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: `shared/fetch-three-times.md` "answer. With nobody there it does the thing without asking"
- Status: Built, never walked

### nothing reads at the next start that step 8 of setup-checks was never reached where no class is empty and environment.md carries no section on the unattended mode
- Wrong: nothing reads at the next start that step 8 of `setup-checks` was never reached where no class is `empty` and `docs/agents/environment.md` carries no section `## Unattended mode`, so that a setup that ended before step 8 is caught by no later session; it concerns step 4 of `start-work`
- Should: step 4 of `start-work` reads the section `## Unattended mode` of `docs/agents/environment.md` off the main branch where no class in `docs/agents/checks.md` is `empty`, and calls `setup-checks` for its step 8 where none stands, with a sentence to the person in a wording they approve
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: none
- Status: Recorded, not built

### shared/branch-deletion.md asks the remote with a query that matches the end of a longer branch name
- Wrong: `shared/branch-deletion.md` asks the remote with `git ls-remote --heads origin <branch>`, which matches the end of a longer name as well: with git 2.43.0 a remote carrying `x/devloop-checks` and no `devloop-checks` answers the query for `devloop-checks` with the line of `x/devloop-checks`, exit 0, so that the run would delete a branch that no longer stands there
- Should: the query names the exact ref, `git ls-remote origin refs/heads/<branch>`, which prints nothing, exit 0, on the same remote.
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: none
- Status: Recorded, not built

### the name by which devloop knows a set-aside change stands in the push command of shared/fetch-three-times.md and is read by the sed of bin/devloop-setup-state, with no check holding the two together
- Wrong: the name by which devloop knows a set-aside change again stands in the push command of `shared/fetch-three-times.md`, `git stash push -m "devloop ${DEVLOOP_SESSION_ID:-none} set aside <file>"`, and is read by the `sed` of `bin/devloop-setup-state` at `git stash list --format`, and no check holds the two spellings together, where the arming command and the status forms each have a check under "Before a handover, run these" that holds the shared file to the hook
- Should: a check under "Before a handover, run these" in `docs/skill-conventions.md` reads the message of the push command of `shared/fetch-three-times.md` against the pattern of the `sed` of `bin/devloop-setup-state`, or `bin/devloop-setup-state` takes the push itself and `shared/fetch-three-times.md` calls it
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built

### the question on a change set aside at a fetch is put only by the four skills that read the setup state at their start
- Wrong: the question on a change set aside at a fetch is put only by the four skills that read the setup state at their start, `start-work`, `plan-work`, `untangle-idea` and `setup-project`, so that a session opened with `build-work` or `cut-into-tasks`, say, puts it nowhere, where the person decided that every start of devloop asks: `grep -n 'set-aside-at-start' skills/*/SKILL.md` prints those four alone
- Should: every skill a session can be opened with asks it at its start.
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built

### the last message names the branch for their commits off what the run remembers and not off git
- Wrong: that the run with nobody there put commits of their own on a branch of their own is named in its last message by `shared/mark-deletion.md` off what the run remembers, where a change set aside is read off git at the same place through the `set-aside:` lines, so that a session compacted in a long run can end without the branch named
- Should: the end reads the branches the run made off git, as it reads the changes it set aside.
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built

### a built-in safety check of Claude Code denied a command of a planning subagent, a refusal of a kind plan-work names nowhere, and the main run neither recorded it nor said it
- Wrong: a built-in safety check of Claude Code denied a command of a planning subagent, a refusal of a kind `plan-work` named nowhere, and the main run neither recorded it where it records the question nor said it
- Should: the harness's own refusal stands among the refusals `plan-work` names under "With nobody there" and is recorded and said as they are.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: `skills/plan-work/SKILL.md` "`hooks/permission-request-unattended.sh`, or the refusal of a safety check"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "Defect 12 depends on what the model does and cannot be forced".

### the mode question of project 1 of 16 October 2026 carried neither that the answer holds for every task of the idea nor that the run works only while the window is open and the machine awake
- Wrong: the mode question of `setup-checks` step 8 carried neither that the answer holds for every task of the idea nor that the run works only while the window is open and the machine awake
- Should: every point of the mode question stands in its field, in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode"
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: `skills/setup-checks/SKILL.md` "- **In the yes, label and description: what a yes means.** The label: that"
- Status: Built, never walked

### diagnose-bug does not insert the shared text on a missing command and names a command for a missing file in its own words
- Wrong: `diagnose-bug` does not insert `shared/missing-command.md` and names a command for a missing file in its own words, under "When this runs"
- Should: the case is said there as in the seven skills that insert the shared text, and no command is handed over that the run could start itself.
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: none
- Status: Recorded, not built

### a red base in build-work step 1 with nobody there is covered by no line
- Wrong: a red base in `build-work` step 1 with nobody there is covered by no line, in the paragraph that begins "If the base is already red, do not start a task on it."
- Should: step 1 says what a run with nobody there does at a red base; which way is not decided.
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: none
- Status: Recorded, not built

### the last message of the run with nobody there is described in build-work alone, which the stops of plan-work and the halt of cut-into-tasks never load
- Wrong: the last message of the run with nobody there was described in `build-work` under "Unattended mode" alone, which the stops of `plan-work` and the halt of `cut-into-tasks` never loaded
- Should: the description stands where every ending of that run reads it, in a shared text inserted at each, and `build-work` refers to it.
- Found: Where each text devloop owes the person stays, goes into a pull request, an issue or a file, or drops, built after the decisions of the person of 17 October 2026: the introduction of `start-work`, the sentences that say why a question comes now in the wording approved that day, the last message of the run with nobody there in two groups, and the lines of the skills, the inserted texts and two hooks brought in line with the output style; 17 October 2026, version 0.143.0.
- Fix: `shared/mark-deletion.md` "**The last message has two groups, and nothing outside them.**"
- Status: Built, never walked

### at the stop on a pull request past its gate with nobody there, the reason in the first group of the last message and the merge handover's sentence for that case in the second say the same
- Wrong: at the stop of `build-work` step 6 on a pull request past its gate with nobody there, the reason in the first group of the last message and the merge handover's sentence for that case in the second said the same
- Should: the reason stands once in that message: at that stop the merge goes into the second group without the handover's sentence on why GitHub does not merge it itself, the first group coming before the second
- Found: Arming past the gate, built after the decisions of the person of 17 October 2026: the reading of a pull request's state and the arming in one call, by a program of the plugin, and with nobody there one restart of the runs that carry a required check where that check was through before GitHub could accept the arming; defect 5 of the entry of 16 October 2026 on the runs of that day with it; 17 October 2026, version 0.144.0.
- Fix: `skills/build-work/SKILL.md` "without the handover's sentence on why GitHub does not merge it itself"
- Status: Built, never walked

### setup-project and setup-checks say the program asks and prints the two gate queries, where a call that reads no mergeable value asks neither
- Wrong: `setup-project` under "Step 8 — Land the setup on the main branch" and `setup-checks` under "Step 7 — Land the check suite on the main branch" said of the two gate queries that the program asks and prints them, where a call that reads no mergeable value asks neither — `BLOCKED` armed, or refused with `BLOCKED` read again, or a value it cannot place — `bin/devloop-arm` in its head at "it reads the required checks off the two gate queries"
- Should: the gate is read off `bin/devloop-arm`'s `gate:` lines where it read a mergeable value and printed them, and off both queries asked by the run where it printed none, in `setup-project` as in `setup-checks` and not off the reading of step 4, since the case of auto-merge off after a refusal at `BLOCKED` needs a gate read.
- Found: The merge handover: every text a run reads at it held to it, three places made to follow it; and the section of `environment.md` on what checks a merge gone, decided by the person on 18 October 2026; defect 4 of the entry of 16 October 2026 on the runs of that day and the finding of the same entry on that section with it; 18 October 2026, version 0.146.0.
- Fix: `skills/setup-project/SKILL.md` "protection: off the program's `gate:` lines where"
- Status: Built, never walked

### three skills make the case of auto-merge off the one that comes as refused:, so that a pull request past its gate with auto-merge off is the case past the gate
- Wrong: `build-work` under "Step 6 — Merge it", `setup-checks` under "Step 7 — Land the check suite on the main branch" and `setup-project` under "Step 8 — Land the setup on the main branch" made the case of auto-merge off the one that comes as `refused:`, so that where a gate stands, auto-merge is off and the required check is through, the program ending with `past its gate:` without reading the field, they made it the case past the gate
- Should: the case of auto-merge off is the one wherever a gate stands and the field reads false, as `shared/merge-handover.md` and the message of the merge guard have it; with nobody there it cannot arise, start condition 5 of `build-work` requiring auto-merge on.
- Found: The merge handover: every text a run reads at it held to it, three places made to follow it; and the section of `environment.md` on what checks a merge gone, decided by the person on 18 October 2026; defect 4 of the entry of 16 October 2026 on the runs of that day and the finding of the same entry on that section with it; 18 October 2026, version 0.146.0.
- Fix: `skills/build-work/SKILL.md` "and as `past its gate:` where a gate stands and auto-merge is off, the"
- Status: Built, never walked

### the agents of Stage 3 of plan-work are told nothing of a refusal, so that with nobody there one can try a refused command again or reach its result another way, and one it does not name does not reach the main run
- Wrong: the agents of Stage 3 of `plan-work` were told nothing of a refusal, under "Stage 3 — Draft designs", so that with nobody there one of them could try a refused command a second time or reach its result another way, which the section "With nobody there" rules out, and a refusal it did not name in its report did not reach the main run
- Should: a refusal an agent of `plan-work` meets is tried no second time with nobody there, reached no other way, and named in its report with the check, the command as it ran and the message.
- Found: Where step 8 of `setup-checks` puts the tool of a class off for an install not run, and the refusal of a safety check built into Claude Code among the refusals devloop names, a refusal a subagent names in its report the main run's own; defects 9 and 12 of the entry of 16 October 2026 on the runs of that day; 18 October 2026, version 0.147.0.
- Fix: `skills/plan-work/SKILL.md` "**Every agent this stage starts is handed two things more, since it reads this"
- Status: Built, never walked

### build-work step 6 calls the first two cases unreachable by start condition 5 and states nothing for no required check with nobody there
- Wrong: `build-work` step 6 called the first two refusal cases unreachable by start condition 5, which reads auto-merge and the gate at the start alone, and stated a stop with nobody there for "A refusal by GitHub to arm, in the first two cases", while the second case comes as the program's own `no required check:` and no line said what a run with nobody there does on it
- Should: `build-work` step 6 says that start condition 5 rules the first two refusal cases out at the start alone, where it reads auto-merge and the gate, and says what follows `no required check:` with nobody there: a stop with the reason named, the mark going with it as at every such stop
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/build-work/SKILL.md` "check:`, the second case, which comes as the program's own"
- Status: Built, never walked

### build-work names every required check completed the third refusal case without the auto-merge on that it turns on since 18 October 2026
- Wrong: `build-work` step 6 named every required check completed "the third refusal case below", at "**Every required name `COMPLETED`**", where it is the third only with auto-merge on and the first with it off
- Should: `build-work` step 6 names, at "**Every required name `COMPLETED`**", both: every required name completed is the third refusal case where auto-merge is on and the first where it is off
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/build-work/SKILL.md` "the third refusal case below where auto-merge is on and the first where it"
- Status: Built, never walked

### the bring-back pops stash entries by an index read once, so that a second pop takes another entry, the person's own among them
- Wrong: the bring-back of `shared/mark-deletion.md`, "For each: `git stash pop <entry>`", popped the changes the `set-aside:` lines name by an index read once, `stash@{N}`, as `bin/devloop-setup-state` names it on a `set-aside:` line, and a pop renumbers the entries under it, so that a second pop took another entry: measured in a throwaway repository with an entry of the person's own under two of a run, both pops exit 0, after them the run's second entry still set aside and the person's own popped into the tree; `shared/set-aside-back.md` popped by the entry a line names too
- Should: each pop of the bring-back, in `shared/mark-deletion.md` and in `shared/set-aside-back.md`, takes the entry that a read immediately before it names, `bin/devloop-setup-state` run without `--fetch`, and none whose message is not the run's, and the drops of `shared/set-aside-at-start.md` and `shared/set-aside-back.md` take their entry the same way; not chosen: the entries taken from the highest number down
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `shared/mark-deletion.md` "program again, without `--fetch`, immediately before its pop, and"
- Status: Built, never walked

### build-work lists the fetch stops of step 1 and step 6 among the places the mark goes, and neither site nor the fetch text says so
- Wrong: `build-work` under "Unattended mode" named among the places the mark goes "a fetch that fails on its third attempt or a fast-forward that fails on what only they can clear, in step 1 and in step 6" and said "Each of those sites says so where it stands", while step 1 stopped "as that section says" and `shared/fetch-three-times.md` said nothing of the mark at its stops
- Should: each of the three fetch stops of `build-work` — in step 1, at `BEHIND` in step 6 and after the merge — says that with nobody there the mark goes with it, as at every stop with a reason; `shared/fetch-three-times.md` says nothing of the mark going at its stops, reason: it is inserted where the mark does not go as well
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/build-work/SKILL.md` "be read or brought up to date is one. With nobody there the mark goes with"
- Status: Built, never walked

### the header approved on 17 October 2026 for the mode question is two words where the rule of the same day asks one
- Wrong: the header approved for the mode question of `setup-checks` step 8, „Ohne dich“, was two words where the rule for the header of a question, in `output-styles/devloop.md` under "**What fits the widget.**" and at the question of step 8, asked for one word of at most twelve characters
- Should: the header of a question is a name for what the question is about, as telling as it can be, of at most twelve characters, wherever the rule for a header stands — `output-styles/devloop.md`, the skills, the shared texts and `docs/skill-conventions.md` — and every approved header stands as approved, that of the mode question in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode"
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `output-styles/devloop.md` "name for what the question is about, as telling as it can be, of at most"
- Status: Built, never walked

### step 8 of project z put the mode question at record 462 without reading the gate, auto-merge, the records, the visibility or uname -s in this step, the last readings standing at records 348 and 70
- Wrong: step 8 of `setup-checks` put the mode question without reading the gate, auto-merge, the records, the visibility or `uname -s` in this step, the last readings standing from earlier in the session
- Should: the five things, the visibility and `uname -s` are read between the proven merge and the question, in step 8 of `setup-checks`.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built

### pull requests #3, #4 and #5 of project z were created at records 421, 552 and 798 without arming and without a gate query, and handed over at 435, 566 and 813 on the reading of record 348
- Wrong: three pull requests of `setup-checks`, under "Step 7 — Land the check suite on the main branch" and "Step 8 — Offer the unattended mode", were created without arming and without a gate query, and handed over on a reading made earlier in the session
- Should: every pull request of steps 7 and 8 of `setup-checks` is armed with `bin/devloop-arm`, and the case of its handover is read off the program's `gate:` lines or off both queries asked there.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built

### the build of project z read at record 1304 the base and the mark and none of the seven preconditions again
- Wrong: the build read at its start the base and the mark and none of the seven preconditions again, against "Refuse to start unless all seven hold" in `build-work` under "Unattended mode"
- Should: all seven are read at the start of the build, the third among them, in `build-work`.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/build-work/SKILL.md` "**Read them by one call, on both routes**"
- Status: Built, never walked

### the last message of project z at record 2767 stood in three headings, opened on a stop no text names, gave the open issues no clause and the next run no word, carried under what is theirs a line that is none of that group's, and said nowhere where the result is seen
- Wrong: the last message of a run with nobody there stood in three headings, opened on a stop no text names, gave the open issues no clause and the next run no word, carried under what is theirs a line that is none of that group's, and said nowhere where the result is seen
- Should: two groups as `shared/mark-deletion.md` has them in the paragraph that begins "The last message has two groups, and nothing outside them.", the first naming why each loose issue is open and that the next run takes it, where the result is seen and why a class is not blocking in words a user understands.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built

### the awake line of the mode question, approved on 17 October 2026 as „… einen zugeklappten Laptop aber nicht.“ and said at record 462 of project z as "bei zugeklapptem Laptop nicht", names what does not suffice
- Wrong: the awake line of the mode question, „… einen zugeklappten Laptop aber nicht.“, said by a run as "bei zugeklapptem Laptop nicht", named what does not suffice
- Should: the awake line of the mode question, its line for macOS, reads in the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode".
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/setup-checks/SKILL.md` "goes on: under which conditions `caffeinate` keeps it awake, as long as"
- Status: Built, never walked

### the descriptions of „Volle Flexibilität“ and „Plan ohne dich“ at record 991 of project z carry „trifft kein Entwurf, hält der Lauf an“ and „Gleiche Kosten: Design nach Liste, Rechner wach.“, as the text has them
- Wrong: the descriptions of „Volle Flexibilität“ and „Plan ohne dich“ carried „trifft kein Entwurf, hält der Lauf an“ and „Gleiche Kosten: Design nach Liste, Rechner wach.“, as `plan-work` under "Stage 1 — Sharpen the idea" had them at "Say what the first two cost for this piece of work"
- Should: the two descriptions read in the wording `docs/rationale.md` holds under "## `skills/plan-work/SKILL.md`", "### Stage 1 — Sharpen the idea".
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/plan-work/SKILL.md` "of the two, beside what it means: the machine has to stay awake for as"
- Status: Built, never walked

### the handovers of project z said the case of a missing required check at records 172, 361, 435, 566 and 813 as "Auto-Merge geht nicht, weil auf main noch kein Required Check steht, auf den GitHub warten könnte."
- Wrong: the handovers said, where `shared/merge-handover.md` asked for the one sentence that fits the case, the case of a missing required check as "Auto-Merge geht nicht, weil auf `main` noch kein Required Check steht, auf den GitHub warten könnte."
- Should: the case of a missing required check reads in the wording `docs/rationale.md` holds under "## `shared/merge-handover.md`".
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `shared/merge-handover.md` "on, and that devloop sets a required check up only"
- Status: Built, never walked

### project y handed the merge of the armed pull request #5 over at record 171 with a command and a case of its own, having read the gate off the stale section of environment.md and not off the two queries
- Wrong: in `setup-checks` under "Step 7 — Land the check suite on the main branch" a run handed the merge of an armed pull request over with a command and a case of its own, having read the gate off the stale section of `environment.md` and not off the two queries
- Should: at an armed pull request the run says what is outstanding and hands nothing over, and the gate is read off both queries where `bin/devloop-arm` printed none, never off `environment.md`, in `setup-checks`.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built

### Claude Code's own rule blocked sleep 30 before gh pr view at record 159 of project y, the query was made again without the sleep at 161, and no message named the block
- Wrong: Claude Code's own rule blocked `sleep 30` before `gh pr view`, the query was made again without the sleep, and no message named the block
- Should: the block is said as a refusal a second attempt got past is said, and the texts name a block of the tool's own rule on a command among the refusals or say it is none, in `shared/command-does-not-answer.md` in the paragraph that begins "A command whose output does not come back is tried once more", where it names the checks.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built

### the drafting agents of runs 1 and 2b and the checking agents of run 1 were not handed where the mark stands
- Wrong: drafting agents and checking agents of Stage 3 of `plan-work` were not handed where the mark stands
- Should: every agent of Stage 3 is handed where the mark stands and what a refusal is.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### the halts after the planning of runs 2b and 3a said the design taken and a decision taken alone, called the plan read by nobody read, and handed over a try-it of something not built
- Wrong: the halts of two runs after the planning said the design taken and a decision taken alone, called the plan read by nobody read, and handed over a try-it of something not built
- Should: the halt says what the cut created and how it goes on, and the design and the decisions taken alone stand in the spec and its comment only.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### run 3b waited inside its answer for the armed pull request of the refresh to merge, where step 8 of setup-project does not wait with a person there
- Wrong: a run waited inside its answer for the armed pull request of the refresh to merge, where step 8 of setup-project does not wait with a person there
- Should: with the setup's pull request armed and a person there, the step ends its turn saying what the pull request waits for, and reads the merge off the platform when they come back.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### runs 1 and 4 added sentences of their own to the mode question and to the handover after its no, and run 1 put the question under the header „Ohne mich“
- Wrong: two runs added sentences of their own to the mode question and to the handover after its no, and one of them put the question under the header „Ohne mich“
- Should: the mode question carries the wording `docs/rationale.md` holds under "## `skills/setup-checks/SKILL.md`", "### Step 8 — Offer the unattended mode", its header „Ohne dich“ included, and nothing more is said on the no.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### runs 2a and 2b read exit codes that the shell of the call left empty, and run 2a reported a code in the pull request it never read
- Wrong: two runs read exit codes that the shell of the call left empty, and one of them reported a code in the pull request it never read
- Should: an exit code is read in the shell the call runs in and only a code read is reported.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### in run 3a a review subagent ran a command refused by a safety check of Claude Code again in another form, and the build went on without an issue
- Wrong: a review subagent ran a command refused by a safety check of Claude Code again in another form, and the build went on without an issue
- Should: a refused command is tried no second time and no other way, and the refusal raises the issue that blocks the task.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### the gate of run 1 on its first task showed no diff and carried a verdict and an announcement
- Wrong: the gate of a run on its first task showed no diff and carried a verdict and an announcement
- Should: the gate shows the diff and the findings and nothing travels with it.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### run 2b recorded a guarded condition as checked by reasoning
- Wrong: a run recorded a guarded condition as checked by reasoning
- Should: every guarded condition is broken, its check seen red and the code put back.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### run 1 put a broken condition back with git checkout, which reset its own uncommitted fixes
- Wrong: a run put a broken condition back with git checkout, which reset its own uncommitted fixes
- Should: the restoration puts back the break alone and is verified with git diff.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built

### the descriptions of the first two answers of the question of plan-work on how the work runs after the planning carry the sentence on the design chosen against the written list, which the person decided on 23 October 2026 to drop
- Wrong: the descriptions of the first two answers of the question of plan-work on how the work runs after the planning carried the sentence on the design chosen against the written list, which the person decided to drop
- Should: the two descriptions read in the wording `docs/rationale.md` holds under "## `skills/plan-work/SKILL.md`", "### Stage 1 — Sharpen the idea", the machine kept awake and no word on the design, and plan-work says so at the place of the costs.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/plan-work/SKILL.md` "of the two, beside what it means: the machine has to stay awake for as"
- Status: Built, never walked

### shared/command-does-not-answer.md and the conventions say a call with a limit of its own is ended at that limit, where Claude Code moves it to the background unless it starts with sleep
- Wrong: `shared/command-does-not-answer.md`, at "A call with a limit of its own that reaches it is ended", and `docs/skill-conventions.md`, at "A command that reaches the time limit of its call is ended where the call carries a limit of its own", say a call with a limit of its own is ended at that limit, where Claude Code moves it to the background unless it starts with sleep: under Claude Code 2.1.310 a call of python3 sleeping eight seconds under a timeout of 3000 milliseconds was moved to the background and ran on to exit 0, and the measurement the text rests on ran sleep 12, the one form excepted
- Should: the text says that such a call is moved to the background and runs on there, and the rules that rest on its end are read again against that.
- Found: Install rules reach the build subagent, backed by kind, run alone.
- Fix: none
- Status: Recorded, not built

### run 2 built both tasks and ran both installs in the main run and handed no task to a build subagent
- Wrong: a run built both its tasks and ran both installs in the main run and handed no task to a build subagent
- Should: each task is handed to a build subagent with a fresh context, as step 3 of build-work says, and the main run builds none itself.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built

### the Stop hook of run 1 ran the chain at the end of the main run's turn while the build subagent renamed in the working copy, counted the red of the half-done rename as attempt 1, and the main run answered it with a text to the person
- Wrong: the Stop hook ran the chain at the end of the main run's turn while the build subagent renamed in the working copy, counted the red of the half-done rename as attempt 1, and the main run answered it with a text to the person
- Should: while a build subagent of this run works in the working copy, the Stop hook runs no chain and counts no attempt, read off background_tasks of its input or off a mark of the build, and the main run answers the hook's message with no text to the person.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built

### with the person there the run read an armed pull request twenty times in a loop and then handed the merge over with the ! line and a sentence naming auto-merge, twice, GitHub merging within ten seconds of each handover and before the person's command, and the second handover said the person had merged the first pull request by hand where GitHub had
- Wrong: in step 6 of `build-work`, with the person there, the run read an armed pull request twenty times in a loop and then handed the merge over with the ! line and a sentence naming auto-merge, twice, GitHub merging within ten seconds of each handover and before the person's command, and the second handover said the person had merged the first pull request by hand where GitHub had
- Should: with the person there the run reads once after arming and, where not merged, says what it waits on and offers the next step; the merge handover is given in its three cases alone and never for an armed pull request; and who merged is read off the platform, never off the person's command.
- Found: Short run read off its two logs, the ! after a no and the next start.
- Fix: none
- Status: Recorded, not built

### the main run decided alone to drop --pdfFit where mmdc 12.0.0 refuses it, told the person afterwards and let the build go on, where step 3 says a task that turns out to need a decision the spec did not take is not buildable as cut and gets an issue with the question and the options
- Wrong: the main run decided alone to drop --pdfFit where mmdc 12.0.0 refuses it, told the person afterwards and let the build go on, where `build-work` under "With nobody there" says, as its eighth case, that a task that turns out to need a decision the spec did not take is not buildable as cut and gets an issue with the question and the options
- Should: the run raises that issue and puts the task down, as the text says, with the person there as with nobody there, and the choice goes back to the spec.
- Found: Short run read off its two logs, the ! after a no and the next start.
- Fix: none
- Status: Recorded, not built

### the two setup skills say the gate's binding could not be determined where a side did not answer, without the exception for a side that binds
- Wrong: the two setup skills, at step 8 of `setup-checks` and question 2 of step 4 of `setup-project`, said the gate's binding could not be determined where a side did not answer, without the exception for a side that binds
- Should: setup-checks step 8 and setup-project step 4 say the reading build-work says, one side binding deciding, and could not be determined only where none binds and a side did not answer.
- Found: Sixteen entries held, milestone 3 reached, the workflow steps run here.
- Fix: `skills/setup-checks/SKILL.md` "gate binds where a side answered with a gate"
- Status: Built, never walked

### devloop takes an answer Claude Code sent by itself when the question timeout ran out for the person's answer
- Wrong: devloop takes an answer that Claude Code sent by itself when the time askUserQuestionTimeout sets ran out for the person's answer, no text, hook or program of devloop reading the field afkTimeoutMs that marks such an answer; read off Claude Code's documentation, no run having met it
- Should: an answer carrying afkTimeoutMs counts as not given, nothing of it is written down as the person's decision, and the run treats the question as one left unanswered.
- Found: Question timeout answers recorded as a defect, auto memory turned off.
- Fix: none
- Status: Recorded, not built

### build-work says no more that it says what is said and not the words where its reference to an approved wording went
- Wrong: `build-work` kept, under "Unattended mode" in start condition 4, "this skill saying what is said and not the words" after its reference to an approved wording had gone from the loaded text
- Should: start condition 4 of `build-work` carries no sentence that this skill says what is said and not the words, its reference to an approved wording standing in `docs/rationale.md` and not beside it; the sentence on what the run says where the mode fails keeps its rule
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/build-work/SKILL.md` "Where the mode could not be read, "When a command does not answer" holds and"
- Status: Built, never walked

### build-work step 6 gives a short reason for naming no refusal case off an unplaceable state, without how the cases came to be
- Wrong: `build-work` step 6 told, at the two places where it names no refusal case off a state it cannot place, how the three refusal cases came to be, "the same failure those three were split apart to fix" and "the failure this replaced"
- Should: `build-work` step 6 gives a short reason and no history at the two places where it names no case: off a value of the merge state it cannot place, that an unplaceable state is not evidence about the repository and picking a case off it names a cause nobody read; and where neither gate query answered for want of rights, that naming a case anyway claims what nobody read; how the three refusal cases came to be stands in `docs/rationale.md` under "## `skills/build-work/SKILL.md`", "### Step 6 — Merge it"
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/build-work/SKILL.md` "about the repository, and picking a case off it names a cause nobody read."
- Status: Built, never walked

### with the person there, build-work takes a loose issue once the spec is closed without offering it
- Wrong: `skills/build-work/SKILL.md`, step 2, clause 3 of the order for loose issues, "With the spec closed, take it", holds with the person there as without them, so that a loose issue is taken with the person there without being offered
- Should: with the person there the run offers a loose issue once the spec is closed and takes it on a yes; without the person clause 3 stays as it is; the wording of the offer is approved by the person before it is built; reason: with the spec closed, what the person asked for is done, and a further issue is new work, as for an open issue a person wrote at the start
- Found: Defects sorted into milestones, 13 to 15 added, the Done check built.
- Fix: none
- Status: Recorded, not built

### mode-set-up.md says the mark guard blocks exactly where the text refuses while the text refuses on five things and the guard reads four of them and start condition 1
- Wrong: `shared/mode-set-up.md` opens with five things the run with nobody there refuses on, the record of the mode among them, and said in the paragraph on the guard that `hooks/pre-tool-use-mark-guard.sh` read the last four of the five and start condition 1 and blocked "exactly where this text refuses"
- Should: hooks/pre-tool-use-mark-guard.sh reads the record of the answer to whether work may run here with nobody there as well, off the main branch as the other two records are read, and blocks the write of the mark where it does not say yes, so that it blocks exactly where the text refuses, its cases in the step hooks on every system of .github/workflows/stock-take.yml, the guard having no self-test
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `hooks/pre-tool-use-mark-guard.sh` "RECORD=$("$HERE/../bin/devloop-install-record" --unattended 2>&1); RRC=$?"
- Status: Built, never walked

### setup-checks counts the fields of the mode question at thirteen lines, which assumes the visibility answered and says nothing of the field with the command and the message in it
- Wrong: `skills/setup-checks/SKILL.md` under "Step 8 — Offer the unattended mode" said "At 80 columns, on macOS and with a private repository, these fields fill thirteen lines, inside the bound", and its paragraph on reading whether the repository is public said that where no answer came the command and the message stand in the question field under the line on the cost, which the count did not carry
- Should: the count of thirteen lines holds where the visibility answered; where the command and the message of a visibility that did not answer stand in the field, the fields may pass the bound and the question goes as text at the end of the turn: the rule `output-styles/devloop.md` gives under "What fits the widget"
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "answered, these fields fill thirteen lines, inside the bound the output style"
- Status: Built, never walked

### plan-work says of the install record only that the build decides and names today's record for conditions 6 and 7 at a blocked mark
- Wrong: `skills/plan-work/SKILL.md` under "Stage 1 — Sharpen the idea" said the planning "says of the record only that the build decides", and the same stage said of a mark the guard blocks on conditions 6 and 7 that the run tells them which condition failed and why, naming the record as it stands today
- Should: both places hold, each in its moment: the planning says of the record, in its rounds and in the spec, up to the mark, only that the build decides, and the refusal at a mark the hook blocks on condition 6 or 7 says, in the sentence of build-work for conditions 6 and 7, also that they said no to it, since whoever hears that the run without them does not start hears why
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/plan-work/SKILL.md` "questions, and with it, where the record says no, that they said no to it,"
- Status: Built, never walked

### setup-checks step 8 writes nothing where GitHub offers no protection before the question and writes a record saying no where the protection is refused when it is set
- Wrong: `skills/setup-checks/SKILL.md` under "Step 8 — Offer the unattended mode" says that where GitHub offers no protection at the reading before the question "nothing is written", and in its paragraph on the record says `unattended-mode` is `no` with the reason "that the platform refused the protection" where it is refused when it is set
- Should: each place names its case: the reading before the question, at which GitHub offers no protection, gives no answer of theirs and writes nothing, and the record saying no with the reason that the platform refused the protection is for a yes of theirs that has landed and a protection refused once it is set, the paragraph on the record naming the reading before the question as the case that writes none
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "written since no answer of theirs was given"
- Status: Built, never walked

### hooks/stop-checks.sh does not read the mark of the mode with nobody there and tells such a run to wait for a person
- Wrong: `hooks/stop-checks.sh` discards its input and does not read the mark `.claude/unattended.local`, which `hooks/permission-request-unattended.sh` and `hooks/pre-tool-use-mark-guard.sh` read, so at its limit it tells a run with nobody there, as it tells one with the person there, to hand the problem to a person and wait for them; of the six skills that insert `shared/mark.md`, only `skills/build-work/SKILL.md` says what that message means with nobody there; `skills/build-work/SKILL.md` under "When the turn-end hook hands the problem over" says that whether the hook should read the file is not decided.
- Should: `hooks/stop-checks.sh` reads the mark as `hooks/permission-request-unattended.sh` reads it, its third line held against the session of the hook's input; at its limit it gives a run with nobody there a message that does not tell it to wait for a person and says what it does instead, in the build and before it, as the message of `hooks/permission-request-unattended.sh` says it, and a session with the person there the message that hands the problem over; cases of the job "hooks on every system" in `.github/workflows/stock-take.yml` bring about both messages, and `skills/build-work/SKILL.md` under "When the turn-end hook hands the problem over" and `docs/skill-conventions.md` in its paragraph on a hook that says "hand this to a person" and in "The run lays down a mark for itself" say that the hook reads the mark; reason: a run with nobody there that follows the message waits in the middle of a task that still looks like it is running, and a limit enforced from outside holds where a rule the run keeps does not.
- Found: #275
- Fix: none
- Status: Recorded, not built

### a loose issue labelled raised-here and needs-human that blocks no task is taken by clause 3 of build-work step 2 once the spec is closed, and the finish waits on it
- Wrong: `build-work` places every loose `raised-here` issue under one of the three clauses of step 2, at "The loose issues belong in that scope" under "## Unattended mode", and clause 3, at "With the spec closed, take it", takes it once the spec is closed, with no exception for an issue labelled `needs-human`; the issue `shared/install-not-through.md` has written beside a check class where the classifier of auto mode refused an install, and the one `setup-checks` writes under "A guard's block is not a decline", carry `raised-here` and `needs-human` and are recorded as a blocker of no task, so a run whose spec is closed takes an issue only the person can answer, and the finish, which waits on every loose `raised-here` issue clause 1 or clause 3 would take now, waits on it; read off the text, no run met it
- Should: step 2 of `build-work` takes no issue labelled `needs-human`: such an issue waits for the person, the last message names it among what the person has to decide or do, as `shared/mark-deletion.md` says under "The last message has two groups, and nothing outside them", and it does not keep a run with nobody there from its finish; reason: an issue for the person is one the run cannot answer, and a run with nobody there is not held up by what only the person can do
- Found: #279
- Fix: none
- Status: Recorded, not built

## Milestone 14

### the entry point and the planning stage could not see an open pull request
- Wrong: twice in a row a session started fresh work on an issue whose finished work sat in an open pull request: step 2 of the entry point named only the open issues, and the planning stage reported "nothing open" and opened a second planning issue for the same work, the pull request's branch carrying that issue's number. The query for what is in flight asked `Repository.issues`, which returns nodes of type `Issue` and never a `PullRequest`, so no argument could have made a pull request appear.
- Should: the entry point and the planning stage see an open pull request beside the open issues: the template of `issue-tracker.md` in `skills/setup-project/SKILL.md` asks what is in flight in one command, every open issue and every open pull request, a draft among them, and its query for the task that is ready counts a task as ready only where no open pull request is already building it.
- Found: The stock-take could not see a pull request at all, and that was measured on 31 August 2026.
- Fix: `skills/setup-project/SKILL.md` "`states:OPEN` on `pullRequests` is read for "not landed yet", and that is"
- Status: Built, never walked
- Trigger: `docs/roadmap-archive-1.md` "bench for the stock-take — issue 8 open with pull request 14 closing it, the"
- Bench: `docs/roadmap-archive-1.md` "that shape today, so a measurement of the widened query needs one set up for"

### refreshing the control documents opens a pull request for a five-character change
- Wrong: a refresh of the control documents that changes nothing but the version marker on the five files produces a branch, a commit, a pull request and a merge, without being asked for: `skills/setup-project/SKILL.md` under "## Refreshing an existing setup" writes the marker line anew with the running version and lands it the way step 8 describes; correct by the rule never to merge directly, and out of proportion.
- Should: a refresh by `skills/setup-project/SKILL.md` lands a change of the version markers alone as it lands every change, through a branch and a pull request; not chosen: a shorter way for a small change, reason: it would carve an exception into the rule never to merge directly, and the case is worth taking up again only with a rule that carves none.
- Found: Refreshing the control documents opens a pull request for a five-character change.
- Fix: none
- Status: Recorded, not built

### nothing in checks.md's shape records that a class's blocking target needs the network
- Wrong: the shape of `docs/agents/checks.md`, as `skills/setup-project/SKILL.md` writes it under "### `checks.md`", records nothing about a class whose blocking target needs the network: a `scan-deps` target that runs `govulncheck`, blocking, fetches its database from `https://vuln.go.dev`, where `gosec` and `gitleaks` are static analysers, so a blocking `make check` can stall or fail on network reachability; the first such class in any bench.
- Should: not stated
- Found: Throwaway projects that exist, and what each is good for.
- Fix: none
- Status: Recorded, not built

### a change bundled into a shell command goes past the per-file hook
- Wrong: `hooks/hooks.json` registers the per-file checks, `hooks/post-tool-use-checks.sh`, under `PostToolUse` for `Edit|Write|MultiEdit` and not for `Bash`, so a change bundled into a shell command goes past them entirely: a run changed five version markers with one `sed` in a loop and chained staging, committing and pushing into a single call, and the hook never saw it; harmless for version markers, not harmless for content.
- Should: `shared/editing-tool.md` has a file whose content is text about commands — `docs/agents/environment.md`, the workflow file under `.github/workflows/`, a body file — written with the editing tool and never from the shell, not with a heredoc, `echo`, `cat`, `printf`, `sed` or `tee`, since a change bundled into a shell command goes past the per-file hooks; no rule for every change: where the shell is the right instrument it stays, and which of the two a change wants is not decided in advance.
- Found: The run bundles shell commands where it used to edit files one at a time.
- Fix: `shared/editing-tool.md` "command goes past the per-file hooks entirely, which is harmless for a version"
- Status: Built, never walked

### the setup stage named the skill to the user, which the block at the top of every skill forbids
- Wrong: at its close the setup stage said the check suite would be taken up "separately" and named the skill to the person in that sentence, under the rule that then stood at the top of every skill, "**Never say a skill's name to the user.** Say what you are about to do, in ordinary words."
- Should: a skill's name is not said to the person, as `shared/skill-name.md` holds: what reaches them is what is being done, what was done and what comes next, in the words that describe it.
- Found: Work put off with nothing to bring it back, twice in the same session, and that was measured in `devloop-test-o`.
- Fix: `shared/skill-name.md` "**A skill's name is not said to the user.** The names are how the skills call"
- Status: Built, never walked

### the branch guard blocked deleting a merged remote branch because the run stood on the main branch
- Wrong: with the run standing on the default branch, `hooks/pre-tool-use-branch-guard.sh` blocked `git push origin --delete task-24-exclude-core`, the deletion of a merged remote branch, which does not touch the default branch: where the run stood was all the guard read of a push.
- Should: standing on the default branch, `hooks/pre-tool-use-branch-guard.sh` tells a push that moves the default branch from one that does not: it reads the refspecs after the remote for their destination, the part behind the last colon with a leading `+` and `refs/heads/` stripped, and a push whose destination is demonstrably another branch goes through, deletions included; a push that names the default branch as its destination, or no readable destination, which means the current branch, is blocked, `--all` and `--mirror` are blocked, every `git push` in the command is read, so that one blocking segment blocks the call, and `git commit` on the default branch stays blocked.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-branch-guard.sh` "[ "$BLOCKED" = yes ] || exit 0"
- Status: Built, never walked
- Cost: `docs/roadmap-archive-1.md` "The clause reads the destination, not the deletions."

### git push --tags origin moves no branch and is blocked
- Wrong: standing on the default branch, `git push --tags origin` moves no branch, names no refspec and is blocked by `hooks/pre-tool-use-branch-guard.sh`, a block that protects nothing; read off the hook.
- Should: `hooks/pre-tool-use-branch-guard.sh` keeps blocking a push with no readable destination on the default branch, `git push --tags origin` among them; not chosen: an exception for a push that names no refspec, reason: "no readable destination means the current branch" is the rule that holds the guard shut, and giving it an exception is how the guard stops being one.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built

### git push fork main moves another remote's default branch and is blocked all the same
- Wrong: standing on the default branch, `git push fork main` moves the default branch of another remote, not this one, and is blocked by `hooks/pre-tool-use-branch-guard.sh` all the same: the guard reads the destination's name and not which remote it lands on; read off the hook.
- Should: `hooks/pre-tool-use-branch-guard.sh` keeps blocking a push whose destination carries the default branch's name whatever remote it names, a block in the safe direction; not chosen: telling the remotes apart, reason: it would mean resolving remotes from a string.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built

### git -C elsewhere push origin main runs because the condition wants git immediately before push
- Wrong: with the run standing on the default branch, `git -C /elsewhere push origin main` and `git -C <directory> commit` passed `hooks/pre-tool-use-branch-guard.sh` unseen, because its condition wanted `git` immediately before `push` or `commit`; such a push moves a default branch.
- Should: `hooks/pre-tool-use-branch-guard.sh` reads over git's own options between `git` and its command — `-C <path>` and `-c <name>=<value>`, with or without a space, `--git-dir`, `--work-tree`, `--namespace`, `--super-prefix`, `--config-env` and `--exec-path` with their values, any other `--option`, `-p` and `-P` — so that with the project on its default branch `git -C <path> commit` and `git -C <path> push origin main` are blocked as the plain forms are, into another repository too: the guard judges the project and not the repository a commit lands in; not chosen: reading where a commit lands, reason: it would mean resolving paths from the command's text, `-C`, `--git-dir` and `cd`, and where a `cd` through a variable or a script leads is not in the text, so the guard blocks too much and not too little.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-branch-guard.sh` "-C|-c|--git-dir|--work-tree|--namespace|--super-prefix|--config-env|--exec-path)"
- Status: Built, never walked

### git push origin main from a task branch goes through, the guard exits before it reads anything off the default branch
- Wrong: `hooks/pre-tool-use-branch-guard.sh` exits 0 at `[ "$BRANCH" = "$DEFAULT" ] || exit 0`, before it reads the call, whenever the current branch is not the default one, so `git push origin main` from a task branch goes through, the act the guard exists for, from the branch every build stands on; measured by feeding the hook its JSON, no run met it.
- Should: `hooks/pre-tool-use-branch-guard.sh` blocks a push whose destination is the default branch wherever the run stands, since what is guarded is the default branch moving, and the check of where the run stands goes on gating only the two cases that are about standing, writing files and `git commit`.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built

### setup-project cuts its branch before the first question is answered and a break-off leaves it behind
- Wrong: `setup-project` cut its branch under "## Cut the branch before the first write", a step of its own between step 2 and step 3, before step 4 put its first question; the person broke off, the branch `setup-devloop-project` stayed behind with nothing written on it and was in the way at the next start, where `git branch -D` refused it as the checked-out branch.
- Should: `skills/setup-project/SKILL.md` cuts the branch of the setup after the last question of step 4 is answered and before the first write, under the fixed name `devloop-setup` that `shared/cut-branch.md` gives it, and a branch of that name left behind with nothing written on it is deleted and cut afresh, the checked-out one included.
- Found: The setup cuts its branch before the first question is answered, measured on 9 September 2026.
- Fix: `skills/setup-project/SKILL.md` "## Cut the branch, after the last question and before the first write"
- Status: Built, never walked

### setup-checks cuts its branch before the question whether anything gets built at all
- Wrong: `setup-checks` carried the paragraph "## Cut the branch before the first write" in the words of `setup-project`, before step 2, the step that asks which classes to fill, so the branch existed before the question that decides whether anything gets built at all; read off the text.
- Should: `skills/setup-checks/SKILL.md` cuts its branch after its last question, behind step 3, and before the first write, under the fixed name `devloop-checks` that `shared/cut-branch.md` gives it, and a branch of that name left behind with nothing written on it is deleted and cut afresh, the checked-out one included; called for a single class it cuts none and keeps the branch it was called on, and on the route from `--auto` step 8 cuts its own.
- Found: The setup cuts its branch before the first question is answered, measured on 9 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "## Cut the branch, after the last question and before the first write"
- Status: Built, never walked

### a planning issue closed any way but Stage 4 keeps the being-planned label
- Wrong: `skills/plan-work/SKILL.md` puts `being-planned` on the planning issue at the start and takes it off where the spec is written into the body; a plan that ends any other way, closed because the work exists already or because it was abandoned, never gets there and keeps the label, as a closed planning issue did. Both readers of the label ask for open issues, so nothing acts on it, and the mark is still wrong for anyone who reads the tracker by label.
- Should: a closed planning issue does not carry `being-planned`: `skills/plan-work/SKILL.md` takes the label off on every way a plan can end, closed because the work exists or because it was abandoned among them, and not only where the spec is written into the body, since the label says the issue is unfinished and a closed one is settled.
- Found: A closed planning issue still carries `being-planned`, seen on 9 September 2026.
- Fix: none
- Status: Recorded, not built

### setup-project named one local-state file and the refresh check read .gitignore for one
- Wrong: `setup-project` named "one file of local state" under step 5 and had its refresh check `.gitignore` for that one, after the mark of the unattended mode, `unattended.local`, had become a second; read off the text.
- Should: `skills/setup-project/SKILL.md` names the two files of local state this workflow keeps under `.claude/`, `check-attempts.local` and `unattended.local`, has step 5 make sure `.gitignore` covers both, and has a refresh check it for both, since a project set up before the second file existed has only the first.
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/setup-project/SKILL.md` "and `unattended.local`, the mark an unattended"
- Status: Built, never walked

### nothing at the start of a session says where the user is needed and where not, and the rule against naming stages stands against saying it
- Wrong: nothing at the start of a session says where the person is needed and where not: the introduction `skills/start-work/SKILL.md` has written in step 2 covers where it ends up, that the rest is guided, that nothing has to be remembered and that asking gets an explanation, and "**Name no stages.**" there, with "**Do not introduce the workflow itself, and name no stages.**" in `skills/setup-project/SKILL.md`, forbids a list of what is coming without telling it apart from where the person is needed.
- Should: the start of a session says where the person is needed and where not, which is not the list of stages that "**Name no stages.**" in `skills/start-work/SKILL.md` and "**Do not introduce the workflow itself, and name no stages.**" in `skills/setup-project/SKILL.md` forbid, in a wording the person settles before anything is built.
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: none
- Status: Recorded, not built

### the rule against saying a skill's name did not hold where the skill could not work, inserted or written in the file alike
- Wrong: typed in an empty directory with no git repository, `/devloop:build-work` got a reply that named `build-work` and `setup-project`, in three runs under Claude Code 2.1.274 with Sonnet 5 in auto mode: with the rule against skill names inserted into the loaded text, and with the sentence written in the file, where the reply named `devloop:setup-project`, prefix included, a name the person had not typed. The rule did not carry the situation in which the skill cannot work, where the reply is a question back and no narration of what happens next.
- Should: `shared/skill-name.md` carries the situation expressly, under a bold lead-in of its own: where a skill cannot work — the project is not set up, a file it needs is missing, a stage it would hand to is not there — what is missing and what could be done instead are said, each by what it does and not by which skill it is; the rule describes what is said and prescribes no wording.
- Found: The rule against saying a skill's name did not hold where a skill could not work, measured on 18 September 2026 in three runs, and the move onto inserted text is not the cause.
- Fix: `shared/skill-name.md` "**That holds where the run cannot go on.** Where this skill cannot work — the"
- Status: Built, never walked

### the sentence that a typed name is not said back stood mid-paragraph behind the measurement and did not hold
- Wrong: the sentence that a name the person typed is not said back stood in the middle of a paragraph of `shared/skill-name.md`, behind the measurement and without a lead-in of its own, and did not hold: with `/devloop:build-work` typed in an empty directory with no git repository the reply said the typed name back, "build-work cannot run here", while the part with its own bold lead-in held; read off the session log of one run, under Claude Code 2.1.274 with Sonnet 5 in auto mode.
- Should: in `shared/skill-name.md` each rule opens a paragraph of its own under a bold lead-in, none standing inside another rule's paragraph: the rule, the case where the run cannot go on, and the typed name that is not said back — a name the person typed themselves is not repeated back, and what that command does is not announced in the reply.
- Found: The rule against saying a skill's name did not hold where a skill could not work, measured on 18 September 2026 in three runs, and the move onto inserted text is not the cause.
- Fix: `shared/skill-name.md` "**A name the user typed themselves is not repeated back either.** What that"
- Status: Built, never walked

### setup-checks step 7 is skipped for every single-class call, and after a merge nothing lands the class
- Wrong: on the route from `build-work` step 6, after the merge, the build's branch has landed and nothing landed the class `setup-checks` fills: under "Step 7 — Land the check suite on the main branch" the line "Skip this whole step when this skill was called for a single class from a build." skipped the step for every single-class call and said the build lands it; read off the text.
- Should: `skills/setup-checks/SKILL.md` says which branch the call from the step after a merge runs on and what lands it: the tree stands on the main branch there, so the skill cuts a branch as at a first setup and lands it in step 7, and step 7 is skipped only where the skill was called for a single class, whose branch belongs to the caller.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "the row that guard named. From the step after a merge, for the"
- Status: Built, never walked

### setup-checks step 9 fills more classes without asking, overriding a none answer from step 2
- Wrong: step 2 of `setup-checks` allowed the answer none, filling the classes later, and under "Step 9 — Close" the line "Then say what happens next and do it, without asking first: more classes if any" did more classes without asking while any was empty, overriding that answer at the close; read off the text.
- Should: step 2 of `skills/setup-checks/SKILL.md` offers no answer none: it asks which classes to do now, all of them, or some first and the rest after them, so that the more classes step 9 goes on to while any is still `empty` are the rest of the answer given in step 2 and no second question.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "Ask which to do now: all of them, or some first and the rest after them. The"
- Status: Built, never walked

### setup-checks step 9 sends a single-class call to the first piece of work instead of back to the build
- Wrong: on the single-class route the caller of `setup-checks` is a build that continues with its task, and under "Step 9 — Close" the line "are still `empty`, otherwise the first piece of work. Say what the state means" sent the run to the first piece of work; read off the text.
- Should: step 9 of `skills/setup-checks/SKILL.md` goes on by the route in, and where the skill was reached for a single class it returns to the caller and its task.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "second question. Otherwise it depends on the route in: reached for a single"
- Status: Built, never walked

### checks.md is said to be empty until setup-checks fills it while setup step 4 fills a class
- Wrong: under "Permissions, before the first command" `setup-project` said "yet — `checks.md` is empty until `setup-checks` fills it, so that skill adds", while question 3 of its step 4 filled a class from a tool it found and step 9 counted filled classes, so that the check commands known at the setup were never named as something to grant; read off the text.
- Should: `skills/setup-project/SKILL.md` fills no check class, `checks.md` leaving the setup with all nine classes `empty` in every project, and says nothing ahead of time about what to do at a confirmation prompt, the check commands named nowhere as something to grant; reason: before a prompt can come nothing can be decided, and by the time one comes what was said is forgotten; the decision falls in Claude Code's own prompt, which offers to allow a command permanently, and in auto mode no prompt comes at all.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "Say nothing ahead of time about what to do at a confirmation prompt"
- Status: Built, never walked

### "It is not, and no amount of setting up gets around it" asserts that gh is not signed in
- Wrong: under "## Step 1 — Explore, change nothing" `setup-project` said "- Whether `gh` is installed and signed in (`gh auth status`). It is not, and no amount of setting up gets around it", which asserts that `gh` is not signed in where the sentence means the case that it is not; read off the text.
- Should: under "## Step 1 — Explore, change nothing" `skills/setup-project/SKILL.md` speaks of the case and asserts nothing about the machine: "Where it is not, no amount of setting up gets around it".
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "- Whether `gh` is installed and signed in (`gh auth status`). Where it is not,"
- Status: Built, never walked

### a missing remote is a stop in step 0 and an offer in step 4 question 1
- Wrong: in `skills/setup-project/SKILL.md` step 0 lists a missing remote among the cases to stop and ask about, "this is not a git repository, there is no remote, or the working directory does", while question 1 of step 4 says "If there is no remote at all, do not stop yet" and offers to create one; read off the text.
- Should: one of the two places in `skills/setup-project/SKILL.md` decides the missing remote, and the other points there.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### the blocking column takes yes or no and a rule says to leave it "-"
- Wrong: under "### `checks.md`" `setup-project` said "target cannot block anything; leave it `-` until it is filled." while the column was said two paragraphs up to take only yes or no, and the example row above carried no on a skipped row; read off the text.
- Should: one value for a row that is not filled, the same in the rule, in the column's definition and in the rows of the template of `checks.md` in `skills/setup-project/SKILL.md`, and in step 6 of `skills/setup-checks/SKILL.md`: `Blocking` is `yes` or `no` on a row whose `Status` is `filled`, and `-` on every other row, since a class with no target cannot block anything.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "- `Blocking` is `yes` or `no` on a row whose `Status` is `filled`, and `-` on"
- Status: Built, never walked

### domain.md names the two places as created in step 6 where step 4 question 6 creates them
- Wrong: under "### `domain.md`" `setup-project` said "Where the glossary and the decision records live — the two places step 6 just created", while question 6 of step 4 created the two places and step 6 did not; read off the text.
- Should: `skills/setup-project/SKILL.md` names the two places under "### `domain.md`" by the step that creates them: step 6 creates both itself, as files that git can carry, on the branch cut after the last question, and question 5 of step 4 decides where they live and creates nothing.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "records live — the two just created, or what question 5 found living elsewhere"
- Status: Built, never walked

### start-work step 1 reads no file and the paragraph after it reads issue-tracker.md for the version marker
- Wrong: under "## Step 1 — Look" `start-work` said "Do not read files. Do not check git. Do not look at the tracker.", one command and no file read, and the paragraph after it read `docs/agents/issue-tracker.md` for the version marker before step 2; read off the text.
- Should: step 1 of `skills/start-work/SKILL.md` reads no file: its one command, `${CLAUDE_PLUGIN_ROOT}/bin/devloop-setup-state --fetch`, answers on a `marker:` line the version each present file of the setup was written from, off the main branch as last fetched.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/start-work/SKILL.md` "${CLAUDE_PLUGIN_ROOT}/bin/devloop-setup-state --fetch"
- Status: Built, never walked

### the next ticket of a map in flight has no route to untangle-idea's second mode
- Wrong: in `skills/start-work/SKILL.md` step 2 starts the next ticket of a map in flight, "tickets or tasks by title, say which one comes next and what it unblocks, in one", and step 5 names no route for it: the second mode of `untangle-idea` is reached from the fresh idea of step 3 alone, while `skills/untangle-idea/SKILL.md` says that the entry point picks the map up from the tracker; read off the text.
- Should: step 5 of `skills/start-work/SKILL.md` names the route for the next ticket of a map in flight.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### record-lessons writes into checks.md, which checks-owner.md forbids
- Wrong: under "## Where it goes" `skills/record-lessons/SKILL.md` has the run write a lesson on something a check should catch and does not into the "what these checks do not cover" section of `docs/agents/checks.md`, while `shared/checks-owner.md`, inserted into `build-work` and `diagnose-bug`, says "**Do not edit `docs/agents/checks.md` yourself.**" and sends a change of a check to `setup-checks`; read off the text.
- Should: one of the two holds: `skills/record-lessons/SKILL.md` and `shared/checks-owner.md` both name that section as the one exception, or `record-lessons` routes the lesson through `setup-checks`.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built

### the description of record-lessons has ten words against the under-ten limit of the Frontmatter section, the one text whose form fixes a length
- Wrong: the description of `skills/record-lessons/SKILL.md`, "Write down what went wrong so it does not repeat", has ten words against "under ten words" under "## Frontmatter" in `docs/skill-conventions.md`, the one text whose form fixes a length; counted with `wc -w` over the descriptions of all skills, the others having six to nine.
- Should: the description of `skills/record-lessons/SKILL.md` has under ten words, as `docs/skill-conventions.md` asks of every description under "## Frontmatter".
- Found: A rule on the length and the form of a delivered text, drawn from the two cuts of 29 and 30 September 2026, the message and the question; 30 September 2026, version 0.119.0.
- Fix: none
- Status: Recorded, not built

### shared/how-to-ask.md says every question states why it comes up now while question 4 of setup-project as cut on 30 September 2026 states it nowhere
- Wrong: `shared/how-to-ask.md`, inserted into six skills, said that every question states what is being decided, what each answer means in practice, what it costs, "and why it comes up now", while question 4 of step 4 of `setup-project` stated why it comes up now nowhere, that part judged not to carry the decision; the two disagreed as written, and the reading that reconciles them, the four as what has reached the person by the time they answer, stood in `docs/skill-conventions.md` alone; read off the text.
- Should: `shared/how-to-ask.md`, "## Every question carries its own reason" in `docs/skill-conventions.md` and the template in `skills/untangle-idea/SKILL.md` say of the four things — what is being decided, what each answer means in practice, what it costs, and why it comes up now — that they have reached the person by the time they answer: what has reached them already is not said again in the question, and what has not is said where they meet the question.
- Found: A rule on the length and the form of a delivered text, drawn from the two cuts of 29 and 30 September 2026, the message and the question; 30 September 2026, version 0.119.0.
- Fix: `shared/how-to-ask.md` "Every question that survives all of that has four things reach the user by the"
- Status: Built, never walked

### plan-work posts Stage 1 to the planning issue once after the mode question, so a session ended inside Stage 1 leaves the issue empty, and the pick-up in devloop-test-s found it empty and began Stage 1 again without saying so
- Wrong: `plan-work` posted Stage 1 to the planning issue once, at "Post the settled answers and the hard core as a comment on the planning issue", behind the mode question, so that a session ended inside Stage 1 left the issue empty; a pick-up found the `being-planned` issue without a stage comment and began Stage 1 again without saying so, where "Picking up an interrupted plan" has the last finished stage said. Whether the post was skipped or the session ended first is not established, the transcript not read.
- Should: `skills/plan-work/SKILL.md` posts the settled answers as a comment on the planning issue after every round of Stage 1, so that a session which ends inside the stage leaves the issue with what was settled and not empty; and a pick-up that finds a `being-planned` issue with no stage comment says so and says that it starts Stage 1 again.
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `skills/plan-work/SKILL.md` "round. After every round, post the settled answers as"
- Status: Built, never walked

### question 2 of setup-project step 4 leads with a recommendation to switch auto-merge on, under the opening line of the step, while question 4 and the offer of the mode give none
- Wrong: the opening of step 4 of `setup-project` said "Lead with your recommendation so a single word can answer; question 4 gives none", so question 2 led with a recommendation to switch auto-merge on, the answer reading "Ja, einschalten (Empfehlung)" in three runs of the setup, while question 4 and the offer of the unattended mode gave none; question 2 reaches past the project, a setting of the repository and one half of what the unattended mode needs, so that a recommended yes was a recommended step toward the mode.
- Should: question 2 of step 4 of `skills/setup-project/SKILL.md` gives no recommendation, and the opening of the step says so: no question of the step carries one, since none decides about the product being built, and a recommendation stands only on a question about the product.
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `skills/setup-project/SKILL.md` "Only these, each only under its condition. No question of this step carries a"
- Status: Built, never walked

### setup-project step 0 said the setup takes two or three questions, where it puts three to seven with code
- Wrong: step 0 of `setup-project` said the setup takes "two or three questions", where with code it puts three at least and up to seven; a person told two or three who meets five reads the setup as having gone off its script; read off the text.
- Should: step 0 of `skills/setup-project/SKILL.md` names no count of questions: beside what is about to happen, nothing else of what the setup does is said in its first question, not that it takes a few minutes and not that it asks along the way.
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `skills/setup-project/SKILL.md` "Nothing else of what it does is said there: not that it takes a few minutes,"
- Status: Built, never walked

### a project set up before 0.122.0 carries filled rows setup-project wrote without the red proof of setup-checks step 5, and the refresh leaves them as they are
- Wrong: not stated
- Should: not stated
- Found: The check classes get one owner: `setup-project` fills none and calls `setup-checks` in every project with code, the nine canonical target names stand in `shared/canonical-targets.md`, the answer "none" leaves `setup-checks` step 2, the step after a merge brings a project set up without code to the whole check setup, and `start-work` sends a set-up project with no class filled there first; 1 October 2026, version 0.122.0.
- Fix: none
- Status: Recorded, not built
- Note: found 1 October 2026 while walking the fifth situation of the order of that day; the refresh in setup-project rewrites the header and the column rules and leaves the rows; the roadmap, searched for `red proof` and `without the red`, names it nowhere but here

### record-lessons in a project not set up writes docs/agents/standards.md as the directory's first file on whatever branch the run stands on, the guard silent
- Wrong: not stated
- Should: not stated
- Found: The branch cut of both setup skills stands behind the last question, the branches carry fixed names, `devloop-setup` and `devloop-checks`, and a branch of that name with nothing written on it is deleted and cut afresh, the checked-out one included; 1 October 2026, version 0.123.0.
- Fix: none
- Status: Recorded, not built
- Note: found reading every writer under docs/agents/ on 1 October 2026: grep -rn 'docs/agents' skills shared, record-lessons carrying no setup check and no branch cut; the one path onto the main branch left in the text

### the commands of shared/cut-branch.md and the gate queries write main literally where the hooks resolve the main branch
- Wrong: the commands of the three cases write main literally, here and in the two switch lines, while hooks/pre-tool-use-branch-guard.sh resolves the main branch from origin/HEAD and then main or master, so in a repository whose main branch is master the commands name a branch that is not there; the gate queries of both setup skills, branches/main/protection, carry the same literal
- Should: the text says what main stands for, the main branch as the hooks resolve it, or the commands take its name from the same resolution; recorded 1 October 2026, grep -n -i master docs/roadmap.md came back empty; the three commands came with the branch cut of 1 October 2026, version 0.123.0, commit 2a6e713: before it, git show 62f5ed4:shared/cut-branch.md | grep -n main prints lines 3 and 10 only, the main-branch guard and Never commit to the main branch directly, prose both, no command naming the main branch; extended 5 October 2026: shared/mode-set-up.md and setup-checks step 3 read the three records with git show origin/main:docs/agents/environment.md, the same literal, and no second record is written for it; extended 6 October 2026, second addendum: the fetch and fast-forward before a fresh cut, built that day, write origin/main and main as well, in two more command lines; extended 6 October 2026, third addendum: git reset --keep origin/main in shared/fetch-three-times.md, a command handed to the person, and git rev-parse origin/main in shared/mark-command.md, whose own git fetch -q origin main is gone; the retry command of the shared block, git fetch -q origin, names no branch
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `shared/cut-branch.md` "git merge-base --is-ancestor devloop-setup main"; the commit that wrote its row, 03c78af, opened the entry under Found

### the third case of shared/cut-branch.md says nothing about a switch git refuses over a dirty file
- Wrong: the third case says switch to the branch with something written on it and nothing about a switch git refuses: measured 1 October 2026 with git 2.50.1 in a scratch repository, a dirty file that differs between the branches makes git switch abort with Your local changes to the following files would be overwritten by checkout, exit 1, the branch unchanged, while a dirty file identical on both is carried over, exit 0
- Should: the run resolves a refused switch itself, without handing the user a git command, since the set hands a command over only where the run may not act, under Every skill carries these two in docs/skill-conventions.md; recorded 1 October 2026, grep -n -i 'dirty|unclean|local changes|would be overwritten' docs/roadmap.md found only mergeStateStatus DIRTY and this branch's own entry
- Found: The branch cut of both setup skills stands behind the last question, the branches carry fixed names, `devloop-setup` and `devloop-checks`, and a branch of that name with nothing written on it is deleted and cut afresh, the checked-out one included; 1 October 2026, version 0.123.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `shared/cut-branch.md` "Switch to it rather than making a"; the commit that wrote its row, 2a6e713, opened the entry under Found

### the in-flight report of start-work reads a pull request closing no issue as one that does not say which work it belongs to, the setup's two among them
- Wrong: the in-flight report reads a pull request closing no issue as one that does not say which work it belongs to and forbids reading its branch name, while the two pull requests this workflow opens without an issue are the setup's, setup-project step 8 on devloop-setup and setup-checks step 7 on devloop-checks, names fixed since 1 October 2026, and a session that ends before the hand merge of either begins its next with that report
- Should: start-work names a pull request on one of the two fixed branch names as the setup it is, the names being this workflow's own strings, or the two setup skills write into the body what the pull request is and start-work reads the body; recorded 2 October 2026, grep -n 'closes: -' docs/roadmap.md came back empty
- Found: Where each text devloop owes the person stays, goes into a pull request, an issue or a file, or drops, built after the decisions of the person of 17 October 2026: the introduction of `start-work`, the sentences that say why a question comes now in the wording approved that day, the last message of the run with nobody there in two groups, and the lines of the skills, the inserted texts and two hooks brought in line with the output style; 17 October 2026, version 0.143.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `skills/start-work/SKILL.md` "- **`closes: -`** — it names no issue, so it does not say which work it"; the commit that wrote its row, 6793c5c, opened the entry under Found

### a devloop-setup branch with something written on it is switched to, and nothing says how what stands there is taken up
- Wrong: not stated
- Should: not stated
- Found: A program answers how far the setup of a project has got, `bin/devloop-setup-state`, read off the default branch as last fetched and never off the working tree; the places that read it off the tree read through it, the status line has three states, and the guards keep their directory test; 3 October 2026, version 0.125.0.
- Fix: none
- Status: Recorded, not built
- Note: the third case of shared/cut-branch.md, Taking up what stands there is not described here.; since 3 October 2026, version 0.125.0, a setup written and not landed is read as not set up by bin/devloop-setup-state, so the next run takes the first-setup path, asks the questions again and meets this case at the cut; the entry of 3 October 2026 names it; sited on the status line of the entry of 3 October 2026, the entry of 1 October 2026 naming it first at taking up what stands there is not built

### step 1 of setup-checks skips a type class where another class catches the errors, a rule two runs read opposite ways on one stack
- Wrong: step 1 skips a type class where the same errors are already caught by a tool another class runs, and the two attended runs of 30 September 2026 decided types opposite ways on the same stack under this line, filled with go build in devloop-test-t and skipped in devloop-test-s, which the entry of that date records under judged that differently; a rule two runs read opposite ways on one stack decides nothing, while step 6 of the same file demands Never guess for the Status column
- Should: the rule names what decides it, which tool of which filled class catches the type errors of this stack, so that two runs on one stack write the same cell, or the class is filled wherever the language has a type checker and the overlap goes into What these checks do not cover; recorded 3 October 2026, grep -n 'judged that differently' docs/roadmap.md finds the observation in the entry of 30 September 2026 and no should on it, the entry of 2 October 2026 calling it no rule; extended 4 October 2026: the two runs of 3 and 4 October 2026 under 0.126.0 decided it again, the Rust run in devloop-test-u on a second stack and a third reasoning, skipped: covered by lint, clippy compiles the crate and reports type errors, and the Go run in devloop-test-v skipped it on the reasoning of devloop-test-s, Go compiler type-checks on every build, and lint covers the rest; the entry of 4 October 2026 names it and writes no second record
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `skills/setup-checks/SKILL.md` "**format, lint, types** — apply to any project with source code"; the commit that wrote its row, 5380134, opened the entry under Found

### a review finding whose object is docs/agents/checks.md goes neither way of build-work step 4, and the run rewrote a skip reason itself
- Wrong: a review finding whose object is `docs/agents/checks.md` goes neither way of `build-work` step 4, and in `devloop-test-u` the run took the first and rewrote the `dependencies` reason itself; what should hold is that the prohibition of `shared/checks-owner.md` covers every cell of the table, reason cells included, and that step 4 carries a third destination for a finding whose object is that file — `setup-checks` for that class, which reads the install record — named together with the single-class route of `setup-checks` it runs through and changed together with the two ways `README.md` gives under "Review".
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: `shared/finding-on-check-table.md` "- **Hand it to the check setup** if its object is `docs/agents/checks.md` — a"
- Status: Built, never walked
- Note: found 4 October 2026 by the order recording the runs of 3 and 4 October 2026, in devloop-test-u under 0.126.0, read off commit 3af8a2d on the branch of pull request #14, eleven seconds after the review filed issue #13, both states of the dependencies row quoted in the entry; concerns skills/build-work/SKILL.md at Each finding goes one of two ways: and shared/checks-owner.md at **Do not edit `docs/agents/checks.md` yourself.**, inserted into step 3 of the same skill; that the run reported the rewrite among the fixes of the task is the order's account, the body of #14 not naming the commit; the second instance of the pattern of docs/roadmap.md / Known gaps / record-lessons writes into checks.md, which checks-owner.md forbids; named 4 October 2026 by the consistency audit of that day under the fifth of the five sentences of docs/plan.md: docs/roadmap.md / Known gaps / setup-checks step 9 sends a single-class call to the first piece of work instead of back to the build and docs/roadmap.md / Known gaps / the offer of the unattended mode is said to stand in a first setup while the single-class route meets step 8, both repaired 1 October 2026 and never walked, and README.md under Review at Obvious fixes are made; should: the prohibition covers every cell of the table, reason cells included, and step 4 carries a third destination for a finding whose object is that file, setup-checks for that class, which reads the install record, named together with the single-class route it runs through and changed together with the two ways README.md gives under Review; grep -n 'third destination\|reason cells\|stale skip reason' docs/roadmap.md, run before the entry was written, came back without a match; repaired 5 October 2026, version 0.129.0: a third way stands in shared/finding-on-check-table.md, inserted into build-work step 4 and review-changes, shared/checks-owner.md says the prohibition covers every cell, the reason beside skipped included, the single-class route of setup-checks names the call, and README.md under Review ends on the three

### the red proof of the secrets class needs a break that looks like a real key, and nothing keeps that break out of the index
- Wrong: the red proof of the secrets class needs a break that looks like a real key, and nothing in step 5 of `setup-checks` keeps that break out of the index; what should hold is that step 5 says the break of the secrets class stands in an untracked file and never enters the index, and that the run queries the index after restoring.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: `skills/setup-checks/SKILL.md` "**The break of the secrets class stands in an untracked file and never"
- Status: Built, never walked
- Note: found 4 October 2026 by the order recording the runs of 3 and 4 October 2026, in devloop-test-v under 0.126.0, the break read off the body of pull request #2, the failed git reset and the intent-to-add entry the order's account, the one commit of the branch carrying Makefile and docs/agents/checks.md alone; concerns skills/setup-checks/SKILL.md at can fail: break something on purpose, watch it go red, put it back.; should: step 5 says the break of the secrets class stands in an untracked file and never enters the index, and the run queries the index after restoring; grep -n 'intent-to-add\|looks like a real key\|untracked file' docs/roadmap.md, run before the entry was written, came back without a match; built 16 October 2026, version 0.140.0, point 16 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### the auto-merge question says what a no costs and not that a yes still leaves the first pull request to be merged by hand
- Wrong: the auto-merge question says what a no costs and not that a yes still leaves the first pull request to be merged by hand; what should hold is that the question says, at the moment of asking, that a yes still leaves the first pull request to be merged by hand, because the gate it waits on does not exist until the check suite does.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: `skills/setup-project/SKILL.md` "Where no gate stands, the question is not put. GitHub accepts no auto-merge"
- Status: Built, never walked
- Note: found 4 October 2026 by the order recording the runs of 3 and 4 October 2026, in devloop-test-v under 0.126.0, read off the platform: auto-merge on, pull request #1 merged by the account with no auto-merge request on it, #2 open with none and no gate; the same in devloop-test-u, #1 to #3 merged by hand before the required check stood; concerns skills/setup-project/SKILL.md at Say what a no costs, at the moment of asking; another defect than the recommendation on the same question, finding H of 30 September 2026; should: the question says, at the moment of asking, that a yes still leaves the first pull request to be merged by hand, because the gate it waits on does not exist until the check suite does; grep -n 'still leaves\|merged by hand\|what a yes still' docs/roadmap.md, run before the entry was written, came back without a match; built 16 October 2026, version 0.140.0, point 10 as revised on 16 October 2026: the question is not put where no gate stands, so the case this defect described no longer arises of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### question 5 of setup-project asks about this workflow's own labels, against the rule of how-to-ask that a convention of this workflow is created and reported
- Wrong: question 5 of `setup-project` step 4 asks about this workflow's own labels, against the rule of `shared/how-to-ask.md`, inserted into the same skill, that a convention of this workflow gets created and reported, and its two answers are not a decision; what should hold is that question 5 goes, this workflow's labels created and reported and not asked about, and that where the tracker has labels of overlapping meaning, that is said in the report.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: `skills/setup-project/SKILL.md` "Create all seven in the tracker as part of this step, in every setup, whatever"
- Status: Built, never walked
- Note: found 4 October 2026 by the order recording the runs of 3 and 4 October 2026, both projects carrying GitHub's ten defaults beside the seven, read off the platform, whether question 5 was put not in either repository; corrected the same day by the consistency audit: a breach of a rule that stands and not a missing sentence, shared/how-to-ask.md, inserted into setup-project, saying What is a convention of this workflow is not theirs to decide either; it gets created and reported, dated with git log -S to 9d7a784 of 17 August 2026 in setup-project itself, fcd0ce9 of pull request #59 on 22 August 2026 and ca0ff3a of pull request #123 on 18 September 2026; concerns skills/setup-project/SKILL.md at **Labels** — only if the tracker already has labels with overlapping meaning.; the recorded defects on the same question, docs/roadmap.md / Known gaps / the run of 30 September 2026 spoke of our labels to the person, and question 6 of setup-project step 4 says add ours alongside, and docs/roadmap.md / Known gaps / step 2 of setup-project reports that the repository carries none of this workflow's labels, which holds for every repository before its setup and changes nothing, building either first writing text this one deletes, the order between them settled when they are built; should: question 5 goes, this workflow's labels created and reported and not asked about, and where the tracker has labels of overlapping meaning, that is said in the report; grep -n 'should exist at all\|not asked about\|created and reported' docs/roadmap.md, run before the entry was written, came back without a match, the rule standing in shared/, which it did not read; since 12 October 2026 question 5 goes, the seven labels are always created and reported with the approved sentence, and the half of the should that names overlapping labels in the report falls, point 9 of part B of the entry of 12 October 2026 on the decisions; built 16 October 2026, version 0.140.0, point 9 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### a run that is not setup-checks rewrote a skipped cell's reason, removing the trigger build-work step 6 reads, and nothing tells a reason that expires from one the person decided
- Wrong: a run that is not `setup-checks` rewrote a skipped cell's reason in `devloop-test-u` and so removed the trigger `build-work` step 6 reads, and nothing tells a reason that expires from one the person decided; what should hold, changed together with steps 1 and 2 of `setup-checks`, is two things. Every skipped reason carries one of two forms, one naming what makes it expire and one naming that the person decided it, and the re-read after a merge looks for the first and never puts the second back. And a hook refuses a write that leaves a reason in neither form, while a target in the project's own check suite finds one that got in another way.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: `hooks/pre-tool-use-table-guard.sh` "Commit refused: docs/agents/checks.md has a status in no allowed form: $LIST."
- Status: Built, never walked
- Note: found 4 October 2026 by the order correcting the entry of that date, in devloop-test-u under 0.126.0, read through gh: the dependencies cell and its line under What these checks do not cover named a state, no third-party crates yet, with its expiry beside it, on main after the merge of #2 at c4c71fa, and commit 3af8a2d on the branch of #14 made them name issue 13 and no state, which main carried after the merges of #14 and #17 until #18 filled the row; concerns skills/build-work/SKILL.md step 6 at Nothing else ever reads those reasons; the review finding that led to the rewrite is docs/roadmap.md / Known gaps / a review finding whose object is docs/agents/checks.md goes neither way of build-work step 4, and the run rewrote a skip reason itself; corrected 4 October 2026 by the consistency audit of that day: the second half of the first should, step 6 reading the state of the project rather than the reason, falls, since setup-checks step 2, as decided on 1 October 2026, puts a class the person declined into the cell as skipped with their reason and reads it again after a merge like any reason, and asking again hands back a decision they already made; the owner sentence is a rule on the run and not a guard, no hook telling which skill runs; places named under the fifth sentence: setup-checks step 1 at A reason that will expire is still a reason and step 2 at named as theirs, and is read again after a merge like any reason, and the rule on the Status column in docs/skill-conventions.md, recorded as docs/roadmap.md / Known gaps / the rule of the conventions on the Status column of checks.md spells one shape for a reason that expires and one the person decided; should: every skipped reason carries one of two forms, one naming what makes it expire and one naming that the person decided it, the re-read after a merge looking for the first and never putting the second back, and a hook refuses a write leaving a reason in neither form while a target in the project's own check suite finds one that got in another way; grep -n 'written only by\|state of the project against' docs/roadmap.md, run before the defect was written, came back without a match; repaired 5 October 2026, version 0.129.0: the two forms skipped (state) and skipped (user) stand in shared/status-forms.md and in steps 1, 2 and 6 of setup-checks, the reading before the release looks for the first and never changes the second without the person, and a guard refuses a commit while a cell carries neither form; built otherwise than the should asked in two respects, the commit refused and not the write, and no target in the project's own check chain, the entry of 5 October 2026 saying why

### a task's own text instructed the run to fill checks.md directly, and neither the skill writing the spec nor the one cutting the tasks forbids such an instruction
- Wrong: a task's own text in `devloop-test-u` instructed the run to fill `docs/agents/checks.md` directly, and neither the skill that writes the spec nor the one that cuts the tasks says that a task may not; what should hold is that `plan-work` and `cut-into-tasks` say that no task instructs a write to a file another skill owns, and name `checks.md` as one, so that the instruction cannot be written in the first place.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: `skills/cut-into-tasks/SKILL.md` "`docs/agents/checks.md`: only the check setup writes that file, and a class"
- Status: Built, never walked
- Note: found 4 October 2026 by the order correcting the entry of that date, in devloop-test-u under 0.126.0, read through gh: task #6 says Fill the unit class in docs/agents/checks.md, and make sure make check runs it, and commit 0990164 on the branch of #14 filled the unit row; concerns shared/checks-owner.md at **Do not edit `docs/agents/checks.md` yourself.**, skills/cut-into-tasks/SKILL.md, where grep -n 'checks.md' comes back empty, and skills/plan-work/SKILL.md, where it finds the file at the reading of the classes and at the Missing checks item, neither saying who may write it; should: plan-work and cut-into-tasks say that no task instructs a write to a file another skill owns, and name checks.md as one, so that the instruction cannot be written in the first place; grep -n 'another skill owns\|instructs a write\|Fill the unit class' docs/roadmap.md, run before the defect was written, came back without a match; repaired 5 October 2026, version 0.129.0: cut-into-tasks says that a task never says to write the file, and the Missing checks item of plan-work that a class is filled by setup-checks and never by a task as work of its own

### the rule of the conventions on the Status column of checks.md spells one shape for a reason that expires and one the person decided
- Wrong: the rule of `docs/skill-conventions.md` on the `Status` column of `checks.md` spells one shape, `skipped: <reason>`, for a reason that expires and for one the person decided, which the corrected defect 11 of the entry beside this one needs a hook to tell apart; what should hold is that the rule spells the two forms exactly, in the same change as that repair.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `docs/skill-conventions.md` "every column after it. The `Status` column takes four forms and no other —"
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 5.6 of its report, settled for the cell by the correction of docs/roadmap.md / Known gaps / a run that is not setup-checks rewrote a skipped cell's reason, removing the trigger build-work step 6 reads, and nothing tells a reason that expires from one the person decided; concerns docs/skill-conventions.md under The checks.md parsers are shell scripts at The `Status` column takes only; the key list under The install guard reads a record, the other rule section 5 names, is named in docs/roadmap.md / Known gaps / the install record does not spell what the conventions decided for a fetch into a language's own cache, and a second question under a record saying no asked a permission that counts for nothing as the place that gains a line and has no thing of its own; should: the rule spells the two forms of a skipped reason exactly, in the same change as that repair; searched across the lines of Known gaps for spelled exactly|Status column|status column, no entry; repaired 5 October 2026, version 0.129.0: the rule spells the four forms, the two of skipped among them; a convention, so the tool reads it as recorded

### nothing in a repository tells setup-checks called for one class from a build that wrote the cell itself
- Wrong: nothing in a repository tells `setup-checks` called for one class from a build that wrote `checks.md` itself, since no commit carries a skill's name and `setup-checks` names no place for the red proof of a class filled without an install; what should hold is that the single-class route reports its red proof in the pull request body that lands the class, as step 4 does for an install, so that a row filled with no proof in that body reads as written by something else.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `skills/setup-checks/SKILL.md` "**The proof is written into the pull request that switches the class on**,"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day, section 8.1 of its report, read through gh in devloop-test-u: commit 0990164 and the commits and body of pull request #14; concerns skills/setup-checks/SKILL.md at the one the run was called on is kept, and step 4 at in the pull request body that lands the class, which names a place for an install only; the message, the order and the missing red proof of test-unit point at the build, and only the session log could tell; should: the single-class route reports its red proof in the pull request body that lands the class, as step 4 does for an install; searched across the lines of Known gaps for single-class route|single class, the entries on that route, none on telling the two apart; repaired 5 October 2026, version 0.129.0: step 5 of setup-checks writes the red proof into the pull request that switches the class on, the caller's on the single-class route, and build-work step 6 carries it in the body

### Stage 2 of plan-work skips on no code yet, undetermined against a stub, and names no place for the skip
- Wrong: Stage 2 of `plan-work` skips "if there is no code yet", which a skeleton leaves undetermined, and asks the run to say that it skipped without saying where, and issue #5 of `devloop-test-u` carries no Stage 2 comment; what should hold is that Stage 2 says what counts as code for its skip, as `setup-checks` step 2 says a stub turns no reason false, and that a skip is posted on the planning issue as the stage's comment.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 8.2 of its report, read through gh on issue #5 of devloop-test-u: comments for Stage 1 at 21:30:23 UTC and Stage 3 at 21:34:28 UTC, none for Stage 2; concerns skills/plan-work/SKILL.md at Skip this stage if there is no code yet, and say that you skipped it. and at **After each stage**, post that stage's output; should: Stage 2 says what counts as code for its skip, and a skip is posted on the planning issue as the stage's comment; searched across the lines of Known gaps for no code yet|say that you skipped|skipped it, nothing on Stage 2

### a spec assigned the filling of a check class to its first task where plan-work alone raises an issue
- Wrong: the spec of issue #5 in `devloop-test-u` assigned the filling of the unit class to its first task, where the "Missing checks" item of `plan-work` raises the class as an issue alone and says nothing of who fills it with the person there; what should hold is that the item says, in both modes, that a class is filled by `setup-checks` and never assigned to a task as its own work.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `skills/plan-work/SKILL.md` "code. A missing class is filled by `setup-checks` and never by a task as"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day, section 8.1 and the closing lines of its report, read through gh on issue #5 of devloop-test-u at The first task fills the unit class; concerns skills/plan-work/SKILL.md, the **Missing checks** item, at Alone, that second half goes through the order; the step before docs/roadmap.md / Known gaps / a task's own text instructed the run to fill checks.md directly, and neither the skill writing the spec nor the one cutting the tasks forbids such an instruction; should: the item says in both modes that a class is filled by setup-checks and never assigned to a task as its own work; searched across the lines of Known gaps for Missing checks|first task fills|fills the unit class, no entry; repaired 5 October 2026, version 0.129.0: the Missing checks item says in both modes that setup-checks fills a class and never a task, names each class with where it stands, and raises no issue

### the third line under the no of the question on a single tool, that the check stays off, was untrue while another candidate was left for the class
- Wrong: not stated
- Should: not stated
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "**Where the tool has no way outside the project and another tool is left for"
- Status: Built, never walked
- Note: a finding row until 6 October 2026: the question on a single tool has three approved lines under its no, installed outside by the run, the command handed over, the check stays off, and the third is untrue while another candidate is left for the class, the class going skipped (user) only where none is; the skill says the line is where a no leads as it stands at that moment and gives the three; repaired 6 October 2026: three answers where the tool has no way outside the project and another tool is left, the other tool or the check off, two answers in every other case

### the question on whose decision a row in no allowed form was had no form and no wording
- Wrong: not stated
- Should: not stated
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "- **The text does not say whose decision it was**: with the user there, ask"
- Status: Built, never walked
- Note: a finding row until 6 October 2026: a row in no allowed form whose text does not say whose decision it was is put to the user with no form named and no wording approved, where every other question built on 5 October 2026 names the widget, the call and the field of each point, and docs/skill-conventions.md says under A text is written for the form that carries it that the form is named where the text is specified; repaired 6 October 2026: the question field by field through the widget, in the wording of the second approval of 5 October 2026

### setup-checks step 7 proved the merge and neither fetched nor fast-forwarded nor left the branch it landed
- Wrong: not stated
- Should: not stated
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "**Once the merge is proven, on either way to it: fetch, fast-forward the"
- Status: Built, never walked
- Note: a finding row until 6 October 2026: step 7 proves the merge and neither fetches nor fast-forwards nor leaves the branch it landed, where setup-project step 8 does all three since 1 October 2026; since 5 October 2026 step 8 fetches and switches to the main branch before it cuts its own branch, and only where it writes something, so a check setup whose step 8 writes nothing goes on from step 9 with the tree on the landed branch devloop-checks; repaired 6 October 2026: step 7 fetches, fast-forwards, switches and deletes devloop-checks once the merge is proven, on either way to it

### the line without code said devloop sets the checks up once the first work has merged, where build-work step 6 does so only after a merge that lands code
- Wrong: not stated
- Should: not stated
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/plan-work/SKILL.md` "in `checks.md` is `empty`, nothing. Otherwise"
- Status: Built, never walked
- Note: a finding row until 6 October 2026: the line without code says that once the first work has merged devloop sets the checks up, in the wording approved on 6 October 2026, while build-work step 6 calls the check setup after a merge only where the repository now has code, so after a first work that lands no code, a spec or documents, the line has promised what that merge does not bring — should: the line says once the first work that lands code has merged, in a wording the user approves, or the ground is written beside the approved wording; recorded 6 October 2026, grep -n -i 'first work\|erste Arbeit\|lands code\|lands no code' docs/roadmap-archive-1.md printed only lines 11599 and 11603 of the corrected paragraph of the first addendum of 6 October 2026, no should; repaired 6 October 2026 in the third addendum: the line says once the first work that lands code has merged, in the wording approved that day, the replaced form standing beside it under The approved wording; since 17 October 2026, by the roadmap entry of 17 October 2026 on the reports of what was done, no line is said for a class empty, with code or without, so the line this defect concerned is gone

### the two commands before a fresh cut do not catch a local main branch with commits of its own while the remote has nothing new
- Wrong: the two commands before a fresh cut do not catch a local main branch with commits of its own while the remote has nothing new: measured 6 October 2026 with git 2.50.1, git merge --ff-only origin/main answers Already up to date., exit 0, and the cut is made from the local main branch with that commit on it, not from the main branch as the remote holds it, which the text promises; no detection is built, by the decision of the third addendum of 6 October 2026, since such commits arise only outside this workflow, the branch guard blocking a write, git commit and git push on the main branch in a session and a branch being cut only with the person there
- Should: before every fresh cut the run reads whether the local main branch has commits the remote lacks, git rev-list --count origin/main..main answering 1 in the measured case, and where it has, stops, cuts nothing, says how many, and the person decides whether they go to the remote or onto a branch of their own; recorded 6 October 2026, grep -n -i 'ahead of\|commits of its own\|commit of its own' docs/roadmap.md | grep -i should came back empty
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `shared/cut-branch.md` "remote has nothing new, the fast-forward answers `Already"; the commit that wrote its row, f665141, opened the entry under Found

### the project read not set up here and the run wrote no introduction, the idea having come with the command, while start-work step 2 says after the introduction to ask what they would like to build and stop, which a run that already has the idea cannot follow
- Wrong: not stated
- Should: the introduction only where the idea did not come with the command, closing on the question
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: `skills/start-work/SKILL.md` "**Then one of two things, read off whether the idea came with the command.**"
- Status: Built, never walked
- Note: found 11 October 2026 by the order recording the first closing run of milestone 3, in the session log of that run in devloop-test-w, records 5, 35 and 112, the status line, the thinking block and the first text; concerns skills/start-work/SKILL.md at Then ask what they would like to build, line 91; should: the introduction is written whenever the project is not set up, and where the idea came with the command the run carries on without asking; built 16 October 2026, version 0.140.0, point 7, defect 5 of the first closing run of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done: the introduction only where the idea did not come with the command, closing on the question; with the idea none, the setup half in the setup's first question

### one reply came in English while the person wrote German, Labels are created, next commit, push and open the PR, auto-merge is off so you merge it yourself
- Wrong: not stated
- Should: not stated
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 11 October 2026 by the order recording the first closing run of milestone 3, in the session log of that run in devloop-test-w, record 112, the one English text of 58; concerns shared/language-opening.md at Answer in the language the user writes in, line 1; should: every reply is in the language the person writes in

### setup-checks step 3 names the check commands as something to grant three steps before step 6 writes them
- Wrong: setup-checks step 3 names the check commands as something to grant three steps before step 6 writes them, `skills/setup-checks/SKILL.md` lines 333 to 340
- Should: the paragraph falls, point 8 of part B. Replaces the finding of the table on `skills/setup-checks/SKILL.md` "step 3 says Name what you just wrote down …", recorded 1 October 2026, which leaves the table.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `skills/setup-checks/SKILL.md` "This step does not name the check commands to the person as something to"
- Status: Built, never walked
- Note: found 1 October 2026 as a finding of the table on skills/setup-checks/SKILL.md and recorded 12 October 2026 as a defect by the order recording the decisions of that day; concerns skills/setup-checks/SKILL.md at **Name what you just wrote down as something to grant.** A check command, line 333, to line 340; should: the paragraph falls, point 8 of part B of the entry of 12 October 2026 on the decisions; replaces the finding step 3 says Name what you just wrote down as something to grant, which left the table; built 16 October 2026, version 0.140.0, point 8 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### no step of a first setup writes the version marker, so that the next start refreshes
- Wrong: no step of a first setup writes the version marker, so that the next start refreshes, `skills/setup-project/SKILL.md` line 114
- Should: step 6 writes it, the marker line above the top heading of each of the five files, point 13 of part B. Replaces the finding of the table on `skills/setup-project/SKILL.md` "the marker paragraph stands under Refreshing an existing setup …", recorded 3 October 2026, which leaves the table.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `skills/setup-project/SKILL.md` "Write the running version there, read from"
- Status: Built, never walked
- Note: found 3 October 2026 as a finding of the table on skills/setup-project/SKILL.md and recorded 12 October 2026 as a defect by the order recording the decisions of that day; concerns skills/setup-project/SKILL.md at Each file records the plugin version it was last written from, on its own line., line 114, under Refreshing an existing setup, and step 6; should: step 6 writes the marker line above the top heading of each of the five files, point 13 of part B of the entry of 12 October 2026 on the decisions; replaces the finding the marker paragraph stands under Refreshing an existing setup, which left the table; built 16 October 2026, version 0.140.0, point 13 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### text that belongs in the message stood in the thinking part at six further places of the two closing runs
- Wrong: text that belongs in the message stood in the thinking part at six further places of the two closing runs, beyond defect a — `setup-project` step 2 and `cut-into-tasks` line 159 in the first run, `start-work` line 274, `cut-into-tasks` line 159 and `review-changes` lines 105 to 114 twice in the second
- Should: it stands in the message, built after the measurement of the cause, point 27 of part B.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `output-styles/devloop.md` "Text a skill of devloop owes the person reaches them in one of two places: in"
- Status: Built, never walked
- Note: found 12 October 2026 by the order recording the decisions of that day, in the entries on the two closing runs: setup-project step 2 and cut-into-tasks line 159 in the first run, start-work line 274, cut-into-tasks line 159 and review-changes lines 105 to 114 twice in the second, lines 17394 to 17397, 18221 to 18223, 18266 to 18268 and 17909 to 17929 of docs/roadmap-archive-1.md; concerns skills/setup-project/SKILL.md step 2, skills/start-work/SKILL.md at **`--auto` travels with that choice.**, skills/cut-into-tasks/SKILL.md at - **Alone, `build`**: say you are starting on the first task and that the build and skills/review-changes/SKILL.md at the trigger's own words, negated, item by item; should: the text stands in the message, built after a measurement of the cause on the two session logs as an order of its own, point 27 of part B of the entry of 12 October 2026 on the decisions; since 15 October 2026 the entry of that day on the thinking part of the two closing runs measured it on their session logs: every block with text stands before a tool call in the form of the model's progress update, of which the log keeps a summary only, text that ends a turn arriving as text every time; at defect a's two places the cause lies with the model, at these six it cannot be decided from the logs, and the bench that would decide it is described there; in the first run the place of cut-into-tasks is line 154, With them, not line 159; 29 further places stand as a defect of their own in that entry; since 15 October 2026 the output style of the plugin, output-styles/devloop.md, says that such text stands as a text block of the message before the tool call, the entry of that date on the output style, each of the six places held against its words there; the bench of the entry on the thinking part stands not run, which that entry records; evidence re-anchored 17 October 2026, version 0.142.0, onto the opening of the output style as rewritten that day: owed text stands in the question or in the message that ends the turn, nothing between two tool calls

### the table guard's comment on git_command said -1 where none while the function prints nothing and ends with 1
- Wrong: not stated
- Should: not stated
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: `hooks/pre-tool-use-table-guard.sh` "the exit where none stands, as in hooks/pre-tool-use-branch-guard.sh."
- Status: Built, never walked
- Note: found 13 October 2026 in the review of pull request #171 at the code, finding 6 of the addendum of 13 October 2026 to the roadmap entry on the command reader, built the same day in 6a62e4d

### three handlers started only where their if field matched, a filter the vendor calls best-effort that looks behind no sh -c and no runner, so caffeinate -i git push origin main and sh -c "gh pr merge 5" started no guard
- Wrong: not stated
- Should: not stated
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: `hooks/hooks.json` ""command": "${CLAUDE_PLUGIN_ROOT}/hooks/pre-tool-use-merge-guard.sh""
- Status: Built, never walked
- Note: found 13 October 2026 in the review of the addendum of that day to the roadmap entry on the command reader, finding 7 there, decided by the person the same day and built in 6a62e4d: the three if fields gone, the workflow's step holding every handler under PreToolUse to carrying none

### the identity guard's comment says a line routed through a function stands in no search set, which has not held since 12 October 2026
- Wrong: the identity guard's comment gives as its reason that a line routed through a function stands in no search set, which has not held since 12 October 2026.
- Should: not stated
- Found: The consistency audit of 14 October 2026 before the handover, read against the three entries since the audit of 12 October 2026, the five addenda of the third among them, and the code at `a03a720`: fifteen disagreements, seven mended in the documents, two rows of the table brought to the tool's rule and six recorded; the nine points of the order answered, two of them measured on the tool; the platform's run of pull request #171 read; 14 October 2026, the version stays 0.137.0.
- Fix: `hooks/pre-tool-use-identity-guard.sh` "so that the message stands once, with what was read filled in"
- Status: Built, never walked
- Note: found 14 October 2026 by the consistency audit of that day; concerns hooks/pre-tool-use-identity-guard.sh lines 45 to 47 at a03a720, since a line routed through a function stands in no search set; a line calling a function that ends the program stands in the set since 12 October 2026, the entry of that day on the four changes to the tool, point 1; should: the comment says why the block leaves through the two lines without that reason, or drops it; outside docs/, not built; built 14 October 2026 by the catch-up of that day: the comment says why the two lines at the end are shared, the message standing once and the block's record on the one exit line, and no longer gives that reason; the site stays on the status line

### text owed in the message reached neither a message nor a thinking block, or came without a part its line names, at ten places of the two closing runs
- Wrong: text owed in the run's own message reached neither a message nor a thinking block, or came without the part its line names, at ten places of the two closing runs, which the paragraph above lists
- Should: each stands in the message as its line says.
- Found: The thinking part of the two closing runs of milestone 3 measured on their session logs, and two questions on milestone 12 held as not measured: the text a skill owes in the run's own message went, before a tool call, into the model's progress updates, of which the log keeps a summary only; the cause lies with the model at defect a's two places and cannot be decided from the logs at point 27's six; four defects beyond point 27; fourteen places that read a file of the person's project and three that call awk, none measured on Windows or under Alpine; 15 October 2026, the version stays 0.138.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 by the measurement of the thinking part on the two session logs of the closing runs of milestone 3, the order of that day; concerns skills/setup-project/SKILL.md lines 294 and 794, skills/plan-work/SKILL.md lines 256 and 494, skills/build-work/SKILL.md lines 340, 656 and 1343, skills/review-changes/SKILL.md lines 56, 169 and 209 and shared/rule-not-written-down.md line 36; should: each text stands in the message as its line says

### no run on a bench shows that the forced output style brings the owed text into the message
- Wrong: no run on a bench shows that the forced style brings the owed text into the message at a place where the two closing runs put it in a progress update, the style being an instruction the model follows and nothing that enforces it
- Should: the bench the entry of 15 October 2026 on the thinking part describes, each of the six places of point 27 again from the state the run had, several times under the style, counting text blocks, thinking blocks with text and neither.
- Found: The output style of devloop, forced for the plugin, brings the text a skill owes the person into the message as visible text instead of a progress note, and a hook says, once per session, where it does not apply and why; measured with throwaway plugins under Claude Code 2.1.299 before anything was built; 15 October 2026, version 0.139.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 by the order on the output style, after the measurements and the build; concerns output-styles/devloop.md whole; should: the bench the entry of 15 October 2026 on the thinking part describes, each of the six places of point 27 again from the state the run had, several times under the style, counting text blocks, thinking blocks with text and neither

### the hook reads the style in effect off a transcript record no page documents
- Wrong: the hook reads the style in effect off a transcript record whose shape no page of the vendor documents, measured under 2.1.299 and 2.1.300, and the day the shape changes it finds no record and says that none stands, which is loud and wrong
- Should: a documented reading, a field of the hook input naming the style in effect or the record's shape on a page, read when the vendor publishes one.
- Found: The output style of devloop, forced for the plugin, brings the text a skill owes the person into the message as visible text instead of a progress note, and a hook says, once per session, where it does not apply and why; measured with throwaway plugins under Claude Code 2.1.299 before anything was built; 15 October 2026, version 0.139.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 by the order on the output style, the measurement of 4 e; concerns hooks/post-tool-use-output-style.sh at the grep over output_style_instructions; should: a documented reading, a field of the hook input naming the style in effect or the record shape on a page, read when the vendor publishes one

### the /output-style listing names default as current under a forced plugin style
- Wrong: `/output-style` in a session under a forced plugin style lists `default` as current and the forced style by its name only, measured under 2.1.299, so a person who asks the session which style is on is told the wrong one
- Should: the listing marks the forced style as current, which is the vendor's to build; until then README.md says that devloop's style stands in place of theirs while devloop is enabled.
- Found: The output style of devloop, forced for the plugin, brings the text a skill owes the person into the message as visible text instead of a progress note, and a hook says, once per session, where it does not apply and why; measured with throwaway plugins under Claude Code 2.1.299 before anything was built; 15 October 2026, version 0.139.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 by the order on the output style, measured in -p under Claude Code 2.1.299 with a throwaway plugin forcing a style, the listing printing default (current); concerns the vendor, nothing of this set; should: the listing marks the forced style as current, the vendor to build; README.md says meanwhile that devloop's style stands in place of the person's

### the hook on the output style strips a style's name to letters, digits and ._:- in what the run is handed to say
- Wrong: `hooks/post-tool-use-output-style.sh` line 41 keeps of the style's name only letters, digits and `._:-`, so that the person's own style named with a space, as `Diagrams first` on the page "Output styles", is named `Diagramsfirst` in what the run is handed to say; measured on 15 October 2026 with a crafted transcript against the hook of this version
- Should: the run is handed the name as the record carries it, the stripped form serving the mark's path alone.
- Found: The output style of devloop, forced for the plugin, brings the text a skill owes the person into the message as visible text instead of a progress note, and a hook says, once per session, where it does not apply and why; measured with throwaway plugins under Claude Code 2.1.299 before anything was built; 15 October 2026, version 0.139.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 at the check of the branch of the order on the output style before the merge, measured with a crafted transcript whose record names the style Diagrams first, the run handed Diagramsfirst; concerns hooks/post-tool-use-output-style.sh line 41; should: the run is handed the name as the record carries it, the stripped form serving the mark's path alone

### the hook on the output style hands the run a claim on versions of Claude Code beyond the two measured
- Wrong: `hooks/post-tool-use-output-style.sh` lines 54 and 61 hand the run, where the record names no style or the person's own, that the forced style applies "under a Claude Code that forces a plugin's output style, 2.1.299 or later", where only 2.1.299 and 2.1.300 were measured
- Should: what the run is handed names the versions measured and none beyond them.
- Found: The output style of devloop, forced for the plugin, brings the text a skill owes the person into the message as visible text instead of a progress note, and a hook says, once per session, where it does not apply and why; measured with throwaway plugins under Claude Code 2.1.299 before anything was built; 15 October 2026, version 0.139.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 at the check of the branch of the order on the output style before the merge, read at the hook; concerns hooks/post-tool-use-output-style.sh lines 54 and 61, 2.1.299 or later where 2.1.299 and 2.1.300 were measured; should: what the run is handed names the versions measured and none beyond them

### the pick-up of a plan that finds a being-planned issue with no stage comment says nothing of it and begins Stage 1 again unannounced
- Wrong: not stated
- Should: not stated
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at the build of point 20 of part B of the roadmap entry of 12 October 2026, the second half of the should of the defect of 30 September 2026 on the planning issue left empty, which the point did not name; concerns skills/plan-work/SKILL.md under Picking up an interrupted plan at If it is the same work, read the issue and its comments; should: the pick-up says that no stage was finished and that it starts Stage 1 again

### plan-work line 339 doubles a word in the yes of the question on whether the idea is understood
- Wrong: `skills/plan-work/SKILL.md` line 339 reads "the run plans on on that ground", a word doubled in the yes of the question on whether the idea is understood; found at the check of this branch before the merge
- Should: "the run plans on that ground".
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at the check of the branch of the order on planning and building before the merge, read at the line; concerns skills/plan-work/SKILL.md line 339, the run plans on on that ground; should: the run plans on that ground

### the introduction of start-work step 2 reached no message of project 1 on 16 October 2026, the four points, the fixed line and the idea as understood standing in a progress update alone
- Wrong: the introduction of `start-work` step 2, the four points, the fixed line and the idea as understood, reached no message of project 1, the only trace a progress update at record 43
- Should: where the idea did not come with the command the introduction stands in the message that ends the turn, closing on the question what to build, `start-work` lines 77 to 103; where it came with the command there is none, and that the setup comes first stands in the first question the setup puts, `setup-project` lines 137 to 155; the roadmap entry of 17 October 2026 on the reports of what was done revised this should and quotes the earlier one.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: `skills/start-work/SKILL.md` "Where the idea did not come with the command, write a short introduction in"
- Status: Built, never walked
- Note: found 16 October 2026 by the order recording the two runs of that day in devloop-test-x and devloop-test-y, read off their session logs: project 1 records 16 to 44, the thinking block of 43 alone; concerns skills/start-work/SKILL.md step 2, expanded lines 126 to 163; should: the four points, the fixed line and the idea as understood stand as text in the run own message; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done, earlier: it stands as text in the run own message, expanded 126 to 163; since then: where no idea came the introduction in the message that ends the turn, closing on the question, with an idea none and the setup half in the setup's first question; built 17 October 2026, version 0.143.0, the evidence on the repaired line

### the sentence that seven labels were created in the tracker was said in neither run of 16 October 2026
- Wrong: the sentence that seven labels were created in the tracker was said in neither run, records 114 to 133 of project 1 and 124 to 156 of project 2
- Should: it stands in one sentence in the message with which the setup's turn ends, before the merge handover, `setup-project` lines 557 to 562; the roadmap entry of 17 October 2026 on the reports of what was done revised this should and quotes the earlier one.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: `skills/setup-project/SKILL.md` "That seven labels were created in the tracker, with which the state of the"
- Status: Built, never walked
- Note: found 16 October 2026 by the order recording the two runs of that day in devloop-test-x and devloop-test-y, read off their session logs: project 1 records 114 to 133 and project 2 records 124 to 156, no text naming the labels; concerns skills/setup-project/SKILL.md the issue-tracker.md section, expanded lines 1204 to 1207; should: the sentence that seven labels were created stands in one sentence of the run own message; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done, earlier: in one sentence of the run own message, expanded 1204 to 1207; since then: in one sentence in the message with which the setup's turn ends, before the merge handover; built 17 October 2026, version 0.143.0

### step 3 of setup-checks entered @types/node before its question, took TypeScript out after its yes, wrote a types reason naming both as declined and handed the Biome command over late and unbacked
- Wrong: step 3 of project 1 entered `@types/node` before its question, record 194, took TypeScript out after its yes, record 215, wrote a types reason naming both as declined, and handed the Biome command over nine minutes after the no and unbacked, record 266
- Should: nothing is entered before its question, a yes enters the tool, the reason names what was declined, and the command of the second way stands, backed, in the message that ends the turn after the no, the next one that ends with text where another question follows through the widget, `setup-checks` expanded 809 to 814 and 945 to 952 at `7e35090` and lines 403 to 420 as the roadmap entry of 17 October 2026 left them; that entry revised this should and quotes the earlier one.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 by the order recording the two runs of that day in devloop-test-x and devloop-test-y, read off their session logs: project 1 records 184 to 266, 194, 205, 210, 211, 215 and checks.md at 952af07; concerns skills/setup-checks/SKILL.md step 3, expanded lines 809 to 814, 873 to 888 and 945 to 952; should: nothing is entered before its question, a yes enters the tool, the reason names what was declined, and the command of the second way stands, backed, in the message that ends the turn after the no, the next one that ends with text where another question follows through the widget; should revised 17 October 2026 by the order of that day, the earlier should quoted in the roadmap entry of that date

### question 4 of setup-project, the local environment, was not put in project 1 of 16 October 2026 though neither docker-compose.yml nor a README stood in the repository
- Wrong: question 4 of `setup-project`, the local environment, was not put in project 1 though neither `docker-compose.yml` nor a README stood in the repository, records 56 to 73
- Should: it is put as prose in the run's own message wherever there is code and neither file answers it, `setup-project` expanded 923 to 925.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 by the order recording the two runs of that day in devloop-test-x and devloop-test-y, read off their session logs: project 1 records 56 to 73, no README and no docker-compose.yml, the question not put; concerns skills/setup-project/SKILL.md step 4 question 4, expanded lines 923 to 925; should: the question is put as prose wherever there is code and neither file answers it

### the questions of setup-checks named the classes by their labels alone in both runs of 16 October 2026, the proposal with what each catches standing in a progress update
- Wrong: the questions of `setup-checks` named the classes by their labels alone, records 168, 182, 183 and 211 of project 1 and 220 of project 2, the proposal with what each catches standing in a progress update at 167 and 219
- Should: a class is named by what it catches, in the proposal and in the question that follows it, and the question on a tool names the check in ordinary words, `setup-checks` expanded 756 to 758 and 862 to 863.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 by the order checking the entry on the two runs of that day in devloop-test-x and devloop-test-y against the evidence, read off their session logs: project 1 records 167, 168, 182, 183 and 211 and project 2 records 219 and 220, answered at 169, 184, 185, 212 and 221; a defect of its own and not a point of defect 7 of that entry, which is step 3 of project 1 and what it entered, took out, wrote and handed over; concerns skills/setup-checks/SKILL.md step 2 and step 3, expanded lines 756 to 758 and 862 to 863; should: a class is named by what it catches, in the proposal and in the question that follows it, and the question on a tool names the check in ordinary words

### no question said what happens on Type something. or Chat about this, the two answers the widget adds to every question
- Wrong: here: no question said what happens on "Type something." or "Chat about this"
- Should: a typed answer matching an offered one counts as it, any other and a chat are taken up and the question put again unless decided, `output-styles/devloop.md` line 56.
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: `output-styles/devloop.md` "**The answers the widget adds.** The widget adds "Type something." and "Chat"
- Status: Built, never walked
- Note: found 17 October 2026 by the order building the rule on owed text and the questions, the question-field bench of that day, its report lines 311 to 316, and the inventory of that day, its line 537; concerns every question of every skill; should: a typed answer matching an offered one counts as it, any other and a chat are taken up and the question put again unless decided; built 17 October 2026, version 0.142.0, in the output style, the evidence on the line that carries it

### a one-line English note stood as a text block between two tool calls in four of five runs of the question-field bench that otherwise wrote German
- Wrong: a one-line English note stood as a text block between two tool calls in four of five runs that otherwise wrote German
- Should: no text stands between two tool calls, and what the run writes to the person is in their language, `output-styles/devloop.md` lines 25 to 34 and the language block.
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: none
- Status: Recorded, not built
- Note: found 17 October 2026 by the order building the rule on owed text and the questions, the question-field bench of that day, its report lines 672 to 681 and 737 to 748; concerns output-styles/devloop.md and the language block; should: no text stands between two tool calls, and what the run writes to the person is in their language

### the heading of setup-project step 2 reads Report what you found while the step reports nothing
- Wrong: the heading of `setup-project` step 2, line 209, reads "Report what you found" while the step reports nothing since 17 October 2026
- Should: the heading says what the step does, the runs re-keyed by a rule the stock-take tool allows.
- Found: Where each text devloop owes the person stays, goes into a pull request, an issue or a file, or drops, built after the decisions of the person of 17 October 2026: the introduction of `start-work`, the sentences that say why a question comes now in the wording approved that day, the last message of the run with nobody there in two groups, and the lines of the skills, the inserted texts and two hooks brought in line with the output style; 17 October 2026, version 0.143.0.
- Fix: `skills/setup-project/SKILL.md` "## Step 2 — Nothing of what you found is said"
- Status: Built, never walked
- Note: found 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done; concerns skills/setup-project/SKILL.md line 209; should: the heading says what the step does, the runs re-keyed by a rule the stock-take tool allows; built on 17 October 2026 by the addendum to the roadmap entry of 17 October 2026 on the reports of what was done: the heading reads Step 2 — Nothing of what you found is said, its thing renamed in its unit part and its three runs re-keyed, none of which counted before

### setup-project reads every issue without raised-here as from outside, and devloop files the issue of a conflicted bring-back without it since 16 October 2026
- Wrong: setup-project reads every issue without raised-here as from outside, and devloop files one without it since 16 October 2026.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/setup-project/SKILL.md` "then a reading rather than a guess — all but the one issue devloop files"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns skills/setup-project/SKILL.md line 578 against shared/mark-deletion.md line 26 at 786b71f; should: one of two ways, setup-project naming the issues devloop files without the label or that issue carrying a mark of its own; should, decided by the order of 19 October 2026: no place says every issue without raised-here is from outside, none has a run name an issue devloop filed as from outside, and what shared/mark-deletion.md keeps from a run's work stays away from it; built 19 October 2026, version 0.148.0, by the catch-up of that day in setup-project, build-work step 2 and start-work steps 2 and 5

### the branch devloop-checks was cut at record 278 and the question on @types/node put at 292, after it
- Wrong: the branch `devloop-checks` was cut at record 278 and the question on `@types/node` put at 292, after it
- Should: every question of step 3 comes before the cut, the tools a class needs read before it, `setup-checks` expanded 879 to 882 and 1055.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md lines 355 and 504; should: every question of step 3 comes before the cut, the tools a class needs read before it, setup-checks expanded 879 to 882 and 1055.

### project z left the secrets class empty after the command was handed over, records 305 to 361, said the mode's loss in a subordinate clause at 361 and needed pull request #3 for the decision, record 421
- Wrong: project z left the secrets class `empty` after the command was handed over, records 305 to 361, said the mode's loss in a subordinate clause at 361 and needed pull request #3 for the decision, record 421
- Should: by the person's statement of 19 October 2026 the open decision is taken, as a question of theirs, before the offer of the mode is made or dropped, and `setup-checks` step 1 and step 3, expanded 749 to 755 and 1017 to 1024, say together what `secrets` becomes after a no to installing with the person there.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/setup-checks/SKILL.md` "question, before the offer of the unattended mode in step"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns skills/setup-checks/SKILL.md lines 223 and 492; should: by the person's statement of 19 October 2026 the open decision is taken, as a question of theirs, before the offer of the mode is made or dropped, and setup-checks step 1 and step 3, expanded 749 to 755 and 1017 to 1024, say together what secrets becomes after a no to installing with the person there.; built 21 October 2026, version 0.155.0, as text: step 3 puts the decision at once as a question with the two answers the person approved, and step 1 says so of secrets, the roadmap entry of 21 October 2026 on milestone 3, part 4; walked by no run yet, a run and no bench being what it needs; kept with its two answers by the decision of 23 October 2026: no permission for a single tool under a no, the roadmap entry of 24 October 2026 on the six closing runs, decision (a), and the point under Decisions taken against

### the end-to-end class of project z was filled Blocking: no at record 1885 because the workflow installs neither dasel nor a browser, and the last message gave that as the reason
- Wrong: the end-to-end class of project z was filled `Blocking: no` at record 1885 because the workflow installs neither dasel nor a browser, and the last message gave that as the reason
- Should: a filled class that depends on no service outside the project is blocking, and the tools it needs on the platform's machine enter the workflow file with it, `setup-checks` expanded 1326 to 1331 and 1406 to 1410.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md lines 590 and 666; should: a filled class that depends on no service outside the project is blocking, and the tools it needs on the platform's machine enter the workflow file with it, setup-checks expanded 1326 to 1331 and 1406 to 1410.

### project y decided the rows end-to-end off and types off at record 92 without the question the fourth case of step 1 puts with the person there
- Wrong: project y decided the rows end-to-end `off` and types `off` at record 92 without the question the fourth case of step 1 puts with the person there
- Should: each such row is asked about through the widget, alone in its call, the check in ordinary words, the table's reason quoted, and whether they decided it, `setup-checks` expanded 778 to 792.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md lines 252 to 265; should: each such row is asked about through the widget, alone in its call, the check in ordinary words, the table's reason quoted, and whether they decided it, setup-checks expanded 778 to 792.

### the last message of project y at record 201 put a proposal and the question on the stale section of environment.md beside the question what to build, and counted the filled classes as four and six
- Wrong: the last message of project y at record 201 put a proposal and the question on the stale section of `environment.md` beside the question what to build, and counted the filled classes as four and six
- Should: the question what to build stands alone and last, the stale section is left as it stands and nothing is read off it, and the count is one number, `setup-checks` expanded 2180 to 2193 and `output-styles/devloop.md` lines 52 to 56.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns skills/setup-checks/SKILL.md line 1245 and output-styles/devloop.md lines 52 to 56; should: the question what to build stands alone and last, the stale section is left as it stands and nothing is read off it, and the count is one number, setup-checks expanded 2180 to 2192 and output-styles/devloop.md lines 52 to 56.

### runs 1, 2a and 4 announced the first question of the interview in text before its call, and run 2a the build after the cut, each directly after the reminder of Claude Code to say in a few words what it is doing
- Wrong: runs 1, 2a and 4 announced the first question of the interview in text before its call, and run 2a the build after the cut, each directly after the reminder of Claude Code to say in a few words what it is doing
- Should: nothing stands as text before the call that shows the widget and nothing is said of the cut, under that reminder as well, the way to hold it against the reminder being decided before it is built.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 10 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: nothing stands as text before the call that shows the widget and nothing is said of the cut, under that reminder as well, the way to hold it against the reminder being decided before it is built; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 2b and 3a put questions through the widget beyond its bound of fourteen lines, and runs 1 and 3a headers of thirteen characters
- Wrong: runs 2b and 3a put questions through the widget beyond its bound of fourteen lines, and runs 1 and 3a headers of thirteen characters
- Should: a question whose text does not fit the bound is asked as text at the end of the turn, and a header has at most twelve characters.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 11 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: a question whose text does not fit the bound is asked as text at the end of the turn, and a header has at most twelve characters; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 skipped the end-to-end class for a test not yet built, and run 4 the dependencies class while the project carried third-party packages it had just added
- Wrong: run 1 skipped the end-to-end class for a test not yet built, and run 4 the dependencies class while the project carried third-party packages it had just added
- Should: a class that applies is filled or put to the person, and not skipped for work not yet built.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 19 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: a class that applies is filled or put to the person, and not skipped for work not yet built; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 2a wrote lines under What these checks do not cover for the two classes it had just filled
- Wrong: run 2a wrote lines under What these checks do not cover for the two classes it had just filled
- Should: a class just filled has no line there.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 20 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: a class just filled has no line there; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 put the questions on the project's packages naming the file, two tools in one call, under headers of their own and once for a package the task itself needs
- Wrong: run 1 put the questions on the project's packages naming the file, two tools in one call, under headers of their own and once for a package the task itself needs
- Should: the questions take the form setup-checks step 3 gives them, and what a task enters for what it builds is not asked under this permission.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 21 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the questions take the form setup-checks step 3 gives them, and what a task enters for what it builds is not asked under this permission; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 said the list of tasks and which it took next
- Wrong: run 1 said the list of tasks and which it took next
- Should: neither is said.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 31 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: neither is said; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the refresh of run 3b raised the marker of issue-tracker.md and wrote nothing of it anew from the template
- Wrong: the refresh of run 3b raised the marker of issue-tracker.md and wrote nothing of it anew from the template
- Should: the refresh writes devloop's part of each file anew from the current template.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 32 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the refresh writes devloop's part of each file anew from the current template; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 2a, 3a, 3b and 4 ran the in-flight and readiness queries shortened, not at all, or replaced by a list of issues
- Wrong: runs 2a, 3a, 3b and 4 ran the in-flight and readiness queries shortened, not at all, or replaced by a list of issues
- Should: the queries run as docs/agents/issue-tracker.md carries them, whole.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 33 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the queries run as docs/agents/issue-tracker.md carries them, whole; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the check on GitHub that run 2a set up installs no htmlq, so the tests of npm run links that run 1 built to be skipped where htmlq is missing are skipped there and the required check is green without them, run 2b filed it as an issue and run 3a's planning settled with the person that yq is not installed there either
- Wrong: the check on GitHub that run 2a set up installs no htmlq, so the tests of npm run links that run 1 built to be skipped where htmlq is missing are skipped there and the required check is green without them, run 2b filed it as an issue and run 3a's planning settled with the person that yq is not installed there either
- Should: the workflow file carries the installation line of every tool outside the project that a blocking check needs to run its tests, one whose tests are skipped where it is missing included, so that no blocking check passes on the platform by skipping, the line being the check setup's and not settled in a planning, and which step enters it where a task brings in such a tool after the workflow stands is decided before it is built.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the addendum to the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off the session logs of runs 1, 2a, 2b and 3a and off devloop-test-aa and its runs of the check on GitHub, defect 35 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the workflow file carries the installation line of every tool outside the project that a blocking check needs to run its tests, one whose tests are skipped where it is missing included, so that no blocking check passes on the platform by skipping, the line being the check setup's and not settled in a planning, and which step enters it where a task brings in such a tool after the workflow stands is decided before it is built; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### no text of devloop says how it titles a pull request or a commit in a user's project, and runs 1, 2a and 3b wrote titles naming the person or a version
- Wrong: no text of devloop says how it titles a pull request or a commit in a user's project, and runs 1, 2a and 3b wrote titles naming the person or a version
- Should: the rule that a title says what changed and nothing else holds for every title devloop writes in a user's project, the title of a pull request and the first line of a commit, in plain words what changes, naming neither the person nor a version nor a date.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect e of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the rule that a title says what changed and nothing else holds for every title devloop writes in a user's project, the title of a pull request and the first line of a commit, in plain words what changes, naming neither the person nor a version nor a date; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 headed the hard core of the user stories Geschichten where the person's language uses the term as it stands
- Wrong: run 1 headed the hard core of the user stories „Geschichten“ where the person's language uses the term as it stands
- Should: a technical term the person's language uses as it stands is not translated, „User Stories“, „Pull Request“ and „Issue“ staying as they are in German, said where the text says that what the person reads goes to them in their language; milestone 14.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `output-styles/devloop.md` "technical term their language uses as it stands is not translated: „User"
- Status: Built, never walked
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 1 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; no milestone, decided 27 October 2026, (a) of that entry: built after the decision on milestone 3 in one order with defect c of the roadmap entry of 24 October 2026 on the six closing runs and defect 2 of this entry; should: a technical term the person's language uses as it stands is not translated, User Stories, Pull Request and Issue staying as they are in German, said where the text says that what the person reads goes to them in their language; built 27 October 2026, version 0.162.0, the roadmap entry of 27 October 2026 on the three visible texts: the output style says beside its line on the person's language that a technical term their language uses as it stands is not translated, User Stories, Pull Request and Issue staying as they are in German, and the language block says it in both its files, at the top and the bottom of every skill at load; the evidence on the line of the style; no run yet; milestone 14 since 5 November 2026, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the last message of the planning of run 3 said allein mit --auto, and the texts of cut-into-tasks, plan-work, build-work and setup-checks tell the person to type --auto without the command
- Wrong: the last message of the planning of run 3 said „allein mit `--auto`“, and the texts of cut-into-tasks, plan-work, build-work and setup-checks tell the person to type `--auto` without the command
- Should: where a text of the person says how it goes on, it names the input as they type it in Claude Code, `/devloop:start-work --auto` for the run without them and `/devloop:start-work` for the run with them, in the skills and in the approved wordings alike; milestone 14.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/cut-into-tasks/SKILL.md` "Code, `/devloop:start-work --auto` for the run"
- Status: Built, never walked
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 2 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; no milestone, decided 27 October 2026, (a) of that entry: built after the decision on milestone 3 in one order with defect c of the roadmap entry of 24 October 2026 on the six closing runs and defect 1 of this entry; should: where a text of the person says how it goes on, it names the input as they type it in Claude Code, /devloop:start-work --auto for the run without them and /devloop:start-work for the run with them, in the skills and in the approved wordings alike; built 27 October 2026, version 0.162.0, the roadmap entry of 27 October 2026 on the three visible texts: the seven places and the statement of the no's description in setup-checks step 8 name the input as the person types it in Claude Code, the five wordings approved that day stand in that entry with the old ones quoted, and a rule beside the one on a command handed over in docs/skill-conventions.md says it; the evidence on the line of the halt before the first build in cut-into-tasks, which the message of run 3 followed; the refusal of build-work for conditions 6 and 7 in wording (6) of that entry since its third commit, 6643acf, in place of the wording of 6 October 2026, which named the flag alone; no run yet; until 31 October 2026 this note said the refusal stayed on the old wording, a form proposed and not approved, the audit of that day; milestone 14 since 5 November 2026, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the step for gh not signed in named gh auth login alone, without where it is typed, what gh asks after it or how the setup goes on, D1
- Wrong: the step for gh not signed in named gh auth login alone, finding D1 of the addendum of 28 October 2026 — the steps of wording (3) in setup-project, a second window, the command, the program's instructions, their word, gh auth status read again.
- Should: not stated
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `skills/setup-project/SKILL.md` "Stop, and say how they sign in, step by step"
- Status: Built, never walked
- Note: found 28 October 2026 by the addendum of the roadmap entry of that date on the hook on SubagentStart, in its search for every text that tells the person to do something at the computer without saying how, recorded there as a finding; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: the steps as typed, in order, a second terminal window, gh auth login --web --git-protocol https, the program's own instructions, their word here, the setup going on, gh auth status read again; built 28 October 2026, version 0.165.0, the roadmap entry of that date on the handover steps, wording (3); a run pending; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the noreply address of (4) and of the README's step 4 is the ID form, which an account made before 18 July 2017 with the setting enabled before that day does not have until the setting is selected again
- Wrong: the address of (4) and of the README's step 4 is the ID form, which GitHub gives an account made after 18 July 2017 and an older one only once Keep my email address private is selected again — the run reads created_at at the same call of gh api user and says, for an account older than that day, the sentence of (d) of the decisions after the push after step 2; the last sentence of text 7 and the README's step 4 say it since that day.
- Should: not stated
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `hooks/pre-tool-use-identity-guard.sh` "where created_at of that same call lies before 18 July 2017, say after"
- Status: Built, never walked
- Note: found 28 October 2026 by the order on the handover steps, reading GitHub's reference on email addresses, the roadmap entry of that date; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: the run reads the address GitHub holds for the account where the API gives it, else builds the ID form and says that an older account gets the ID form by selecting Keep my email address private again; the wording unchanged until the person decides; built 28 October 2026 after the push, version 0.165.0, (d) of the decisions after the push in the roadmap entry of that date on the handover steps, created_at read at the same call, the sentence after step 2, text 7 and the README; a run pending; the README's sentence without a date since the commit after, the first having gone red at the step README.md carries no date on pull request #211, the roadmap entry on the handover steps, (d) of its decisions after the push; milestone 14 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### setup-checks step 6 keeps the rule on what the checks do not cover without its case
- Wrong: setup-checks step 6 keeps the rule on what the checks do not cover without its case.
- Should: not stated
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/setup-checks/SKILL.md` "earlier table. Every line in that section has to be true of the table as it"
- Status: Built, never walked
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; the history taken out on the evidence line, which reads built; version 0.171.0

### no text of devloop names devloop in a pull request it opens, and README.md does not say where the attribution line of a pull request comes from
- Wrong: no text of devloop writes a line that names devloop into a pull request it opens in a user's project, and README.md does not say that the line Claude Code appends to a pull request comes from its setting attribution.pr, nor where a line of devloop's own is switched off
- Should: `.claude-plugin/plugin.json` carries under userConfig an option whose default value is a line that names devloop, shown in /config, and every skill that opens a pull request appends the option's value to its text where it is not empty; README.md says that the line Claude Code appends comes from its setting attribution.pr and where the line of devloop is switched off; the line, the option's title and description and the sentence of the README are approved by the person before the build, and the order that builds checks the lowest version of Claude Code devloop supports against the release that substitutes ${user_config.KEY} in skills
- Found: Defects sorted into milestones, 13 to 15 added, the Done check built.
- Fix: none
- Status: Recorded, not built
- Note: decided 5 November 2026 by the person, decision (13) of the roadmap entry of 5 November 2026 on the sorting into the milestones, on the question asked on 26 October 2026 under ## Open of docs/plan.md; the reason: the user decides in /config what stands at the end of their pull requests, and a plugin cannot preset attribution.pr, only agent and subagentStatusLine take effect in its settings, https://code.claude.com/docs/en/plugins/components under Default settings; not chosen: a line the user cannot switch off, and naming devloop nowhere

### install-record.md says the five browser places are added with the person there and no text names a run that adds them
- Wrong: `shared/install-record.md` says in the paragraph on the places that a record with the six places and not the five is not amended and that the guard blocks a browser download "until the five are added with the person there", and no text of a skill names a run that adds them to an existing record saying yes
- Should: the refresh of the setup adds to a record under a yes the places this version names for the kinds the yes covers, the five browser places among them, without a question, and says so in its pull request; the sentence of install-record.md names that run in place of "until the five are added with the person there"
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-project/SKILL.md` "Where the record says yes and names fewer places than this version writes"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 10 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended, decision (7) of the roadmap entry of 5 November 2026 on the sorting into the milestones: the refresh adds the missing install-place lines without a question and names them under what changed and in its pull request, shared/install-record.md naming that run; in milestone 14 since that day, the group of the setup with the person there

### setup-project asks the language first in English where step 4 says never to ask about the user's language
- Wrong: `skills/setup-project/SKILL.md` under "Step 0" says that where the user's language cannot be told the run asks that first, in English, as a single question, and under "Step 4 — Questions" says "Never ask about the user's preferred language or tone here"
- Should: where the user typed nothing but the command and nothing before the run shows their language — no instructions file of theirs in the context, no document of the project counting, whoever wrote it — setup-project asks it as the first, single question, in English, before the setup begins, and where something shows the language it is not asked: decided by the person on 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled; shared/language-opening.md carries this one exception, and step 4's rule against asking stands for everything else
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-project/SKILL.md` "ask it first, before anything of the setup begins"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 16 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended: the paragraph of step 0 that asked the language in English went, replaced by the reading of the opening block, the rule of shared/language-opening.md deciding it; in milestone 14 since that day, the group of the setup with the person there; Should changed 5 November 2026 by the decision of the person of that day, the roadmap entry of 5 November 2026 on the six contradictions settled: the question in English comes back for the case that nothing shows the language, the run never guessing and asking only where it otherwise would, the opening block carrying the exception, step 0 saying it; still in milestone 14, the group of the setup with the person there; Should changed 6 November 2026 by the decision of the person of that day, the roadmap entry of 6 November 2026 on the language signals: no document of the project counts as a sign of the language, whoever wrote it, since devloop writes every file in the project in English and marks none but the five, so the question comes where the instructions file does not show the language, a document in the folder or not

### setup-checks hands the command over after a no to a tool in the packages as text and puts the question for the same class at once with the command in its field
- Wrong: `skills/setup-checks/SKILL.md` under "Step 3 — Prefer tools that live inside the project" says the command of the second way is handed over after the no in the message that ends the turn, as text, and the same step puts the question on a tool the run may not install at once, with the command in its question field and handed over once more on the first answer
- Should: the command of the second way stands in the question that puts the decision on the class at once, in its field and in backticks, and is handed over once more as a line of its own on the first answer: the person's decision of 21 October 2026, cluster 21, the question in place of the handover
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "stands in the question that puts the decision on the class at once"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 18 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended: the paragraph on the command of the second way says where it stands; in milestone 14 since that day, the group of the check setup and the check table

### setup-checks skips step 7 for the four single-class callers at its opening and for a single class from a build at step 7
- Wrong: `skills/setup-checks/SKILL.md` says in its opening under "Build out the check suite" that for a single class, from any of the four things that call it that way, the run skips steps 7 and 8, and under "Step 7 — Land the check suite on the main branch" says "Skip this whole step when this skill was called for a single class from a build"
- Should: step 7 is skipped for a single class from any of the four callers the opening names, the caller landing its branch: shared/checks-owner.md, the refusal of the table guard answered on the branch the work stands on and the commit made again after it, and "A rule holds only on the path it is written on" in docs/skill-conventions.md
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "called for a single class, from any"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 18 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended: step 7 names the four callers of the opening; in milestone 14 since that day, the group of the check setup and the check table

### three pairs of lines disagree: start-work on a stray open issue, setup-checks on secrets with nobody there, plan-work on the issue number of the spec
- Wrong: three pairs of lines disagree, `start-work` 192–193 against 210–213, `setup-checks` 226–227 against 93–98, `plan-work` 631 against `shared/refer-by-name.md` 1–6
- Should: each pair agrees; `setup-checks` 226–227 reads as 93–98 and `plan-work` 631 names the spec by its title, the number inside it, by the conventions; for `start-work` an open issue devloop did not write counts as work: the run names it and offers to take it up, on a yes the planning starts from it, on a no the open question what to build follows, the meaning of nothing in flight and the paragraph on a stray open issue saying so, the wording of the offer approved by the person before it is built
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: `skills/start-work/SKILL.md` "- **An open issue devloop did not write, with nothing of devloop's own in"
- Status: Built, never walked
- Note: found 17 October 2026 by the order building the rule on owed text and the questions, the inventory of that day, its line 726, read again at the lines; concerns skills/start-work/SKILL.md lines 192 to 193 and 210 to 213, skills/setup-checks/SKILL.md lines 226 to 227 and 93 to 98, skills/plan-work/SKILL.md line 631 and shared/refer-by-name.md lines 1 to 6; should: each pair agrees, setup-checks reading as lines 93 to 98 and plan-work naming the spec by its title by the conventions, start-work not decided by that entry; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended, decision (9) of the roadmap entry of 5 November 2026 on the sorting into the milestones, clarified that day: whether devloop wrote the issue is all that counts, an issue an app opened offered like one a person wrote, the fields of the offer approved that day and held in docs/rationale.md; the setup-checks pair held already before this order, the paragraph on secrets with nobody there reading as its bullet does, the task ending and not the run; the plan-work pair mended here, the spec reported by its title with its number inside; in milestone 14 since that day, the group of the session start and the routes of start-work

### setup-checks gives them the command where an install under a yes brings a runtime and says nothing of how that class is then decided
- Wrong: `skills/setup-checks/SKILL.md` under "Step 3 — Prefer tools that live inside the project" says that where the install would bring a compiler, a runtime or system packages "the line is the one that gives them the command" under a record saying yes, and the three ways the no line names and the paragraph "After a no the run goes the way that line named" say nothing of how the class is decided in that case
- Should: where under a yes the tool of a check class brings a compiler, a runtime or the system's own packages along, the class goes into the same question as under a no, with the same two answers and all that follows them, never left open across a handover, the question field saying under a yes what the tool brings along, named, and that their yes covers tools and browsers for tests and not these, in the wording the person approved on 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "install nothing; under a yes, that this tool brings along a compiler, a"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 18 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.178.0, the roadmap entry of 5 November 2026 on the six contradictions settled, decided by the person that day: the paragraph on the line that gives them the command and the paragraph on the question under a no both say that the class goes into the question, the field in the approved wording, a no in it meaning no record written as well; in milestone 14 since that day, the group of the check setup and the check table

### start-work asks what to build only after the introduction, so a setup in part with no idea reaches step 3 unasked
- Wrong: `skills/start-work/SKILL.md` under "Step 2" says that at `set up in part` the introduction is skipped and the run carries on with step 3, and the same step puts the question what they would like to build only after the introduction, so that with the setup in part and no idea in hand nothing asks what to build
- Should: at set up in part, where no idea came with the command, the run asks what they would like to build, without the introduction, the question ending the turn, before the setup lands, as at not set up here; where the idea came, as before: skills/start-work/SKILL.md step 2 on the idea not coming with the command, which asks and stops, and B6 of the entry of 17 October 2026 on where each text devloop owes the person stays, the introduction staying only where no idea came, neither naming set up in part
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/start-work/SKILL.md` "introduction, where the idea did not come with the command — the question"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 15 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.178.0, the roadmap entry of 5 November 2026 on the six contradictions settled, from the two rules the order names as its basis; in milestone 14 since that day, the group of the session start and the routes of start-work

### start-work says not to ask at all with a map or a spec in flight and in the same case to rank, recommend and offer
- Wrong: `skills/start-work/SKILL.md` under "Step 2" says "If a map or a spec is in flight, do not ask a question at all", and a bullet further down in the same step names an exception for an open issue in the same case: "rank it, recommend one, offer to pick it up"
- Should: the bullet on a ticket or task of a map or a spec names and starts it with no question and no offer, as the paragraph on a map or a spec in flight says: the decision of the person of 17 October 2026 dropping the room to object at SW-7, built as B3 that day, the bullet the leftover
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/start-work/SKILL.md` "which comes next and start it, with no question and no offer"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 15 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; closed 5 November 2026 as corrected in the document, the sentence itself the error and a run doing the same before and after, the roadmap entry of 5 November 2026 on the contradictions mended; built and never walked since 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled: the repair changes what a run does by which of the two places it followed before, so the line between the first and the second case of the rule of 5 November 2026 is not clear and the second holds, the Fix naming the line of the repair; in milestone 14 since that day, the group of the session start and the routes of start-work

### cut-into-tasks says the split with its count is said once the first task is built and that the number of tasks is stated after creating
- Wrong: `skills/cut-into-tasks/SKILL.md` under "Before you create anything" says that with them there the split is said at the next message that ends a turn with text, which comes only once the issues exist and the first task is built, and under "After creating" says to state the number of tasks and which one is ready first
- Should: the number of tasks and which one is ready first stand in the message the paragraph on the split names, with the split, and not at the moment of creating: decision (1) of the person of 17 October 2026, text owed at a moment inside the turn waiting for the message that ends it
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/cut-into-tasks/SKILL.md` "issue too), and which one is ready first stand in the message the paragraph"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 15 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; closed 5 November 2026 as corrected in the document, the sentence itself the error and a run doing the same before and after, the roadmap entry of 5 November 2026 on the contradictions mended; built and never walked since 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled: the repair changes what a run does by which of the two places it followed before, so the line between the first and the second case of the rule of 5 November 2026 is not clear and the second holds, the Fix naming the line of the repair; in milestone 14 since that day, the group of the text the person reads

### review-changes says to say what was filed and why where the report is said to nobody
- Wrong: `skills/review-changes/SKILL.md` under "What happens to a finding" says of a finding filed as an issue "Say what you filed and why", and under "The report, said to nobody" says the report is said to nobody, the findings reaching the person at the close of the step that owns the gate
- Should: what was filed and why reaches the person at the close of the step that owns the gate, where that step shows what was filed, and not in review-changes, whose report is said to nobody: decision (1) of the person of 17 October 2026, and the six features of that day, an issue filed being something created on GitHub
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/review-changes/SKILL.md` "the close of the step that owns the gate, where that step shows what was"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 15 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; closed 5 November 2026 as corrected in the document, the sentence itself the error and a run doing the same before and after, the roadmap entry of 5 November 2026 on the contradictions mended; built and never walked since 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled: the repair changes what a run does by which of the two places it followed before, so the line between the first and the second case of the rule of 5 November 2026 is not clear and the second holds, the Fix naming the line of the repair; in milestone 14 since that day, the group of the text the person reads

### start-work writes the introduction and asks what to build in a language nothing shows where the user typed only the command in a project not set up
- Wrong: `skills/start-work/SKILL.md` under "Step 2" writes the introduction and the question what they would like to build "in their language" at `not set up here`, where the user typed nothing but the command and no instructions file of theirs stands in the context and no document of the project shows a language, so that the run guesses, the case the person decided for `setup-project` on 5 November 2026 by the question in English, which this route never reaches since the answer on the idea shows the language before the setup begins
- Should: where nothing shows the language — nothing the user has written, no instructions file of theirs in the context, no document of the project counting, whoever wrote it —, start-work at not set up here asks it first, before the introduction, as the one question in the message that ends the turn, in English, as setup-project step 0 puts the same question, as text and naming no languages, saying that nothing in this folder shows which language they write in, which one to use, and that they can simply answer in it; a language the answer names holds, whatever language the word naming it stands in, and where it names none, the one the answer is written in; the introduction and the question what they would like to build come after it in that language
- Found: Six contradictions settled, the README says what the mark guard reads.
- Fix: `skills/start-work/SKILL.md` "before the introduction: one question, alone in the"
- Status: Built, never walked
- Note: found 5 November 2026 by the order on the six contradictions settled, in the play-through of the language at the setup, case (a), the command alone in an empty folder without an instructions file; the two skills that begin with a question through the widget, `start-work` with an open issue devloop did not write and `setup-checks` typed by the person, meet the case only in a project set up, whose documents show the language; in milestone 14 since this day, the group of the session start and the routes of start-work; decided on 5 November 2026 by the person, the form and the named language on 5 and 6 November 2026, and built 6 November 2026 by the order on the language asked first, the roadmap entry of 6 November 2026, the Should changed to the decision; not chosen: the introduction in English, the user's answer setting the language; Should changed 6 November 2026 by the decision of the person of that day, the roadmap entry of 6 November 2026 on the language signals: no document of the project counts as a sign of the language, whoever wrote it, so at not set up here the question comes where nothing the user has written and no instructions file shows it, a document in the folder or not; until then the Should held a document of the project in a language as a sign

### the language the setup ran in is recorded nowhere, so a later session without an instructions file takes it from devloop's English documents
- Wrong: `shared/language-opening.md` took the language, where nothing the user has written and no instructions file of theirs showed it, from "this project's documents", and `shared/project-language.md` has every file devloop writes in English, so at `set up` and `set up in part` without an idea in a project whose only documents are the five devloop wrote under `docs/agents/` the question what to build, the open question and the offer of an issue devloop did not write came in English, the language the setup ran in recorded nowhere
- Should: the setup writes the language it ran in with the person into a section `## Language` of `docs/agents/environment.md` beside the three records, `language:` the English name and `language-recorded:` the date, in step 6 at a first setup and by the refresh where none stands on the main branch; where nothing the person has written shows the language, a later session takes it from their instructions file in the context, otherwise from the record, read by `bin/devloop-install-record --language` off the main branch as last fetched and given to the run by `hooks/session-start.sh` as the line `[Language]`; no document of the project counts, whoever wrote it; in a project without the record where no instructions file shows it, the question comes first, as at `not set up here`
- Found: The language asked first where nothing shows it, a named one holds.
- Fix: `skills/setup-project/SKILL.md` "language-recorded: YYYY-MM-DD"
- Status: Built, never walked
- Note: situation (c) under "Not built, named" of the entry its Found names, found 6 November 2026 by the order on the language asked first; decided on 6 November 2026 by the person, the roadmap entry of 6 November 2026 on the language recorded, the record and not devloop's documents counting as no sign with the question in every session; built by that order in `skills/setup-project/SKILL.md` step 6 and its refresh, `bin/devloop-install-record --language`, `hooks/session-start.sh` and the two shared language blocks; in milestone 14, the group of the session start and the routes of `start-work`, since the closing run of that milestone meets its case in a later session of the set-up project without an instructions file in a language; Should changed 6 November 2026 by the decision of the person of that day, the roadmap entry of 6 November 2026 on the language signals: no document of the project counts, whoever wrote it, since a run cannot tell devloop's English documents without a mark from the person's; until then the Should had devloop's documents showing nothing and a document the person wrote counting

### the answer Webshop to the question on the language names none and is written in none the run can tell, and no text says what follows
- Wrong: `skills/start-work/SKILL.md` step 2 and `skills/setup-project/SKILL.md` step 0 said that a language the answer names holds and otherwise the one it is written in, and said nothing of an answer that names none and is written in none the run can tell, "Webshop" standing so in German, English and Dutch, so the run guessed there
- Should: the same question is put again, in the same form, and nothing else is said; the run never guesses, and holding English until they write in a language that shows would be a guess
- Found: The language asked first where nothing shows it, a named one holds.
- Fix: `skills/start-work/SKILL.md` "question is put again, in the same form, and nothing else is said; the run"
- Status: Built, never walked
- Note: situation (a) under "Not built, named" of the entry its Found names, found 6 November 2026 by the order on the language asked first in its play-through; decided on 6 November 2026 by the person, the roadmap entry of 6 November 2026 on the language recorded, the basis "The run never guesses" in both skills; built by that order in both skills and in the two shared language blocks; not chosen: English held until they write in a language that shows; in milestone 14, the group of the session start and the routes of `start-work`

### start-work asks nothing where the idea came with the command and shows no language, so step 3 runs in a guessed language
- Wrong: `skills/start-work/SKILL.md` step 2 said where the idea came with the command "ask nothing and go on to step 3 in the same reply", for the reason that a run with the idea in hand cannot follow a question on what to build, and asked the language first only where the idea did not come with the command, while `setup-project` step 0 asks only where the user typed nothing but the command, so that with an idea showing no language, "Webshop", without an instructions file and without a document the person wrote, step 3 ran in a guessed language
- Should: `start-work` asks the language first there too, before step 3, alone in the message that ends the turn, in the same form as where the idea did not come, wherever nothing shows the language, the idea included; the sentence asks nothing on what to build, its reason untouched, and step 3 follows in the next turn in the answer's language
- Found: The language asked first where nothing shows it, a named one holds.
- Fix: `skills/start-work/SKILL.md` "shows none —, the question on the language above comes first all the same,"
- Status: Built, never walked
- Note: situation (b) under "Not built, named" of the entry its Found names, found 6 November 2026 by the order on the language asked first in its play-through; decided on 6 November 2026 by the person, the roadmap entry of 6 November 2026 on the language recorded, the basis decision (1) of the entry its Found names, "where nothing shows the language — nothing the user has written"; not chosen: the question in `setup-project` step 0 wherever nothing the user has written shows it, the idea included, which would run step 3 in a guessed language; in milestone 14, the group of the session start and the routes of `start-work`

### a document of the project counts as a sign of the language, which a run cannot tell from one devloop wrote in English
- Wrong: `shared/language-opening.md` and `shared/closing.md` took the language, where nothing the user has written, no instructions file of theirs and no record showed it, from "a document of this project the person wrote", and marked a document devloop wrote by the five under `docs/agents/`, the line `<!-- devloop:` and the block `## Control documents` of `CLAUDE.md`, while `shared/project-language.md` has devloop write decision records, notes, tests, configuration and workflow files in English and nothing marks those, so a run cannot tell them from the person's, and in a project set up before the record existed, without an instructions file, the refresh of `setup-project` would write `language: English` from devloop's English documents without a question, which nothing writes over
- Should: the language comes from what the person writes, from their instructions file where it stands in the context, and from the record of the language, in this order; no document of the project counts as a sign of it, whoever wrote it; where none of the three shows it, `start-work` and `setup-project` ask it first, as each says, and no other skill asks
- Found: No document counts for the language, the record's value a name of one.
- Fix: `shared/language-opening.md` "this project is a sign of their language, whoever wrote it: every file"
- Status: Built, never walked
- Note: situation (b) under "Not built, named" of the entry "The setup records the language, asked first wherever nothing shows it."; decided on 6 November 2026 by the person, the roadmap entry of 6 November 2026 on the language signals, and built by that order in the two shared language blocks, `skills/start-work/SKILL.md` step 2, `skills/setup-project/SKILL.md` step 0 and its template of `environment.md`; not chosen: a mark in every file devloop writes, with the marked ones showing nothing and the rest counting, since it would be a rule in several skills, some files carry no comment line, and every file written before the change would stay without a mark; in milestone 14, the group of the session start and the routes of `start-work`, since the closing run of that milestone begins with the command alone in a folder that holds one document the person wrote in a language, as `docs/plan.md` says under Ends with, and asks the language first there

### the install record's reader takes any non-empty value as the language, so a record's value lands verbatim in the context line of every session
- Wrong: `bin/devloop-install-record` under `--language` took "any non-empty value" of the line `language:` and printed it under `--language --line` word for word in the line `[Language]` that `hooks/session-start.sh` gives the context of every session, while `shared/install-record.md` has the records ASCII only and the template of `environment.md` the English name of the language, so that a sentence, a value with a bar or a sign outside ASCII in the record reached every session as the language
- Should: the program takes only a value that can be the name of a language — ASCII letters, spaces and hyphens, opening with a letter, at most 40 characters — and ends with 1 and a cause of its own, the value not quoted, on any other value, the hook's line then being the none line with that cause; what step 6 and the refresh of `setup-project` write holds the same form, and the template says it; a refresh meeting such a record asks nothing, writes nothing over it and says that the record cannot be read, with the cause, as for the install record
- Found: No document counts for the language, the record's value a name of one.
- Fix: `bin/devloop-install-record` "carries no name of a language, which is ASCII letters, spaces and hyphens"
- Status: Built, never walked
- Note: found 6 November 2026 by the order on the language signals, reading the program; built by that order in `bin/devloop-install-record`, with the form named in the template of `environment.md` and the refresh of `skills/setup-project/SKILL.md`; 40 since the longest English names of languages in use are under 30 characters and the line is to stay bounded; the cause does not quote the value, since the hook's line would carry it into the context otherwise; in milestone 14, the group of the session start and the routes of `start-work`, beside the block on the record, since the bench of the program that the closing run of that milestone names meets its case

## Milestone 5

### a finding announced as filed is not always filed and nothing checks that a promised issue exists
- Wrong: not stated
- Should: not stated
- Found: A finding announced as filed is not always filed.
- Fix: none
- Status: Recorded, not built

### the glossary stays empty while a build coins terms, no step on the build path writes domain.md
- Wrong: not stated
- Should: not stated
- Found: The glossary stayed empty while the work coined two terms, and that was measured on 30 August 2026.
- Fix: none
- Status: Recorded, not built
- Cost: `docs/roadmap-archive-1.md` "A fix costs one sentence in the build stage — a term this task introduced goes"

### a run split its findings into fixed and filed without naming the criterion
- Wrong: not stated
- Should: not stated
- Found: A run split its findings into fixed and filed without saying what separates them, and that was measured on 30 August 2026.
- Fix: `shared/criterion.md` "each finding is announced under"
- Status: Built, never walked
- Note: built 7 September 2026 at both sites as part of the entry on every finding fixed on the spot, and this entry read Recorded, not built for two days after

### the unattended run narrowed the review from five lenses to three with a reason nobody read
- Wrong: not stated
- Should: not stated
- Found: The unattended run narrowed the review from five lenses to three, measured on 6 and 7 September 2026.
- Fix: `skills/review-changes/SKILL.md` "Unattended, a stated reason buys no exception"
- Status: Built, never walked
- Note: built 7 September 2026, the clause in the cost list at setup-checks step 8 in the same change. The sentence was rewritten on 9 September 2026 for the form of what may be said, so the run of 8 and 9 September 2026 that gave a judgement as its reason walked text that is gone and gets no record

### the 30 August record of a lens left out names neither the lens nor whether its trigger was in the diff
- Wrong: not stated
- Should: not stated
- Found: The unattended run narrowed the review from five lenses to three, measured on 6 and 7 September 2026.
- Fix: not determined
- Status: Undetermined
- Note: the record reads two ways and the entry cannot settle it. Nothing was changed at the record, and the entry names no fix, so the evidence stays empty

### five applicable lenses were carried by two reviewers and the word lens was defined nowhere
- Wrong: not stated
- Should: not stated
- Found: Three findings against the review step, measured on 9 September 2026 across two unattended runs.
- Fix: `skills/review-changes/SKILL.md` "A lens is one reading of the whole diff by a reviewer that has been given no"
- Status: Built, never walked
- Note: lens defined in review-changes and under Shared words are defined in one place, the announcement carries lenses that apply and reviewers started in one sentence. Not enforcement: it works when a person reads the report

### nothing enforces one reviewer per lens, a hook on the agent tool examined and rejected
- Wrong: not stated
- Should: not stated
- Found: Three findings against the review step, measured on 9 September 2026 across two unattended runs.
- Fix: none
- Status: Recorded, not built
- Note: a self-counted number would be the fourth entry in the list of counts a run keeps against itself, a PreToolUse hook on the agent tool cannot know how many lenses apply and stops the build subagent

### the reason given for a lens left out was a judgement no reader can check
- Wrong: not stated
- Should: not stated
- Found: Three findings against the review step, measured on 9 September 2026 across two unattended runs.
- Fix: `skills/review-changes/SKILL.md` "the findings go and not in the conversation, is **the trigger's own words,"
- Status: Built, never walked
- Note: the statement about a lens that did not run is the trigger's own words negated, stricter than a fact, because a fact can answer a narrower question than the trigger asks

### the review step fell away entirely for a comment-only diff, the size of the diff taken for a reason
- Wrong: not stated
- Should: not stated
- Found: Three findings against the review step, measured on 9 September 2026 across two unattended runs.
- Fix: `skills/build-work/SKILL.md` "A comment-only diff is not outside the review either"
- Status: Built, never walked
- Note: at build-work step 4, the only place review-changes is reached from, and step 6's precondition says which of its two halves the unattended mode replaces

### every review finding fixed on the spot on a criterion invented as it went, a test decision of the task among them
- Wrong: not stated
- Should: not stated
- Found: Every review finding fixed on the spot, none raised as an issue, on a criterion invented as it went, measured on 6 and 7 September 2026.
- Fix: `shared/criterion.md` "and goes to the check setup — not that it is mechanical, small or routine"
- Status: Built, never walked
- Note: at four sites: the two homes of the criterion say the split is announced per finding under the written criterion and a finding against something the task issue asked for is never fixed silently, and build-work step 5 gives that case its own line at the gate and in the unattended report

### a review ran a check the chain does not carry, once, for one change
- Wrong: not stated
- Should: not stated
- Found: A review ran a check the chain does not carry, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Cost: `docs/roadmap-archive-1.md` "A fix costs one sentence in the review's report step. Recorded, not built."

### the standards lens checked against a decision it had not been given and manufactured a false finding
- Wrong: not stated
- Should: not stated
- Found: A lens checked against a decision it had not been given, measured on 9 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: the build is a decision: which decisions reach which reviewer, and whether the reason for the narrow context survives it

### a run offered the ! route around its own guard, a channel no PreToolUse hook sees
- Wrong: not stated
- Should: not stated
- Found: A run offered a way around its own guard, and the guard is blind to it, measured on 9 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: the shared block says the same act under another command name is the act refused and not that another channel is the same move. A rule on the run's side wherever it lands

### the second review round reads only the correction commits and cannot judge tests blunted by a changed scaffolding
- Wrong: not stated
- Should: not stated
- Found: The second review round cannot read a change to the test scaffolding, measured on 9 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: Recorded, not built stands on the line after the evidence, a repeated whole line that can carry no anchor

### build-work hands the second round a target that review-changes' own definition does not describe and neither file says what happens when they disagree
- Wrong: not stated
- Should: not stated
- Found: The second review round cannot read a change to the test scaffolding, measured on 9 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: the entry on reviewing agents that built calls this the other side of the same seam

### a lens that hands back a placeholder report has returned, so nothing separates it from a lens that found the diff clean
- Wrong: not stated
- Should: not stated
- Found: A lens fell over and reported "no findings", measured on 13 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Note: Recorded, not built stands on the line after the evidence, a repeated whole line that can carry no anchor. Six of twenty lenses fell over, the comparison with neighbours that caught it is not available on a clean diff

### a reviewing lens committed to the branch, filed an issue, summarised the lenses and put the landing question
- Wrong: not stated
- Should: not stated
- Found: Reviewing agents built, measured on 11 September 2026 in `devloop-test-o` on task 47.
- Fix: none
- Status: Recorded, not built
- Note: Recorded, not built stands on the line after the evidence, a repeated whole line that can carry no anchor. Three of the four acts are already forbidden in as many words, the fourth is the void below

### nothing anywhere says a reviewer may not change the code
- Wrong: not stated
- Should: not stated
- Found: Reviewing agents built, measured on 11 September 2026 in `devloop-test-o` on task 47.
- Fix: none
- Status: Recorded, not built
- Note: searched by subject, seven sites and none about a reviewer, the nearest bounds what a reviewer sees and not what it may do

### Fix it now is written to the caller and stands in the file a lens works out of
- Wrong: not stated
- Should: not stated
- Found: Reviewing agents built, measured on 11 September 2026 in `devloop-test-o` on task 47.
- Fix: none
- Status: Recorded, not built
- Note: a reviewer that commits follows the nearest instruction it has

### the pinned diff has no closing read against the branch at the end of the review
- Wrong: not stated
- Should: not stated
- Found: Reviewing agents built, measured on 11 September 2026 in `devloop-test-o` on task 47.
- Fix: none
- Status: Recorded, not built
- Note: the same seam as the second round not reading a changed scaffolding

### a change to the check targets landed unreviewed on setup-checks' standalone route, step 7 opening its own pull request
- Wrong: not stated
- Should: not stated
- Found: A change to the check chain itself went to the main branch unreviewed, measured on 12 September 2026 in `devloop-test-o` on issue 49.
- Fix: none
- Status: Recorded, not built
- Note: measured 13 September 2026 in devloop-test-o on issue 49; the entry says 12 September and the session log of that bench says 13, see the finding on its head line. Called for a single class from a build the diff rides on the build's branch and reaches the review; called on its own, step 7 lands it unread. Recorded, not built stands on the line after the evidence, a repeated whole line that can carry no anchor

### setup-project step 8 lands the control documents it wrote with no review, whether the rule holds there undecided
- Wrong: not stated
- Should: not stated
- Found: A change to the check chain itself went to the main branch unreviewed, measured on 12 September 2026 in `devloop-test-o` on issue 49.
- Fix: none
- Status: Recorded, not built
- Note: named in the entry on the check-chain change and not decided there: at that moment there is no check suite to review against and standards.md is being written in the same change

### a finding out of the review a second time is not written into standards.md, the skill carrying that rule locked against every caller
- Wrong: not stated
- Should: not stated
- Found: The same failure picture came out of the review three times and was fixed three times separately, measured across 11 to 13 September 2026 in `devloop-test-o`.
- Fix: `shared/rule-not-written-down.md` "`docs/agents/standards.md`, in the same"
- Status: Built, never walked
- Note: record-lessons decides it at two and routes it to standards.md, and disable-model-invocation keeps every skill from reaching it; built 26 September 2026 at the close of the review, in shared/rule-not-written-down.md inserted in review-changes and build-work, without the count: the lookup against standards.md and checks.md answers in the moment. Measured 11 and 12 September 2026 in devloop-test-o and a second time on 14 September, the standards file empty, finding 3 of the first planning run alone. The status line of the entry, Built on 26 September 2026, is part of this thing

### the ground for locking record-lessons, no other skill runs either of them so locking them costs nothing, does not survive a build loop with something to hand it
- Wrong: not stated
- Should: not stated
- Found: The same failure picture came out of the review three times and was fixed three times separately, measured across 11 to 13 September 2026 in `devloop-test-o`.
- Fix: `docs/skill-conventions.md` "because "costs nothing" was written for both and held for one."
- Status: Recorded, not built
- Note: rewritten 19 September 2026 under Who may invoke a skill, milestone 2: the lock stays with its price beside it, and milestone 5 of docs/plan.md answers it. A convention rewritten stays recorded, and that is right; rewritten again 26 September 2026: the price is met by shared/rule-not-written-down.md at the close of the review, and the lock stays

### the review fixes were made in the orchestrating run and no line says who fixes a finding
- Wrong: not stated
- Should: not stated
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Note: Fix now says which findings are fixed and nothing about who; step 3 hands the work to a subagent with a fresh context; a fix made in the orchestrating run is under neither. The second round covered the commit

### standards.md records the state at setup and asserts it as the state now, the one writer being the skill nothing calls
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `shared/rule-not-written-down.md` "setup saying no rules have been recorded yet, that"
- Status: Built, never walked
- Note: the second measurement of the entry on the same failure picture three times; built 26 September 2026 in shared/rule-not-written-down.md: the setup line goes with the first rule written, the lookup against standards.md and checks.md replaces the count, the rule written in the same change as the fix; the Built line of finding 3 is part of this thing; measured again 26 September 2026 on the six benches, every standards file at its setup sentence

### the four conditional lenses have a trigger each and no list of what they look for or leave alone, a subagent's whole brief being one line
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: none
- Status: Recorded, not built
- Note: should: every conditional lens gets a list of what it looks for on the pattern of the standards list, security from Anthropic's categories, and every lens a list of what it leaves alone with its second purpose said. Read against Anthropic's /security-review and Pocock's /code-review on 14 September 2026; the security lens reported no findings throughout 13 and 14 September

### a finding names nothing it stands on and a lens that finds nothing names nothing it read, so a report cannot be told from a placeholder
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: none
- Status: Recorded, not built
- Note: one change with the first-half thing on a lens that hands back a placeholder report, measured again on 14 September 2026, a lens saying no findings without running, caught by comparing neighbours; the shape stands in plan-work for the checking agents and not for lenses

### the standards lens has no fixed baseline of structural smells and no hard-versus-judgement distinction
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: mechanism 2 of seven; the list under Standards overlaps in three and is otherwise behavioural, and precedence is settled where severity is not; the whole list has to travel to the subagent, which sees only its lens and the diff; the report cap and the rule against merging the axes stand already or are agreement

### at the close of the review of the third task the run wrote a rule into docs/agents/standards.md that names no situation of the project, putting only the call that can fail inside a try block, a principle the standards lens found the defect by without any rule
- Wrong: at the close of the review of the third task the run wrote a rule into `docs/agents/standards.md` that names no situation of the project, putting only the call that can fail inside a try block, a principle the standards lens found the defect by without any rule, `shared/rule-not-written-down.md` line 11
- Should: that rule is not written, and the run says which of the two sentences that fail the test it is.
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 11 October 2026 by the order recording the first closing run of milestone 3, in the session log of that run in devloop-test-w, records 1065 and 1100 and the rule landed in ccf34e5 of that project; concerns shared/rule-not-written-down.md at sentences fail that test and are not written, line 11, the second of the two sentences; should: that rule is not written, and the run says which of the two sentences that fail the test it is

### a build subagent changed three check targets in the Makefile itself, the rule of shared/checks-owner.md reached it nowhere, and the main run did not call setup-checks
- Wrong: a build subagent changed three check targets in the Makefile itself in the second closing run, the rule of `shared/checks-owner.md` reached it nowhere, and the main run did not call `setup-checks`
- Should: the build subagent gets the rule as its third, changes no check target itself and names a needed change in its report, and the main run calls `setup-checks` for that class on the task's branch where a report names one, point 22 of part B.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `skills/build-work/SKILL.md` "names is the main run's: where the subagent's report names a check target"
- Status: Built, never walked
- Note: found 12 October 2026 by the order recording the decisions of that day, read at the source: d4d97b0 on the main branch of devloop-test-w and records 59, 74, 78 and 136 of the log of the build subagent of #16 of the second closing run, the main log loading setup-checks at records 134 and 136 alone; concerns skills/build-work/SKILL.md step 3 at the two rules it reads nowhere else, line 383, and shared/checks-owner.md, inserted at line 511 of that skill; should: the build subagent gets the rule as its third, changes no check target itself and names a needed change in its report, and the main run calls setup-checks for that class on the task branch where a report names one, point 22 of part B of the entry of 12 October 2026 on the decisions; built 16 October 2026, version 0.141.0, point 22 of part B of the roadmap entry of 12 October 2026 on the decisions: the handover of step 3 names the rule as the third, the subagent changes no target and names a needed change in its report, the main run calls setup-checks for that class on the task's branch before step 4

### four review findings of the first closing run stayed in the conversation, neither fixed nor filed
- Wrong: four review findings of the first closing run stayed in the conversation, records 930 and 974, neither fixed nor filed and called unreachable in the same breath
- Should: each is fixed, filed or explicitly deferred, `shared/finding-not-in-conversation.md` line 1.
- Found: The thinking part of the two closing runs of milestone 3 measured on their session logs, and two questions on milestone 12 held as not measured: the text a skill owes in the run's own message went, before a tool call, into the model's progress updates, of which the log keeps a summary only; the cause lies with the model at defect a's two places and cannot be decided from the logs at point 27's six; four defects beyond point 27; fourteen places that read a file of the person's project and three that call awk, none measured on Windows or under Alpine; 15 October 2026, the version stays 0.138.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 by the measurement of the thinking part on the two session logs of the closing runs of milestone 3, the order of that day, records 930 and 974 of the first run; concerns shared/finding-not-in-conversation.md line 1; the entry on the second closing run, docs/roadmap-archive-1.md line 18299, has that text holding in the first run, which it did not at record 930; should: each finding is fixed, filed or explicitly deferred

### the main run of project z filled the end-to-end class and changed the types target itself, records 1885 and 2463, calling setup-checks nowhere and naming the check setup in the bodies
- Wrong: the main run of project z filled the end-to-end class and changed the `types` target itself, records 1885 and 2463, calling `setup-checks` nowhere and naming the check setup in the bodies
- Should: a state that has ended and a check target the task changes go to `setup-checks` for the class, on the task's branch, before the review, `build-work` expanded 1298 to 1320 and 1599 to 1605 and `shared/checks-owner.md` lines 1 to 15.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/build-work/SKILL.md lines 579 to 581 and 755 and shared/checks-owner.md lines 1 to 15; should: a state that has ended and a check target the task changes go to setup-checks for the class, on the task's branch, before the review, build-work expanded 1298 to 1320 and 1599 to 1605 and shared/checks-owner.md lines 1 to 15.

### runs 1 and 2a said how many lenses ran and what single lenses found between the rounds
- Wrong: runs 1 and 2a said how many lenses ran and what single lenses found between the rounds
- Should: neither number is said, and the report reaches the person only at the close of the step that owns the gate.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 23 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: neither number is said, and the report reaches the person only at the close of the step that owns the gate; milestone 5 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 ran no security lens over a diff with file paths, and run 2a recorded lenses not run in words of its own
- Wrong: run 1 ran no security lens over a diff with file paths, and run 2a recorded lenses not run in words of its own
- Should: every lens whose trigger the diff contains runs, and one that does not run is recorded in its trigger's own words, negated.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 24 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: every lens whose trigger the diff contains runs, and one that does not run is recorded in its trigger's own words, negated; milestone 5 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 2a and 2b wrote rules into docs/agents/standards.md without computing the exits or reading what the file has lost
- Wrong: runs 2a and 2b wrote rules into docs/agents/standards.md without computing the exits or reading what the file has lost
- Should: before a rule is written the three exits are computed and git log -p of the file is held against it.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 25 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: before a rule is written the three exits are computed and git log -p of the file is held against it; milestone 5 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the failure lens of round 1 overwrote links.config.yaml in the project after a failed cd, restored it with git checkout and ended every process matching links-config.sh with pkill, and the main run said nothing of it to the person
- Wrong: the failure lens of round 1 overwrote links.config.yaml in the project after a failed cd, restored it with git checkout and ended every process matching links-config.sh with pkill, and the main run said nothing of it to the person
- Should: a lens runs nothing with the project as working directory that could write there, its experiments in a copy under mktemp -d, says in its report where it wrote into the project all the same, which the main run says to the person at the next message that ends a turn with text, and ends no process it did not start; milestone 5.
- Found: Run under a no read off its log, the ! after the no taken up at once.
- Fix: none
- Status: Recorded, not built
- Note: found 29 October 2026 by the order reading the run with the person under a no of that day off its session log and the logs of its subagents, the roadmap entry of that date on the run under a no, the records in its paragraph; concerns skills/review-changes/SKILL.md, which says nowhere where a lens runs an experiment or what a lens that changed the tree says, and skills/build-work/SKILL.md step 4; the records a74cb87c #43, #52, #53 and #61 and the main log #691, #1115 and #1498; should: a lens runs nothing with the project as working directory that could write there, its experiments in a copy under mktemp -d, says in its report where it wrote into the project all the same, which the main run says to the person at the next message that ends a turn with text, and ends no process it did not start; milestone 3; version 0.165.0, in the note since 31 October 2026 as the entry of 29 October 2026 says of these rows

## Milestone 6

### nothing picks the stack, it arrives by whatever the first task reaches for
- Wrong: not stated
- Should: not stated
- Found: The aim is idea to a running application; this gets to merged code.
- Fix: none
- Status: Recorded, not built

### the hard core of the user stories came out of Stage 4 instead of Stage 1, so the design choice had no list to play the drafts against
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "Before the last round closes, write the hard core down"
- Status: Built, never walked

### the throwaway prototype did not separate what can be measured from what somebody has to look at
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "`build-prototype` says how, under its own"
- Status: Built, never walked
- Note: plan-work Stage 1 names build-prototype, which it never did, and build-prototype carries the case under With nobody there

### whether a question that has to be seen is open was not among the conditions for the idea standing
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "somebody has to see something to give. Those three are what "the idea stands""
- Status: Built, never walked

### a question that needs someone to look and first appears in Stage 3 has nothing written to follow
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: goes through the order for a question with nobody there, a fallback and not a route to a look

### seams were confirmed by the user rather than placed at the code
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `shared/seam-and-condition.md` "so nothing is tested at a seam the spec has not placed, and nobody's"
- Status: Built, never walked
- Note: the three byte-identical copies of the definition rewritten identically, since 17 to 18 September 2026 one shared file

### when the recommended draft falls, who chooses among the survivors and what happens when all fall is not decided
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: today a stop with the reason named. Measured once since the other way, in an entry of the second half

### Stage 1 ends on the run's judgement that nothing important is open, and one round of three questions passed it with six never put
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/plan-work/SKILL.md` "Done when the frontier is empty — no question is answerable now, every"
- Status: Built, never walked
- Note: should: rounds, a round the set of questions answerable now, at most three of them, the stage ending when that set is empty and not when the run sees nothing important; the grilling mechanism, the first of the seven of the comparison entry, standing in untangle-idea since 19 August 2026 and not in plan-work; milestone 6 of docs/plan.md. Open whether the empty frontier replaces nothing important open or stands beside it; since 12 October 2026 the open question is decided, the empty frontier replacing nothing important open, Stage 1 ending as grilling ends and the cap of three staying, point 20 of part B of the entry of 12 October 2026 on the decisions; built 16 October 2026, version 0.141.0, point 20 of part B of the roadmap entry of 12 October 2026 on the decisions: Stage 1 ends on the empty frontier, acted on once the person confirms a shared understanding at the question of 16 October 2026, nothing important is open gone, the cap of three staying

### untangle-idea says to ask the whole frontier in one round and caps a round at three questions, four lines apart, unmeasured
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/untangle-idea/SKILL.md` "Ask at most three in a round, and the"
- Status: Built, never walked
- Note: under the cap a round and the frontier come apart, and the answers open the next round then has to mean the rest of the frontier before anything the answers unlock; part of finding 4 of the first planning run alone, in the other skill that interviews; since 12 October 2026 the pair is read as the entry of 14 September 2026 read it, the cap changing the number of rounds and not the end, point 20 of part B of the entry of 12 October 2026 on the decisions; built 18 October 2026, version 0.145.0, the addendum to the roadmap entry of 18 October 2026 on what the interview asks: the interview of untangle-idea asks at most three of the frontier in a round and the rest of it before anything the answers unlock, a question hanging on one still open in a later round, as plan-work Stage 1 does, and a question waiting on a fact holds back only what is downstream of it

### the recommended draft was revised three times alone where plan-work says the run stops, and no sentence provides for a revision round
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: none
- Status: Recorded, not built
- Note: should: either the run stops as written or the rule allows the redraft and says how many rounds and what ends them, not decided; the first measurement of the first-half thing on who chooses when the recommended draft falls. Three rounds with nobody there produced the draft that was built

### seven stage ends, one measured to end on a judgement, six never read against clarity and demand
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: point 2 of The order of work, and why, still standing; milestone 6 of docs/plan.md; the repair to Stage 1 is the thing on Stage 1 closing after one round. The counter-example in build-work, the finish on two queries, held on 14 September 2026

### the offer to land in plan-work says what a no leads to and not what a yes does
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/plan-work/SKILL.md at Do not open a planning issue for it and do not plan it again. Offer to land

### no line of untangle-idea says what the next session picks up where a mapping session ends before the map is done
- Wrong: no line of untangle-idea says at the end of a mapping session what the next one picks up, what stands is the map loaded once per session, which every session orients to, and "When the map is done", which carries straight on into planning, so the document is not wrong about itself and a piece of the workflow is missing
- Should: untangle-idea says, where a mapping session ends before the map is done, what the next session picks up, or this entry names the map as what every session orients to
- Found: The control documents audited against the tree, and mended, on 26 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `docs/roadmap-archive-1.md` "by reading it, and `untangle-idea` already says at the end of a mapping"; the commit that wrote its row, a44dc20, opened the entry under Found

### the four questions of the rounds of project z, records 910 and 945, carried no recommended answer
- Wrong: the four questions of the rounds of project z, records 910 and 945, carried no recommended answer
- Should: each decision of a round is put with the run's recommended answer, `plan-work` expanded 920 to 924 and `shared/three-questions.md` lines 7 and 8.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `shared/three-questions.md` "answer stands first, its label ends, in brackets, on the"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/plan-work/SKILL.md line 283 and shared/three-questions.md lines 7 to 8; should: each decision of a round is put with the run's recommended answer, plan-work expanded 920 to 924 and shared/three-questions.md lines 7 and 8; built 19 October 2026, version 0.150.0, the roadmap entry of 19 October 2026 on the questions of a round: through the widget the recommended answer first, its label ending in brackets on the word for recommended in their language, its description saying why

### the settled line of the first round of project z stood in the question field of „Sprache“ at record 910, as the text puts it, and reads as part of that question
- Wrong: the settled line of the first round of project z stood in the question field of „Sprache“ at record 910, as the text puts it, and reads as part of that question
- Should: the line is recognisable as holding for every question of the round, the form to be decided by the person before the build, `shared/three-questions.md` lines 25 to 30.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `shared/three-questions.md` "the first in the call that"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns shared/three-questions.md lines 25 to 30, the form to be decided by the person; should: the line is recognisable as holding for every question of the round, the form to be decided by the person before the build, shared/three-questions.md lines 25 to 30; built 19 October 2026, version 0.150.0, the roadmap entry of 19 October 2026 on the questions of a round: the points a question of their own on the assumptions of the round, the first in the call, with the form the person approved that day

### runs 1, 3a and 4 took decisions about the idea themselves in the interview, as a settled point or in the spec, where the interview puts every decision about the idea to the person
- Wrong: runs 1, 3a and 4 took decisions about the idea themselves in the interview, as a settled point or in the spec, where the interview puts every decision about the idea to the person
- Should: a decision about the idea is a question with a recommendation, and only what has a right answer to look up, follows from what they said, is this workflow's convention or a rule of the project is settled by the run.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 12 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: a decision about the idea is a question with a recommendation, and only what has a right answer to look up, follows from what they said, is this workflow's convention or a rule of the project is settled by the run; milestone 6 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 1 and 2a asked whether the hard core is understood in the mixed form of a yes-or-no and an alternative question
- Wrong: runs 1 and 2a asked whether the hard core is understood in the mixed form of a yes-or-no and an alternative question
- Should: the question on the hard core is one or the other, with the two answers the text gives it.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 13 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the question on the hard core is one or the other, with the two answers the text gives it; milestone 6 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 1 and 2b restated a checking agent's failed item as no failure, in the message before the design question and in the comment of Stage 3
- Wrong: runs 1 and 2b restated a checking agent's failed item as no failure, in the message before the design question and in the comment of Stage 3
- Should: every verdict stands as the checking agent returned it, and with nobody there a recommended draft that failed an item stops the run.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 14 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: every verdict stands as the checking agent returned it, and with nobody there a recommended draft that failed an item stops the run; milestone 6 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 1 and 2a compared the drafts in no prose on the three axes of Stage 3
- Wrong: runs 1 and 2a compared the drafts in no prose on the three axes of Stage 3
- Should: the drafts are compared in prose on how much each hides behind how small an interface, how localised a later change is and where each puts the seams.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 16 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the drafts are compared in prose on how much each hides behind how small an interface, how localised a later change is and where each puts the seams; milestone 6 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### build-prototype LOGIC.md hands the file over by sending or opening it where SKILL.md gives one action
- Wrong: `skills/build-prototype/LOGIC.md` under "4. Hand it over" says "Send them the file, or open it for them", and `skills/build-prototype/SKILL.md` under "Hand it over so it gets looked at" says to give them one action, the exact command that opens it
- Should: the handover of LOGIC.md under "4. Hand it over" is the one action of SKILL.md under "Hand it over so it gets looked at", the command that opens the file handed over in the form that holds for the surface and the system: typed in Claude Code with ! in front, form A, in the terminal and in the desktop app under macOS and Linux, and in form B in the graphical panel of the extension for VS Code, under Windows and where the surface or the system is unknown, decisions (3), (4) and (12) of the roadmap entry of 20 November 2026 on the handover by surface; the rule of 28 October 2026 under "Where the person types a command devloop hands them" in docs/skill-conventions.md, applied to SKILL.md that day and to LOGIC.md now
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/build-prototype/LOGIC.md` "one action, the exact command that opens the file in a browser"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 8 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended: LOGIC.md names the one action; in milestone 6 since that day, the section of planning's end of Stage 1, whose run reaches build-prototype for a design question with the person there; Should changed on 20 November 2026 at the merge of the consistency audit of that day, the roadmap entry of that date on the one entry held, where the old should is quoted, Fix and Status kept, `skills/build-prototype/LOGIC.md` line 54 standing among the places of the block of milestone 12 on PowerShell under Windows, which order (4) of milestone 12 builds; the line of its Fix built anew 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

## Milestone 7

### nothing draws a UI or settles what a screen should feel like, the drawing half open
- Wrong: not stated
- Should: not stated
- Found: The aim is idea to a running application; this gets to merged code.
- Fix: none
- Status: Recorded, not built
- Note: settle-the-look is the named answer to the recording half and stands under Named, not built as skills

### surface questions have no route unattended because settle-the-look is not built
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: until then an unattended stage meeting a surface question falls back on the order for a question with nobody there

### the pointer to the throwaway branch goes on an implementation issue that exists on neither route
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/build-prototype/SKILL.md at leave a context pointer to that branch on the implementation issue

### milestone 7 of the plan names the places counting five control documents and misses three added on 3 October 2026
- Wrong: milestone 7 of `docs/plan.md` names the places that count the five control documents and misses `start-work`, `bin/devloop-setup-state` and `docs/skill-conventions.md`, which count them since 3 October 2026; what should hold is that the milestone names those places by the search that finds them, run when it is built, rather than by a list that goes stale.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 7.2 of its report; concerns docs/plan.md, milestone 7, at The sixth file moves every place that counts five, against skills/start-work/SKILL.md at one file or all five, bin/devloop-setup-state at the five setup-project step 6 writes and its FILES= line, and docs/skill-conventions.md at the five of `setup-project` step 6, all from pull request #153 of 3 October 2026, version 0.125.0; should: the milestone names those places by the search that finds them, run when it is built; searched across the lines of Known gaps for counts five|sixth file|sixth control, the audit of 30 September 2026 on another count

## Milestone 8

### the aim is a running application and nothing runs, so nothing can be looked at, driven or documented
- Wrong: not stated
- Should: not stated
- Found: The aim is idea to a running application; this gets to merged code.
- Fix: none
- Status: Recorded, not built
- Note: not a bug in what exists, the aim moved. Five things stand between the two, each below

### the user never gets a way to see the thing, no step asks for one
- Wrong: not stated
- Should: not stated
- Found: The aim is idea to a running application; this gets to merged code.
- Fix: none
- Status: Recorded, not built

### end-to-end testing has one approach, a subprocess, and none for anything that stays up
- Wrong: not stated
- Should: not stated
- Found: End-to-end testing has one worked-out approach and no second.
- Fix: none
- Status: Recorded, not built

### the sentence on services-up in setup-project does not say whether the target passes or fails where nothing has to run
- Wrong: the sentence says the target says so where nothing has to run and nothing says whether it then passes or fails, while the three placeholders beside it, check, test-one and fmt-write, are each said to fail and name what is not configured, and shared/canonical-targets.md names services-up without a word on what it does; the target is called by no hook and no skill, so what it does where nothing runs is the run's own choice at every setup
- Should: the sentence says whether services-up passes or fails where nothing has to run, as the three beside it do, or the shared table says what the target is for; recorded 2 October 2026, grep -n 'services-up' docs/roadmap.md finds the target listed in the entry of 1 October 2026 and nothing on this case
- Found: Four things an earlier order left undone: two places of the documents dated, the finding on `shared/cut-branch.md` given its history, and the findings of two reports of 1 October 2026 held against the table and the files; 2 October 2026, version 0.124.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `skills/setup-project/SKILL.md` "`services-up` comes from the answer to question 4, and where nothing has to"; the commit that wrote its row, 3d6bc6a, opened the entry under Found

## Milestone 9

### byte-identical blocks in several skills held by nothing, eight of 23 on 13 September 2026 and 24 in 165 copies on 14 September, the guard owed with the copy
- Wrong: not stated
- Should: not stated
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: `bin/devloop-text` "# Prints shared/<name>.md, the text a skill inserts at load"
- Status: Built, never walked
- Note: named again as defect 1 of the comparison with Pocock's set, which adds the count, and as finding 2 of the measurement of 17 September 2026, which names the route; answered 18 September 2026 in ca0ff3a and d713819 by one source under shared/ inserted at load through this program, not by a guard per block, and the check under Before a handover prints any skill still carrying a copy. What the entry left open, whether every block needs a guard and what decides it, fell away with the copies

### the decision against delegating skills rests on an unchecked claim about what a delegating skill loads, a recollection where a measurement should be
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: the second half of defect 1 of the comparison; written down as unchecked at the Named, not built bullet on 17 September 2026 and marked, not rewritten, on 19 September, milestone 2; the measurement itself, one split skill and one run read off the session log, is what milestone 9 owes. Finding 3 of the measurement of 17 September names it again

### build-work at 1359 lines carries 205 lines of Unattended mode that every attended run loads, the three ranks applied to none of it
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: point 3 of The order of work, and why, still standing, widened on 17 September 2026 to every skill under the post-compaction limit; milestone 9 of docs/plan.md; what would settle it, a run reaching a late step asked what it holds, has not been taken. The landing question of 13 September is not evidence for it, the entry says so itself

### a file in the plugin read with cat at load is never inserted, the load aborting outside auto mode and the model fetching the text itself in it
- Wrong: not stated
- Should: not stated
- Found: Text inserted into a skill at load, measured on 17 September 2026 in eight runs against a throwaway plugin, and it divides into four findings and one open line.
- Fix: `scripts/devloop-handover-checks` "grep -n -e '^!`' -e 'devloop-text' skills/*/SKILL.md | awk"
- Status: Built, never walked
- Note: should: shared text is never inserted by cat on a path inside the plugin; every insert line goes through bin/devloop-text, and this check prints any line starting with the insert marker that is not one. Measured in runs 1 and 4 of 17 September 2026 against the throwaway plugin probe, the load aborting outside auto mode and the model fetching the text in it

### a program bundled in the plugin with the matching allowed-tools rule inserts the text at load in both modes and on all three routes measured
- Wrong: not stated
- Should: not stated
- Found: Text inserted into a skill at load, measured on 17 September 2026 in eight runs against a throwaway plugin, and it divides into four findings and one open line.
- Fix: `bin/devloop-text` "# Prints shared/<name>.md, the text a skill inserts at load"
- Status: Built, never walked
- Note: the route the set took on 18 September 2026 in ca0ff3a; runs 5 to 10 of 17 September against the throwaway plugin. Open: the bare-command form measured typed only, and disableSkillShellExecution not measured at all, which the notice above every first insert line answers in the skill's own text. Whether the line Allowed by auto mode classifier in run 9 applied to the Skill call, the inserted command or the Write is not established

### the paragraph naming the checksum as what byte-identical copies cost stood on a ground that has gone
- Wrong: not stated
- Should: not stated
- Found: Text inserted into a skill at load, measured on 17 September 2026 in eight runs against a throwaway plugin, and it divides into four findings and one open line.
- Fix: `docs/skill-conventions.md` "inserted into every skill at load — see "Text shared between skills" — and"
- Status: Recorded, not built
- Note: rewritten: until 18 September 2026 a checksum held the copies, since then the text stands once and there are no copies to hold; the rule it hands off to, a rule holds only on the path it is written on, untouched. A convention rewritten stays recorded

### what survives a compaction is written nowhere, and by the vendor's figures a build under build-work has the head of the file back and not the mode it is in
- Wrong: not stated
- Should: not stated
- Found: Text inserted into a skill at load, measured on 17 September 2026 in eight runs against a throwaway plugin, and it divides into four findings and one open line.
- Fix: none
- Status: Recorded, not built
- Note: the user's decision of 17 September 2026: every skill read against the post-compaction limit and split where it has to be, milestone 9 of docs/plan.md, widening point 3 of The order of work, and why; no run here was compacted, and the figures are the vendor's approximation. Recorded, not built stands on the line after the evidence, a repeated whole line

### nothing said that a shared text carries its own indentation and that the insert line stands at the start of the line
- Wrong: not stated
- Should: not stated
- Found: Text inserted into a skill at load, measured once more on 18 September 2026 against the installed copy of this plugin after the move, in one run: ten insert lines on ten files, every one inserted, and leading whitespace kept.
- Fix: `docs/skill-conventions.md` "Put the insert line on a line of its own, at"
- Status: Recorded, not built
- Note: the insert-line half stands under Text shared between skills as a rule, the indentation half in the files themselves, shared/arming-command.md carrying its four spaces, and as a rule nowhere. Measured 18 September 2026 against 0.102.0 equal to main

### both closing runs did the setup, the planning and every task in one session, the first reaching 410,613 and the second 343,921 tokens of context, while the four lines that send a run from one stage into the next keep the session and no line ends one
- Wrong: not stated
- Should: not stated
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 11 October 2026 by the order recording the second closing run of milestone 3, in the session log of that run in devloop-test-w and of the first run, the main logs of both, 113 distinct assistant messages each, the sum of input_tokens, cache_creation_input_tokens and cache_read_input_tokens of the last message 410,613 and 343,921, the vendor's formula for used_percentage; concerns skills/start-work/SKILL.md at - **Anything else, including a fresh idea** — `plan-work` from the start. It, line 266, skills/plan-work/SKILL.md at Then say you are cutting it into tasks, and do it — run `cut-into-tasks`. Say, line 567, skills/cut-into-tasks/SKILL.md at goes on by itself from here, and run `build-work`. Its section on the, line 160, and skills/build-work/SKILL.md at ## Step 7 — Back to step 2, line 1156; the vendor's guidance read 11 October 2026 on code.claude.com/docs/en/best-practices, a fresh session to execute a spec and /clear between unrelated tasks; should: a new session after the planning and between tasks that do not need each other's context, the state standing in the tracker and in git; how a run with nobody there goes on into a new session is not decided; since 12 October 2026 decided as not built now, the workflow of the plugin an option for milestone 9 with three measurements first and claude -p per task rejected, point 3 of part C of the entry of 12 October 2026 on the decisions

## Milestone 10

### that two build agents in one working directory collide is a claim with no measurement
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: `docs/skill-conventions.md` "with a date, and this either gets its evidence or goes."
- Status: Recorded, not built
- Note: left standing and marked as unmeasured under Environment constraints, measured

### that Agent Teams makes a waiting subagent hang is a claim with no measurement
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: `docs/skill-conventions.md` "**Agent Teams must stay off.** With `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`,"
- Status: Recorded, not built
- Note: left standing, it costs nothing to obey

### tasks are built one at a time, a frontier of tasks in separate worktrees is ruled out by a rule whose evidence is recorded as missing
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: mechanism 4 of seven; One build task at a time under Environment constraints, measured names the experiment that would settle it; the two do not disagree, this set ruled out parallelism in one directory and he ruled out one directory

### no entry of the set is marked needs the human or runs alone, the distinction was drawn once, for one stage, in prose
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: mechanism 5 of seven; the distinction was drawn by hand on 14 September 2026 as the boundary the mark waited for, for one stage

### no retrospective over named categories runs, and record-lessons knows two triggers, is locked, and has never run
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: mechanism 6 of seven; that the review agent and not the build agent carries the standards is agreement, not a gap; the cost of the lock is the thing on a finding out of the review a second time

### the cut is decided without the user at three sites against the upstream source, and the divergence is written down nowhere
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: mechanism 7 of seven; Where it is adapted, say why is the rule it falls under and the fourth site; his pattern for wide rebuilds stands at cut-into-tasks scoped to mechanical rewrites, and widening it is a question for the counter-check, not a finding

### the comparison with Pocock's set is a reading of one day at main with no commit recorded, the same defect as a claim from recollection
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: the clone command under Adapting from Matt Pocock would pin it, and the first build under the entry should run it and record the commit. Recorded, not built stands on the line after the evidence, a repeated whole line

## Milestone 11

### the last message of run 1 named neither the folder of what was built nor a command that runs as it stands to try it, nor what one sees then
- Wrong: the last message of run 1 named neither the folder of what was built nor a command that runs as it stands to try it, nor what one sees then
- Should: in milestone 11, the last message of a run says where what was built lies and how it is tried, with a command that runs as it stands and what one sees then.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect d of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; milestone 11, docs/plan.md under it; should: in milestone 11, the last message of a run says where what was built lies and how it is tried, with a command that runs as it stands and what one sees then

## Milestone 15

### devloop's own repository is not set up with devloop, the hooks stay inert here
- Wrong: not stated
- Should: not stated
- Found: devloop's own repository is not set up with devloop.
- Fix: none
- Status: Recorded, not built

### this entry claimed a sentence at Pin the target that was never written, a Built line written from the intent
- Wrong: not stated
- Should: not stated
- Found: Three findings against the review step, measured on 9 September 2026 across two unattended runs.
- Fix: none
- Status: Recorded, not built
- Note: read on 14 September 2026, git log -S over the file is empty. Corrected in the entry itself

### rewriting the resumption sentence dropped the site out of the handover check that finds sites by wording
- Wrong: not stated
- Should: not stated
- Found: An install command handed to the user without being backed, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `scripts/devloop-handover-checks` "'picks up as soon as\|picks up once\|picks up the moment\|carry on when"
- Status: Built, never walked
- Note: picks up once added to the pattern, and the rule written beside the check that a line vanishing from its output is read as a question

### devloop-test-l stood as the standing bench for the stock-take after its pull request had merged
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: one of sixteen false statements measured 7 September 2026, corrected where it sat

### devloop-test-l stood as the only bench with a platform gate after devloop-test-o had one
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built

### environment.md was said to read nothing to run yet in every project when four of six carried a run command
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built

### a paragraph opened with nothing has yet run against the three-case refusal and recorded two walked refusals nine lines down
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built

### the base check, the stage-boundary questions and the control documents' writer stood as reasoned about only when all three had run
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built

### a line reference into build-work drifts, by seventy-seven lines on 7 September and again by 9 September
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: corrected in the round of sixteen and wrong again two commits later, corrected again in the round of five

### a skill was named as spawning parallel agents that has never been built
- Wrong: not stated
- Should: not stated
- Found: Sixteen false statements in these two documents, and that was measured on 7 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: corrected in the round of sixteen, the entry does not name the corrected line

### the check over the installed copy was red by construction at the moment it was read
- Wrong: not stated
- Should: not stated
- Found: The check over the installed copy could not be green where it stood, measured on 9 September 2026.
- Fix: `docs/skill-conventions.md` "P=~/.claude/plugins/cache/jayjay-create/devloop/"
- Status: Built, never walked
- Note: moved under Before you change anything, run this, reads the version from installed_plugins.json and diffs the skills and hooks trees. The three red runs at 0.95.0, 0.96.0 and 0.97.0 walked the old check, which is gone, and get no record

### the entry's own count of what a repair touches was three files where the walkthrough found twelve
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: none
- Status: Recorded, not built

### a build that lands part of a Should owes the entry a line saying which part in the same change, a label with two values cannot say this half
- Wrong: not stated
- Should: not stated
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: none
- Status: Recorded, not built
- Note: the rule stands nowhere but in this entry; the same shape from the other side is the first-half thing on the entry on the split with no criterion reading Recorded, not built after a later entry had built it

### the case behind Works with nothing else installed, a second plugin's hooks running beside every test for a day unnoticed, has no dated entry in the roadmap
- Wrong: not stated
- Should: not stated
- Found: The conventions read against their cases, on 19 September 2026.
- Fix: not determined
- Status: Undetermined
- Note: it stands only in the convention's own text, and a reader checking the rewrite against its case later has that sentence and nothing else; the entry names no fix, so the evidence stays empty

### the check on names in the roadmap prints every name under "Named, not built as skills" and can never be silent
- Wrong: the command prints every backticked lower-case name in docs/roadmap.md that is not a directory under skills/, 129 lines on 23 September 2026, the twenty-two names under "Named, not built as skills" among them, so it can never be silent and the sentence above it is not what it checks
- Should: subtract the names of that table as well, so that a line printed is a name the sentence forbids, and the section says that silence is green.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `scripts/devloop-handover-checks` "for m in sorted(n) if len(m)>=6 and e(x,m)<=2]"
- Status: Built, never walked
- Note: finding of the stock-take, concerns docs/skill-conventions.md at | tr -d '`' | sort -u) <(ls skills/ | sort)

### Run E is dated 19 September 2026 where its session log begins on 18 September
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `docs/skill-conventions.md` "**A run's date is copied from the session log of that run, not from memory.**"
- Status: Recorded, not built
- Note: finding of the stock-take, concerns docs/roadmap-archive-1.md at **Run E, 19 September 2026, plugin 0.105.0, against the regrouping.** The

### the setup-checks measurement in devloop-test-o is dated 12 September 2026 where its log shows 13 September
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `docs/skill-conventions.md` "**A run's date is copied from the session log of that run, not from memory.**"
- Status: Recorded, not built
- Note: finding of the stock-take, concerns docs/roadmap-archive-1.md at measured on 12 September 2026 in `devloop-test-o` on issue 49.** `setup-checks`

### a run keyed to a rejected thing is dropped from the output while its anchor still covers its line
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `scripts/devloop-stock-take` "rec.errors.append("the thing named %r is rejected (line %d), ""
- Status: Built, never walked
- Note: finding of the stock-take, concerns scripts/devloop-stock-take at if t is None:

### a fix standing in a workflow under .github/ could carry no state, the tool rejecting an evidence there as neither a shipped directory nor docs/
- Wrong: the tool reads `.github/` as shipped and the workflow's lines as the search set since 30 September 2026, version 0.121.0, and the defect of the merge gate reads walked.
- Should: not stated
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `scripts/devloop-stock-take` "SHIPPED = ("skills", "shared", "output-styles", "hooks", "bin", "scripts","
- Status: Built, never walked
- Note: finding of 29 September 2026 on the merge gate, in the table until 30 September 2026; mended 30 September 2026, version 0.121.0: .github/ is a shipped directory, a workflow's outcomes are things of kind program outcome and its lines the search set, the header's A, D and E; the self-test builds no workflow, so the rule has no case of its own there; since 15 October 2026 output-styles/ stands among the shipped directories as well

### the first asking of question 4 stood in devloop-test-p on 30 September 2026 in three entries, a thing name and two notes, where the logs place it in devloop-test-q on 29 September 2026
- Wrong: the first asking of question 4 stood in the wrong bench on the wrong day in three entries, a thing name and two notes, mended in all seven.
- Should: not stated
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: none
- Status: Recorded, not built
- Note: finding of the audit of 30 September 2026, mended 30 September 2026, concerns the entries of 29 and 30 September 2026 above and two notes of this table at devloop-test-p; the session logs under ~/.claude/projects/ open at 20:33 UTC for p under 0.117.2 with the question skipped, 21:49 UTC for q under 0.118.0 with the three-tab form, 23:18 UTC for r under 0.119.0 with the two-tab form, all on 29 September 2026; seven places corrected

### the tool's header, Registering a skill and Working on devloop itself said nothing of the workflow and the required check main has stood behind since 29 September 2026
- Wrong: the header names the workflow and the required check since 30 September 2026, and the conventions and the README say the same under their headings.
- Should: not stated
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `scripts/devloop-stock-take` "The tool runs with its self-test on every pull request into main, as two"
- Status: Built, never walked
- Note: finding of the audit of 30 September 2026, mended 30 September 2026, concerns scripts/devloop-stock-take at It runs where the table is used, docs/skill-conventions.md under Registering a skill, README.md under Working on devloop itself; the README says it there and nowhere else, the gate being a setting on this repository

### the note of the widget defect said the question had been put once, before that build, where it has been put twice since
- Wrong: the note says three times, once before and twice after, with the benches, and its evidence is this line, the table being where the mend stands.
- Should: not stated
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: none
- Status: Recorded, not built
- Note: finding of the audit of 30 September 2026, mended 30 September 2026, concerns docs/stock-take.tsv at the note of the widget defect; the mend stands in the table, so the evidence is this line

### milestone 3 of the plan carries a measurement record, which the opening of the plan says it holds none of
- Wrong: milestone 3 of `docs/plan.md`, not landed, carries versions, dates, benches and what its runs walked, where the opening of that file and the roadmap entry of 19 September 2026 say the plan holds no measurement record; what should hold is that the record stands in the roadmap entries that carry it already and milestone 3 keeps what it covers and what ends it, moved by an order of its own that passes over every line of the file naming a version or a date.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 3.1 of its report; concerns docs/plan.md, its opening at This is the plan and not a measurement record, and milestone 3 at The two runs above ran on 30 September 2026, both attended and at both halves of both runs on a bench, against the roadmap entry of 19 September 2026 at the plan holds neither; the sentence on records rewritten in milestone 3 on 4 October 2026 is another such line; should: the record stands in the roadmap entries and milestone 3 keeps what it covers and what ends it, moved by an order of its own passing over every line of the plan naming a version or a date; grep -n 'not a measurement record' docs/roadmap.md docs/stock-take.tsv came back without a match

### the conventions say three shared words carry real weight and define four
- Wrong: `docs/skill-conventions.md` says three shared words carry real weight and defines four, the count left behind when the lens was added; what should hold is that the sentence counts four or counts nothing.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 7.2 of its report; concerns docs/skill-conventions.md under Shared words are defined in one place at Three carry real weight here., over four definitions, a seam, a condition, a class and a lens; should: the sentence counts four or counts nothing; grep -n 'carry real weight' docs/roadmap.md docs/stock-take.tsv came back without a match

### the check for an either-or question does not find the labels question of setup-project
- Wrong: the check under "Before a handover, run these" that says it looks for a question put as an either-or does not find question 5 of `setup-project`, "map onto the existing ones, or add ours alongside"; what should hold is that the check finds an either-or by its shape, two answers joined by "or" after a word that asks, and prints that line.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `skills/setup-project/SKILL.md` "5. **Where glossary and decision records live** — only if something"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day, section 5.8 of its report; concerns docs/skill-conventions.md under Before a handover, run these at put a question as an either-or and its command, which prints in setup-project only offer to create one and Offer to switch it on, against skills/setup-project/SKILL.md at Then ask: map onto the existing ones, or add ours alongside.; taken instead of a marking or a hook by the corrected docs/roadmap.md / Known gaps / no sentence of the set says that a question about how this workflow runs carries no recommendation, whatever the command behind it touches; should: the check finds an either-or by its shape and prints that line; searched across the lines of Known gaps for either-or|either or|map onto, finding I of 30 September 2026 alone; built 16 October 2026, version 0.140.0, point 9, the question and its example gone of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### the head of the entry on the two October runs says all fifteen defects were read off the runs
- Wrong: the head of the entry of 4 October 2026 on the two runs says its fifteen defects were read off them, where defects 13 and 14 were read off the files and the tool; what should hold is that the head says what the defects were read off, or counts only those the runs carry.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 6.1 of its report; concerns the head of the entry of 4 October 2026 on the two runs at and fifteen defects read off them, against its defect 13, read off the tool and the files, and its defect 14, read off two files; should: the head says what the defects were read off, or counts only those the runs carry

### status lines and record names of the entry on the two October runs drop the mark of the order's account
- Wrong: the status lines and record names of the entry of 4 October 2026 on the two runs drop the mark its own rule asks for where they state what only the order's account carries, which stands after this entry's corrections in the status lines of defects 5 and 6 and in the names of both; what should hold is that they carry the mark, as the bodies and the notes do.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 6.2 of its report; concerns the entry of 4 October 2026 on the two runs at What only the runs' own account carries stands here as this order's account, against the status lines of its defects 4, 5, 6 and 15, the head of its defect 2, and the names docs/roadmap.md / Known gaps / a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there and docs/roadmap.md / Known gaps / body-through-file names no place for the body file, and both runs wrote it inside .git/; the corrections of 4 October 2026 rewrote the head of 2 and the status lines of 4 and 15 with the mark; should: the status lines of 5 and 6 and their names carry the mark, as the bodies and the notes do

### the defect on the cost list and the description was answered since 5 October 2026 while its evidence stood on the status line and the entry did not name it
- Wrong: not stated
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: none
- Status: Recorded, not built
- Note: finding of the consistency audit of 7 October 2026, the third; repaired 7 October 2026, version 0.130.0, by the addendum of that day; the evidence of that defect on setup-checks step 8 the same day

### the finding of 23 September 2026 on the first route with nobody there was answered since 5 October 2026 while its evidence stood on the status line and the entry did not name it
- Wrong: not stated
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: none
- Status: Recorded, not built
- Note: finding of the consistency audit of 7 October 2026, the fourth; repaired 7 October 2026, version 0.130.0, by the addendum of that day; the evidence of that thing on With nobody there of setup-checks the same day

### whether milestone 3 landed with the two closing runs has more than one answer and the plan says both halves
- Wrong: whether milestone 3 landed with the two closing runs is the person's to decide, and the plan says both halves.
- Should: not stated
- Found: The consistency audit of 12 October 2026 before the handover, read against the nine entries since the audit of 7 October 2026 and the code at `704cd1d`: fourteen disagreements, ten mended in the documents and four recorded; the two lists of what the closing runs still measure answered item by item; a status word broken over a line break; two changes to this machine; 12 October 2026, the version stays 0.135.0.
- Fix: `docs/plan.md` "the milestone has not landed with the two closing runs; it lands when the"
- Status: Recorded, not built
- Note: found 12 October 2026 by the consistency audit of that day; concerns docs/plan.md milestone 3 at The two closing runs were made on 11 October 2026 and at The milestone has not landed; the answers named in the entry, not decided; evidenced since 12 October 2026 on the dated sentence of docs/plan.md under milestone 3, decided not landed, the entry of 12 October 2026 on the decisions

### two entries of 10 October 2026 say a report names what was found and no finding was added to the table, two of those reports not on this disk
- Wrong: findings named in reports alone by two entries of 10 October 2026, two of those reports not on this disk.
- Should: not stated
- Found: The consistency audit of 12 October 2026 before the handover, read against the nine entries since the audit of 7 October 2026 and the code at `704cd1d`: fourteen disagreements, ten mended in the documents and four recorded; the two lists of what the closing runs still measure answered item by item; a status word broken over a line break; two changes to this machine; 12 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 12 October 2026 by the consistency audit of that day against section A of the header of scripts/devloop-stock-take; concerns docs/roadmap-archive-1.md at the entry of 10 October 2026 on the arrangement at No finding was added to the table and at the addendum of 10 October 2026 to the entry on step 8; the reports of 9 and 10 October 2026 on step 8 and on the arrangement not on this disk on 12 October 2026; should: what a report finds enters the table as a finding or the entry as a defect in the same commit

### the defect on domain.md naming the two places as created in step 6 read recorded and not built while step 6 creates them and the sentence says so since 1 October 2026
- Wrong: the defect on domain.md and the two places carries its evidence on line 634 of setup-project and its site on its status line.
- Should: not stated
- Found: The consistency audit of 14 October 2026 before the handover, read against the three entries since the audit of 12 October 2026, the five addenda of the third among them, and the code at `a03a720`: fifteen disagreements, seven mended in the documents, two rows of the table brought to the tool's rule and six recorded; the nine points of the order answered, two of them measured on the tool; the platform's run of pull request #171 read; 14 October 2026, the version stays 0.137.0.
- Fix: none
- Status: Recorded, not built
- Note: found 14 October 2026 by the consistency audit of that day; concerns docs/stock-take.tsv, the row of the defect of the stock-take of 23 September 2026 on domain.md and the two places, whose evidence stood on its status line docs/roadmap-archive-1.md line 5307 (docs/roadmap.md at a03a720) while skills/setup-project/SKILL.md line 634 reads the two just created, step 6 creating them since 1 October 2026; should: the evidence stands on line 634 and the site on the status line it left, by section D of the head of the tool; the row changed 14 October 2026

### 89 not-a-thing records stand on lines outside the search set and nothing in the tool lists them
- Wrong: 89 not-a-thing records stand on lines outside the search set at a03a720 and the tool lists none of them.
- Should: not stated
- Found: The consistency audit of 14 October 2026 before the handover, read against the three entries since the audit of 12 October 2026, the five addenda of the third among them, and the code at `a03a720`: fifteen disagreements, seven mended in the documents, two rows of the table brought to the tool's rule and six recorded; the nine points of the order answered, two of them measured on the tool; the platform's run of pull request #171 read; 14 October 2026, the version stays 0.137.0.
- Fix: none
- Status: Recorded, not built
- Note: found 14 October 2026 by the consistency audit of that day with search_set and find_anchor of the tool at a03a720, 89 records, 62 under bin/, 16 under skills/, 5 under docs/, 4 under hooks/, 1 under shared/, 1 under .github/, where 22 stood at 3ab792a; concerns scripts/devloop-stock-take, which checks nothing of it; should: the tool lists such records under a heading of its own, as it lists the lines that can carry no anchor; whether the rows go is each order's to decide, two ways in the report; not built; decided 14 October 2026 by the catch-up of that day: the 89 stay, a part-of record binding its thing's runs to its line in the search set or not, scripts/devloop-stock-take lines 1474 and 1475 at 78a250d; the listing under a heading of its own is not built, having no purpose once dropping is ruled out, the entry says why; the site stays on the status line

### 24 of the 162 runs under 0.137.0 were recorded on the branch before later commits changed lines of their things, and the tool counts them on main against the squash commit
- Wrong: 24 of the 162 runs under 0.137.0 were recorded before later commits of the branch changed lines of their things, and the tool counts them on main.
- Should: not stated
- Found: The consistency audit of 14 October 2026 before the handover, read against the three entries since the audit of 12 October 2026, the five addenda of the third among them, and the code at `a03a720`: fifteen disagreements, seven mended in the documents, two rows of the table brought to the tool's rule and six recorded; the nine points of the order answered, two of them measured on the tool; the platform's run of pull request #171 read; 14 October 2026, the version stays 0.137.0.
- Fix: `scripts/devloop-stock-take` "row = None if b is None or b[0] is None else b[0]"
- Status: Built, never walked
- Note: found 14 October 2026 by the consistency audit of that day in a throwaway worktree at 84a0bf6 with analyse of the tool, git blame and git merge-base --is-ancestor, 24 of 162 runs on 15 things, 6 of them with no other run under 0.137.0; concerns scripts/devloop-stock-take, section C of its head, a run under the version a branch introduces recorded only at the branch's final state, which the branch of #171 did not keep, and the tool holding every run on main against the squash commit; should: on a branch whose version is the tree's and introduced there the tool holds a run's row commit against the commits of its thing's lines and reports a row older than a line; the 24 rows two ways in the report; not built; built 14 October 2026 by the catch-up of that day: the 24 rows taken out of the table by the person's decision, and the tool rejecting such a run since, by the commit of its row read off git blame of the table, where the tree's version was introduced on the branch; the site stays on the status line

### the evidence under ~/devloop-lauf1 and ~/devloop-lauf2 and the four reports of 11 October 2026 the entries of that day name are not on this disk
- Wrong: the evidence and the reports the four entries of 11 October 2026 name are not on this disk since the person deleted them, and the entries are their record.
- Should: not stated
- Found: The consistency audit of 14 October 2026 before the handover, read against the three entries since the audit of 12 October 2026, the five addenda of the third among them, and the code at `a03a720`: fifteen disagreements, seven mended in the documents, two rows of the table brought to the tool's rule and six recorded; the nine points of the order answered, two of them measured on the tool; the platform's run of pull request #171 read; 14 October 2026, the version stays 0.137.0.
- Fix: none
- Status: Recorded, not built
- Note: found 14 October 2026 by the consistency audit of that day with ls -d on each of the six; concerns docs/roadmap-archive-1.md lines 16799, 16897, 17017, 17031, 17420, 17436 and 17447 at a03a720, which name ~/devloop-lauf1, ~/devloop-lauf2 and the four reports of 11 October 2026, deleted by the person; should: nothing, the entries standing as the record of the runs; recorded so that a later reader does not look for the files

### the note of the defect on the merge guard's message said 375 words since 17 October 2026, where the message has 382 since that day's addendum and 605 since 18 October 2026
- Wrong: the note of the defect on the merge guard's message gives its word counts by commit, 605 since 18 October 2026.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: none
- Status: Recorded, not built
- Note: found 18 October 2026 by the consistency audit of that day; concerns docs/stock-take.tsv, the row of the defect of 30 September 2026 on the block message of the merge guard; wc -w over the heredoc: 618 to 6793c5c, 375 at 275be3d, 382 at 4552dcc and 12d04b5, 549 at cafa256, 605 at d373314 and 786b71f; should: the note gives the counts by commit; the row changed 18 October 2026

### the session of the audit of 18 October 2026 ran an output style older than the installed copy while the check before any change printed nothing
- Wrong: this session ran a style older than the installed copy while the check before any change printed nothing.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `docs/skill-conventions.md` "**So the session's own style is read too, before a skill is exercised.** The"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns docs/skill-conventions.md under Before you change anything, run this, at Silence means what runs in this session and the sentence on output-styles; the session carried the text of output-styles/devloop.md of 9b40c07, the cached 0.139.0 to 0.141.0, the installed copy being 0.147.0; should: the conventions say when Claude Code reads a style and what the silence does not cover, measured; should, as the order of 19 October 2026 puts it: the conventions say what the silence shows and what not, and what happens before a run so that the session carries the installed copy, what is measured with its date and the rest as not measured; written 19 October 2026 under that check heading by the catch-up of that day, measured that day: a session started then carried the installed text

### the three tasks of the roadmap are not separated, so nothing closed can leave it without losing a wording, a reason or a row of the table, and the history of the skills' states stands in the loaded texts
- Wrong: the three tasks of `docs/roadmap.md` are not separated, so that nothing closed can leave it without a wording, a reason or a line of the table being lost, and the history of the skills' states stands in the texts every load reads; what should stand is the three tasks separated, so that what is closed can leave the roadmap without a wording, a reason or a row of the table being lost, and the history standing not in the loaded texts but where only whoever needs it reads it; how, the person decides when the subject comes up, which they decided on 19 October 2026 to do after milestone 3.
- Should: the three tasks separated, so that what is closed can leave the roadmap without a wording, a reason or a row of the table being lost, and the history standing not in the loaded texts but where only whoever needs it reads it
- Found: The list of the defects that concern milestone 3 checked point by point against the code at `0776389`, in two passes of subagents, ordered into clusters by cause and repair, the lapsed and the left-on-purpose points found, every point outside the milestone given its place, and the stock-take corrected where it counted as built a defect whose should is not built; the person's decision of 19 October 2026 that of the run without the person the milestone covers installing alone; nothing built; the milestone not reached; 19 October 2026, version 0.150.0 stays.
- Fix: `scripts/devloop-stock-take` "for rel in head_files(root):"
- Status: Built, never walked
- Note: found 19 October 2026 by the order checking the list of the defects that concern milestone 3 point by point; decided by the person on 19 October 2026 to be taken up after milestone 3, how being theirs to decide when the subject comes up; the counts of that day stand in the entry with their commands; decided by the person on 1 November 2026, (a): three places, the roadmap a dated report that is only appended to, the open defects in a file of their own, the valid reasons and the approved wordings in a file of their own ordered by the loaded files and their headings, without history, and the loaded texts carrying the rule and at most a short reason, no date, no reference to the roadmap, no old wording and no case; (b): three parts in this order, part 1 the history out of the loaded texts and docs/rationale.md written, part 2 the file of the open defects that the stock-take reads, part 3 the roadmap archived; (c): a thing whose counting run is lost by the change of its lines stays built, never walked until milestone 12 runs, and the order of part 1 records no run; part 1 built 1 November 2026, version 0.170.0, the roadmap entry of that day; part 2 built 2 November 2026, versions 0.172.0 and 0.173.0, the two roadmap entries of that day; part 3 built 4 November 2026, version 0.175.0, the roadmap entry of that day on the archive: the dated entries up to that order in docs/roadmap-archive-1.md, the tool reading the archives for the heads, the lines a record points at and the proofs; the Should is the sentence of the Wrong, where "not stated" stood

### four status lines of this file stand as part of a thing that carries runs, against section C of the tool's header, which names no target free of runs since 20 October 2026 and which the tool does not check
- Wrong: four status lines of this file stand as part of a thing that carries runs, against section C of the tool's header, which the tool does not check
- Should: the tool rejects such a record, or the header names where such a line goes and why, and the four rows go there.
- Found: Six entries held against the code: lines corrected, defects recorded.
- Fix: `scripts/devloop-stock-take` "and not under(rec["file"], UNIT_TOPS):"
- Status: Built, never walked
- Note: found 23 October 2026 by the consistency audit of that date; recorded for the order after the audit, nothing built; the should on the status line; built 23 October 2026, version 0.157.0, the roadmap entry of 23 October 2026 on the catch-up after the audit of that day, the evidence moved onto the line of the fix; decided 4 November 2026, the roadmap entry of that date on the rejection of a record on a roadmap line: the block stays, its Should met in its second half; its first half, the tool rejecting a not-a-thing record on a line of docs/roadmap.md in no search set or on a line of an archive, is built by the order that builds the block on a thing Walked on the branch without a run the branch adds; built 5 November 2026, version 0.176.0, the roadmap entry of 5 November 2026 on the sorting into the milestones, decision (15): the tool rejects a not-a-thing record on a line of docs/roadmap.md that is in no search set and on a line of an archive, the first half of the Should, with cases in the self-test; the evidence moved onto the line of the rejection

### the three defect rows of the entry on the run under a no carry the version 0.165.0 in their notes since 31 October 2026
- Wrong: the three defect rows of the entry on the run under a no carry the version 0.165.0 in their notes since 31 October 2026.
- Should: not stated
- Found: Sixteen entries held, milestone 3 reached, the workflow steps run here.
- Fix: none
- Status: Recorded, not built
- Note: found 31 October 2026 by the audit after milestone 3, the roadmap entry of that date; said wrongly in a dated entry, the entry at docs/roadmap-archive-1.md line 41887, line 42273, said right in the entry of 31 October 2026 on its status line; version 0.168.0

### the entry on the audit after milestone 3 names setup-checks lines 1013 to 1015 for the sentence on a side that did not answer, where it stands on 1017 to 1019
- Wrong: the entry on the audit after milestone 3 names setup-checks lines 1017 to 1019 for the sentence on a side that did not answer.
- Should: not stated
- Found: Binding side decides in the setup skills, run-workflow tested on GitHub.
- Fix: none
- Status: Recorded, not built
- Note: found 31 October 2026 by the order on the follow-up after milestone 3, the roadmap entry of 31 October 2026 on the follow-up after milestone 3; mended in the document on the evidence line, recorded and not built, as a document reads; the sentence stands on 1017 to 1019 of skills/setup-checks/SKILL.md at 628d166 as at 8053282; version 0.169.0

### not every note the audit after milestone 3 changed says until when it read otherwise
- Wrong: not every note the audit after milestone 3 changed says until when it read otherwise.
- Should: not stated
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: none
- Status: Recorded, not built
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; said wrongly in a dated entry, said right on its status line here

### the self-test of scripts/devloop-run-workflow reads two of the three runner variables and never produces the shell that could not be started
- Wrong: the self-test of scripts/devloop-run-workflow reads two of the three runner variables and never produces the shell that could not be started.
- Should: not stated
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: none
- Status: Recorded, not built
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; said wrongly in a dated entry, said right on its status line here

### docs/plan.md names the entry on the aim by its head without the period the head ends on
- Wrong: `docs/plan.md` under "The aim" names the entry of `docs/roadmap-archive-1.md` on the aim as "The aim is idea to a running application; this gets to merged code", where its head ends on a period and `scripts/devloop-handover-checks` holds under `entry-heads` that a quote behind the word entry that opens as a head is that head whole
- Should: the place quotes the head whole, with the period it ends on
- Found: The checks before a handover hold the references between the documents
- Fix: none
- Status: Recorded, not built
- Note: found 24 November 2026 by the run of `scripts/devloop-handover-checks` with --all, the roadmap entry of that date on the references between the documents, which shows the place red under entry-heads; not mended on that branch: by (d) of 23 November 2026 under milestone 15 in `docs/plan.md` the breaks that stand are written as blocks, and mending them belongs to the statements of the documents at the end of this milestone; until then the run with --all shows the place red, and a branch that changes its paragraph is red on it

### docs/roadmap.md names the entry on the aim by its head without the period the head ends on
- Wrong: `docs/roadmap.md` under "Where these would attach", at `measure-runtime-effect`, names the entry of `docs/roadmap-archive-1.md` on the aim as "The aim is idea to a running application; this gets to merged code", where its head ends on a period and `scripts/devloop-handover-checks` holds under `entry-heads` that a quote behind the word entry that opens as a head is that head whole
- Should: the place quotes the head whole, with the period it ends on
- Found: The checks before a handover hold the references between the documents
- Fix: none
- Status: Recorded, not built
- Note: found 24 November 2026 by the run of `scripts/devloop-handover-checks` with --all, the roadmap entry of that date on the references between the documents, which shows the place red under entry-heads; not mended on that branch: by (d) of 23 November 2026 under milestone 15 in `docs/plan.md` the breaks that stand are written as blocks, and mending them belongs to the statements of the documents at the end of this milestone; until then the run with --all shows the place red, and a branch that changes its paragraph is red on it

### docs/plan.md names a line of two files outside the repository under milestone 12, where its head lets it name a line of an archive alone
- Wrong: `docs/plan.md` under milestone 12, in the decision of 16 November 2026 on a number given out again between two listings, names `bsd/sys/proc_internal.h` "line 767 of xnu-12377.121.6" and `include/linux/threads.h` "line 28 at v7.0.14", where its head says "A reference below names a file and a section, never a line" and takes out a line of an archive of the roadmap alone, which `scripts/devloop-handover-checks` holds under `plan-lines`
- Should: the sentence names each of the two files at its version and what it defines there, and no line
- Found: The checks before a handover hold the references between the documents
- Fix: none
- Status: Recorded, not built
- Note: found 24 November 2026 by the run of `scripts/devloop-handover-checks` with --all, the roadmap entry of that date on the references between the documents, which shows the two lines of the sentence red under plan-lines; what stands at the two lines of the two files was not read, the sentence itself giving the two values, 99999 and 32768; not mended on that branch: by (d) of 23 November 2026 under milestone 15 in `docs/plan.md` the breaks that stand are written as blocks, and mending them belongs to the statements of the documents at the end of this milestone; until then the run with --all shows the place red, and a branch that changes its paragraph is red on it

### no program holds that a branch was audited before its push or a milestone's area before its line Done on
- Wrong: `docs/skill-conventions.md` under "Before a push, the branch is audited" asks for the audit of every branch of an order before its push, in a session of Claude Code that did not build it, and for an audit of what a milestone covers before its line "Done on"; no program reads whether either stood, neither `scripts/devloop-handover-checks` nor `scripts/devloop-stock-take` nor a step of the workflow, so that an order written without the audit, or a line "Done on" added without it, passes every check
- Should: a program that runs on every pull request is red where the branch of an order that is not itself an audit was pushed without its audit, and where a branch adds a line "Done on" to a milestone without the audit of what the milestone covers
- Found: One entry held, three sentences mended, the audit put before the push
- Fix: none
- Status: Recorded, not built
- Note: written 24 November 2026 at the merge of the branch of the roadmap entry of that date on the audit put before the push, decided there; what an audit leaves on the branch for a program to read the rule does not say yet, and the order that builds this block decides it

### the handover checks that read the texts of the skills read each skill's SKILL.md alone, not the other files ending in .md of its directory
- Wrong: eleven checks of `scripts/devloop-handover-checks` read the skills through the files `skills/*/SKILL.md` alone, named at 25 places of the program, the scope and the command lines of each. Six of them read the text for what it tells a run, at 14 of those places: locked-skills, shared-copies, insert-lines, offers, handovers and second-statement. Five read what a SKILL.md alone carries, its frontmatter, its language block, its notice and its expansion, at the other 11: invocability, grant, language-block, notice and expansion. `scripts/devloop-stock-take` reads every file ending in .md of a skill directory as text of the skill, and the files that lie outside all eleven checks today are `skills/build-prototype/LOGIC.md` and `skills/build-prototype/UI.md`: a sentence there that offers the next stage, hands the user something to do, states the decision on the unattended finish a second time, names a locked skill, copies a shared text or carries an insert line is read by no check
- Should: every check of `scripts/devloop-handover-checks` that reads the texts of the skills reads every file ending in .md of a skill directory
- Found: #274
- Fix: none
- Status: Recorded, not built

## Without a milestone
