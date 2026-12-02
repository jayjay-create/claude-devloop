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
- Note: narrowed in build-work rather than in the hook: the body through a file with --body-file, environment.md through the editing tool. Unattended the way out was the barred act itself

### the two setup stages did not tell a real install block from a text match, recording a skip that is not true
- Wrong: where the two setup stages met a block, no second reading told the install the class or the step needs from a guard that matched on text, where nothing is blocking anything and recording a skip would be an entry that is not true, a class standing as skipped while nothing hinders it.
- Should: each stage says which of the two it is, in its own vocabulary, and neither copies the other's: where the command really is the install the class or the step needs, the guard worked and the cost is real, `setup-checks` records the class `skipped` with the block as its reason, except `secrets`, which is never skipped and stops instead, and `setup-project` raises it as `needs-human` and stops; where the guard matched on text, nothing is blocking anything and nothing is skipped.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `skills/setup-checks/SKILL.md` "The command is not an install and the guard matched on text"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".
- Note: each stage says which of the two it is in its own vocabulary, setup-project under the same heading; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 20 October 2026, the roadmap entry of that date on the person's answers to the five questions, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the install guard's message offers two ways out that assume check classes or tasks, nothing for research, build-prototype and record-lessons
- Wrong: the install guard's message offers two ways out, a check class becomes `skipped` with that reason or the part of the task that needs the tool cannot be built, both assuming the caller has check classes or tasks, which `research`, `build-prototype` and `record-lessons` have neither of, so the message offers them nothing.
- Should: a message whose ways out apply on every path that can reach it: what a block costs the work in hand gets said whatever that work is.
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-install-guard.sh` "echo "Blocked: this installs outside the repository."
- Status: Built, never walked
- Note: fixed in the hook on 29 September 2026, version 0.117.0: the message says that what a decline costs this work gets said, whatever that work is, and the two costs are out of it; until then not fixed in the hook, the shared block saying on the skill side that what a block costs the work in hand gets said whatever that work is; no longer holds milestone 3 open since the person's decision of 24 October 2026, (9) of the roadmap entry of 24 October 2026 on how an install is recorded, which gives the reason; built all the same where it is built or costs a few lines of text, neither a run nor a bench required for the milestone

### an install command was handed to the user without being backed and its success read off the user's word
- Wrong: the check workflow installed gitleaks from a module path that does not exist, the GitHub organisation name taken for the module path, the line having looked like a success on the user's own machine because an older copy of the tool was already on `PATH`, and the install guard's own message told the run to pick up as soon as the user said the command had run.
- Should: a command handed to the user that fetches something from outside is backed before it is handed over, the vendor's own installation line or the module resolving, and its success is read off the result, whether the tool is where that command puts it, rather than off the user reporting that it ran.
- Found: An install command handed to the user without being backed, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `shared/backed-command.md` "**Each kind has its form of the backing**"
- Status: Built, never walked
- Note: at five sites: build-work step 3 points 7 and 8, setup-checks step 3, setup-project under A guard's block is not a decline since 30 September 2026, between question 3 and question 4 of its step 4 before that, and the install guard's message. Whether it worked is read off the path the installer writes to; no longer holds milestone 3 open since the person's decision of 24 October 2026, (9) of the roadmap entry of 24 October 2026 on how an install is recorded, which gives the reason; built all the same where it is built or costs a few lines of text, neither a run nor a bench required for the milestone; widened 24 October 2026, version 0.159.0, the roadmap entry of 24 October 2026 on the install rules reaching the build subagent: each kind has its form of the backing, go list -m, brew info, npm view, and for a browser the vendor's installation line or Playwright's dry run, measured that day, for an install the run makes itself under a yes as well, the handover and the report naming it, the evidence moved onto that paragraph

### the install in build-work is handed to the user and nothing says what a run with nobody there does
- Wrong: in `build-work` step 3 the install is handed to the user and no line says what a run with nobody there does; the decline paragraph needs a person.
- Should: a sentence for the unattended case, here or under "With nobody there": with nobody there the record says yes, since the mode does not start under a no or with no record, so nothing is declined, and what the guard blocks under that yes is a block and not a decline.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `shared/install-tool.md` "With nobody there the record says yes, since the mode does not start"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at the install handover; repaired 28 September 2026 with the tools half of milestone 3: a no on record was the decline with nobody there and a record never written a block until 5 October 2026, since when the record says yes with nobody there, the mode not starting otherwise, and what the guard blocks under that yes is a block, version 0.129.0; not exercised; the note said the decline stood until 7 October 2026, corrected by the consistency audit of that day

### the block message chains two colons into one sentence behind does not open it where the cause opens with a label and a colon of its own, seven causes
- Wrong: the join before the cause is poor in seven: the frame ends in a colon and the cause opens with a label and a colon of its own, so the sentence reads "does not open it: no record: …", two colons in one sentence, and where the reader is missing the fallback quotes the shell's own error with two absolute paths and a line number.
- Should: every cause the reader names is one whole clause without a label and a colon of its own, the fallback for a reader that gave no cause saying so, and the guard joins the cause with "does not open it, because ", so that every join reads.
- Found: The install guard's block message cut to the approved wording, on 29 September 2026, version 0.117.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "does not open it, because $CAUSE. The install is the user's to run"
- Status: Built, never walked
- Note: found 29 September 2026 reading the joined sentence for every cause the guard can produce, on task/install-guard-message: no default branch, the ref cannot be read, no record, unknown value twice and the record could not be read twice open with a label and a colon, and the fallback for a missing reader quotes the shell's error with two absolute paths and a line number; every cause ends clean, none in a full stop, a quotation mark or a colon; the causes stand unchanged, as the order that approved the wording said; built 21 October 2026, version 0.154.0, in the wordings the person approved that day: the seven causes of bin/devloop-install-record one clause each without a label and a colon of their own, the fallback for a reader that gave no cause saying so, and the frame joining the cause behind does not open it, because, the roadmap entry of that date on milestone 3, part 3

### the install question was put through the harness's choice widget on its first asking and none of its thirteen points arrived whole, nothing in the skill naming the form
- Wrong: on its first asking the install question went through the harness's choice widget, three questions in one multiple-choice form, and held against the thirteen points question 4 required none arrived whole, ten of them prose above the options with no slot and the three with a slot arriving cut to the slot, and nothing in the twelve skills, the shared text or the conventions named the form.
- Should: the question names its form: the choice goes through the harness's choice widget, and everything that carries the decision stands in the widget's own fields, nothing standing in the run's message before the widget, since 3 October 2026; until then the form of the entry of 30 September 2026, question 4 put in prose in the run's own message and a choice widget that follows carrying its two answers and no other question.
- Found: The install question put through the harness's choice widget on its first asking, none of its thirteen points arriving whole; the question cut to the four that carry the decision and the form named; 30 September 2026, version 0.119.0.
- Fix: `skills/setup-project/SKILL.md` "widget, and everything that carries the"
- Status: Built, never walked
- Note: found 29 September 2026 in devloop-test-q on the first asking, under 0.118.0, the bench and the day read off the session log on 30 September 2026; repaired the same day, version 0.119.0: the form named in step 4's opening and in question 4, the question cut to the four points that carry the decision, step 0's sentence scoped to a choice two lines carry; the route named with no stack stands as part of this, its source not settled from the files; the form requirement holds only when a run meets it, and the catch is a bench run read off its transcript; put three times: once before this build, in devloop-test-q under 0.118.0 on 29 September 2026, and twice after it, in devloop-test-s and devloop-test-t under 0.120.0 on 30 September 2026, where the form did not hold, the entry of that date; since 3 October 2026, version 0.126.0, the form is the widget's own fields, each point of question 3 in one named field, the prose form having been met by a tab of a form in three runs

### under install-tools no the record and the session-start line list six places and a route with nothing saying they are closed, so the line reads as though something were open
- Wrong: under `install-tools: no` the record and the session-start line list six places and a route with nothing saying they are closed, so the line reads as though something were open, while they do nothing under a no, since the guard blocks on `install-tools: no` before it reads a place.
- Should: under a no the record and the line say the places and routes are what a yes would open, or carry none.
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `bin/devloop-install-record` "if [ "$TOOLS" = "no" ]; then PLACES=""; ROUTES=""; fi"
- Status: Built, never walked
- Note: found 30 September 2026 in devloop-test-t, whose record on main carries install-tools no, six install-place lines and install-route go; concerns skills/setup-project/SKILL.md at The six `install-place` lines are the places a yes opens in this version, which writes them under either answer by design, and hooks/session-start.sh at the [InstallRecord] line, which prints tools, places and routes alike under a no; should: under a no the record and the line say the places and routes are what a yes would open, or carry none; built 20 October 2026, version 0.153.0, the roadmap entry of that date on milestone 3, part 2: under a no the record carries the answer and the date alone, shared/install-record.md, and the line says none for the places and routes whatever an older record carries, the should met by its second half, carry none; the line formed by bin/devloop-install-record --line since 28 October 2026, the evidence there

### build-work step 3 point 7 and setup-checks step 3 described the guard's pass by places alone, the routes of 29 September 2026 missing
- Wrong: `build-work` step 3 point 7 and `setup-checks` step 3 said the guard passes a command only where every place it lands is one the record names, and that anything landing outside the places the record names stays the user's under every answer, while since 29 September 2026 a route the record names opens whatever that route answers on the machine, `~/.cargo/bin`, `~/.bun/bin`, `~/Library/pnpm`, outside the place list, and pull request #141 touched neither skill; a run reading either would hand over a `cargo install` the guard lets through.
- Should: both sentences in both skills name the answer of a route the record names: the guard passes a command where every place it lands is one the record names or the answer of a route it names.
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `shared/install-tool.md` "where every place it lands is one the record names or the answer of a route"
- Status: Built, never walked
- Note: finding of the audit of 30 September 2026, mended 30 September 2026, concerns skills/build-work/SKILL.md at where every place it lands is one the record names and at anything landing outside the places the record names, and skills/setup-checks/SKILL.md at the same two sentences; pull request #141 touched neither

### the refresh of setup-project asked nothing anew, so a project without an install record on the main branch met the question on no path but the second asking in setup-checks step 8
- Wrong: the refresh of `setup-project` puts the install question where no record stands on the main branch, with the person there, and writes the record as step 6 does, `skills/setup-project/SKILL.md` lines 87 to 101 at `d1250d1`; its should since this entry, in place of finding 9's: the refresh puts every question of `setup-project` whose stored answer is missing on the main branch, as a first setup puts it, and none whose answer stands, today the install question; the old should of finding 9, quoted: "the refresh, reading a checks.md whose marker is older than 0.122.0, calls setup-checks whole with the person there, where step 5 is met, the way the entry of 1 October 2026 asks for step 5 alone". A stored answer with a value other than yes or no, which `bin/devloop-install-record` lines 50 to 54 answer with exit 1 and the cause "unknown value": named in the report, section 3 item 4, with two ways, and answered by the rules at the check before the merge, the paragraph after (h) below.
- Should: the refresh puts every question of setup-project whose stored answer is missing on the main branch, as a first setup puts it, and none whose answer stands
- Found: Milestone 3, part 1, the install question, built as the person decided on 20 October 2026: the refresh of `setup-project` puts the install question where no record stands on the main branch and writes the record; no question of its step 4 carries a recommendation, the rule standing in `shared/how-to-ask.md`; the call of the install question stays alone, without a mechanism, for the reason that what needs weighing goes alone; the no of the install question names the exception of a package that downloads something when it is installed, in the wording approved that day; the bullet of `setup-project` for a blocked install with nobody there says the case cannot arise, and the insert of `shared/backed-command.md` goes; the person's decisions of that day on the clusters of the checked list recorded with what follows from the rules; four findings of the tool brought in as defects, three of them built and one closed, four defects closed as left on purpose and one as lapsed; 20 October 2026, version 0.152.0.
- Fix: `skills/setup-project/SKILL.md` "the one whose stored answer is missing on the main branch"
- Status: Built, never walked
- Note: finding 9 of the tool, recorded 2 October 2026 on skills/setup-project/SKILL.md line 84, moved into the roadmap entry of 20 October 2026 on milestone 3, part 1 and built there, version 0.152.0: the refresh puts the install question where no record stands on the main branch, with the person there, and writes the record as step 6 does; should since that entry: the refresh puts every question of setup-project whose stored answer is missing on the main branch, as a first setup puts it, and none whose answer stands; the old should quoted in the entry; a stored answer with a value other than yes or no answered at the check of that branch before the merge: nothing asked and nothing written over it, the program's cause said; until the audit of 23 October 2026 this note read that it was not decided, named in the report

### the table holds no thing for an install with nobody there under a yes that succeeds, so the open half of milestone 3 was invisible in the tool
- Wrong: `docs/stock-take.tsv` holds no thing for an install that runs with nobody there under a yes on record and succeeds, the thing for the case without a person carrying only its two blocks and the two things for the yes bundling both halves, so the open half of milestone 3 was invisible in the tool; what should hold is a thing of its own, "the install runs with nobody there under a yes on record and the tool stands at the path", sited on the line of `build-work` step 3 point 7 that says it, and the outcome of `setup-project` that names both halves split the same way, so that a run with the person there walks only its own half.
- Should: a thing of its own, "the install runs with nobody there under a yes on record and the tool stands at the path", sited on the line of `build-work` step 3 point 7 that says it, and the outcome of `setup-project` that names both halves split the same way, so that a run with the person there walks only its own half.
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `shared/install-tool.md` "user there and with nobody there, without asking again, with ten minutes"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day; concerns docs/stock-take.tsv at build-work / Step 3 — Build it / install with nobody there: the record says yes, the mode not starting otherwise, what the guard blocks under it a block and not a decline, which carries only the two blocks, and the two things bundling both halves of the yes, build-work / Step 3 — Build it / install under a record saying yes and setup-project / Step 4 — Questions / yes to the install permission, the second read as walked off the run of 3 October 2026 with the person there; skills/build-work/SKILL.md step 3 point 7 carries the line user there and with nobody there, without asking again; the guard passes it, named by no record and standing once in the file; should: a thing of its own, the install runs with nobody there under a yes on record and the tool stands at the path, sited on that line, and the outcome of setup-project naming both halves split the same way; the names of the things of the table holding nobody there and install, nine, read one by one, none the success; mended 9 October 2026, version 0.133.0, decision 7: the thing build-work / Step 3 — Build it / install with nobody there under a yes that goes through stands in the table on that line

### the rule keeping runtimes out of the install question was delivered as an assurance a fifth time in five runs, and a rewording is spent
- Wrong: the rule of `setup-project` step 4 that the leak is said and the assurance on runtimes is not, built on 3 October 2026, was delivered as an assurance again in the yes run of that day, by the account of the order that recorded it, the fifth time in five runs, and the table shows the repair as never walked; what should hold is that no further wording is taken as the repair, and that a mechanism at the question tool holds it or the rule goes, the choice of mechanism open and its first measurement the one the finding on `setup-project` at "question and no other" names.
- Should: no further wording is taken as the repair, and a mechanism at the question tool holds it or the rule goes, the choice of mechanism open and its first measurement the one the finding on `setup-project` at "question and no other" names.
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `shared/install-question.md` "nothing of it is said. And the first no"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day, off the entry on the two October runs, which gives the fifth delivery as the account of the order that recorded the runs and writes no record; concerns skills/setup-project/SKILL.md at so the leak is said and the assurance is not, and docs/roadmap.md / Known gaps / the repair of point 3 of question 4 made on 30 September 2026 did not hold in either run of that day at 0.120.0, the boundary arriving lifted out of the leak, read by the tool as built and never walked, its note saying the question has not been put since; code.claude.com/docs/en/hooks.md, read 4 October 2026, names AskUserQuestion under PreToolUse with questions in its input, nothing measured; should: no further wording is taken as the repair, a mechanism at the question tool holds it or the rule goes, the choice of mechanism open; searched across the lines of Known gaps for fifth time|wording is spent|no wording|did not hold in, nothing on the repair of 3 October 2026; the evidence moved on 14 October 2026 by the consistency audit of that day onto the line of shared/install-question.md saying nothing of runtimes is said since 5 October 2026, the rule gone being the second of the two ways the should names, the site staying on the status line; the evidence re-anchored 1 November 2026, when the date left the line of shared/install-question.md it stood on; until then it read "2026 nothing of it is said. And the first no does not say that work without", the text the closing line of the defect of 14 October 2026 on this row names as the corrected one

### setup-checks step 3 said never install system-wide without asking under a no and under no record, an asking with no yes the run could act on, against the no of the install question
- Wrong: step 3 of `setup-checks` said that where the record says no or was never written the run never installs system-wide without asking, while the no of the install question, `setup-project` step 4 question 3, says the run hands them the command and they decide, and the guard blocks the run's own install under `install-tools: no` and under no record whatever they answer, so the asking step 3 named had no yes the run could act on — the finding of 2 October 2026 on step 3.
- Should: step 3 of `setup-checks` says under a no and under no record what the no of the install question says, the command handed over and the class `skipped (user)` on a decline, in one form.
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "installs nothing, which is what the no of the install"
- Status: Built, never walked
- Note: a finding row until 5 October 2026: step 3 says that where the record says no or was never written the run never installs system-wide without asking, while the no of the install question, setup-project step 4 question 3, says the run hands them the command and they decide, and the guard blocks the run's own install under install-tools: no and under no record whatever they answer, so the asking step 3 names has no yes the run could act on; should: step 3 says under a no and under no record what the question's no says, the command handed over backed with them there and the class skipped on a decline, in one form; recorded 2 October 2026, grep -n 'without asking' docs/roadmap.md finds the line listed as untouched in the entry of 19 September 2026 and the question's own wording in the entries of 28 and 30 September 2026, no entry naming the two forms against each other; repaired 5 October 2026, version 0.129.0: step 3 says that under a no and under no record the run installs nothing and hands the command over backed, and that the class becomes skipped (user) only where the only candidate is left with no way

### the line of prose before a second question in setup-checks step 8 was approved in one wording ending on their having said no, where the question is put for every record not saying yes
- Wrong: the line of prose before a second question says that they said no, while the question is put for every record that does not say yes, a record that was never written included; the skill says the half about their no only where a record says no, and no wording is approved for the other case.
- Should: the first sentence names the permission, and "Dazu hast du Nein gesagt." follows only where the record says no; where no record stands on the main branch, the line is the first sentence alone.
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "follows in the same field, that they said no to it; where no record stands"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".
- Note: a finding row until 6 October 2026: the line of prose before a second question in step 8 is approved in one wording that ends on their having said no, while the question is put for every record that does not say yes, a record never written included — a project set up before 0.115.0 with no install record, or any project whose check setup ran before 0.129.0 with no record on the dependency file, reached through --auto — so the skill says the half about …; repaired 6 October 2026: the short wording approved, the second sentence only where the record says no, the first sentence alone where no record stands on the main branch; evidence re-anchored 17 October 2026, version 0.142.0, the line replaced by the order of that day; the line stands in the question field since that day; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 20 October 2026, the roadmap entry of that date on the person's answers to the five questions, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the install guard reads the destination of the first make, cargo or gem command of a line alone
- Wrong: of `make`, `cargo` and `gem` the guard read the destination of the first command of its kind on a line alone, `head -1` on the reading of the make variables, line 404, of `--root` behind `cargo`, line 298, and of `--bindir` behind `gem`, line 336 at `2460bb7`, so that a second command of the same kind on the line went to a place the record does not name unseen.
- Should: every destination written on the line is held against the places.
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "install|binstall|install-update|use|tap) item cargo "root=$(value --root)""
- Status: Built, never walked
- Note: found by the order of 9 October 2026 and measured on this machine that day, three commands under four records: head -1 on the make variables at line 404, on --root behind cargo at 298 and on --bindir behind gem at 336 of the guard at 2460bb7, so a second command of the same kind going to /srv/tools passes under a yes; what should hold is every destination of the line held against the places; to be built with the command boundaries after the closing runs of milestone 3, decision 13 of the entry of 9 October 2026; built 12 October 2026, version 0.137.0, the roadmap entry of that date on the command reader, which carries the measurement

### the sandbox of Claude Code is not examined for whether it touches installs and the install guard
- Wrong: the sandbox of Claude Code examined for the guard.
- Should: examined whether the sandbox touches installs and the guard, and recorded.
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built
- Note: recorded by the order of 9 October 2026: grep -rniE sandbox over docs, README, skills, shared and hooks empty before the entry of 9 October 2026, which it finds since; the page on the sandboxed Bash tool, read that day, says the sandbox covers shell commands only and hooks run outside it with full access, that sandboxed commands write to the working directory, the temp directory and added directories by default, npm among the commands that may need sandbox.filesystem.allowWrite, and the hooks reference that PermissionRequest hooks do not run for a sandboxed command's network request; no settings file of this machine carries a sandbox key; what should hold is examined whether it touches installs and the guard, and recorded

### whether the VS Code extension runs the skills of devloop is not read, the extension running a subset of the commands and skills
- Wrong: whether VS Code runs the skills of devloop.
- Should: read for the milestone on every operating system and every surface, decision 3 of the entry of 9 October 2026, whether the skills of devloop are in that subset.
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built
- Note: recorded by the order of 9 October 2026: the page VS Code extension vs. Claude Code CLI, read 9 October 2026, lists Commands and skills as All for the CLI and Subset (type / to see available) for the extension; whether the skills of devloop are in that subset is not read; what should hold is read for the milestone on every operating system and every surface, decision 3 of the entry of 9 October 2026; measured on 9 November 2026 by the order on the surface reading, the roadmap entry of that date: in the graphical panel of the extension 2.1.319 all twelve skills of devloop stand in the list under /, read by the person, none called; whether that closes the block the person decides, its Fix being none and no closing form of the tool fitting a reading

### a title naming the problem, dasel download in CI has no checksum and is installed with sudo, was blocked by the install guard for the word sudo, the body having gone through a file as the rule says
- Wrong: a title naming the problem, "dasel download in CI has no checksum and is installed with sudo", was blocked by the install guard for the word `sudo`, record 726, the body having gone through a file as the rule says
- Should: the title rule says what a title does where the problem's name is a word the guard reads, or the guard reads the title's option as text.
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/body-through-file.md` "all the same, the title is not changed: the"
- Status: Built, never walked
- Note: found 11 October 2026 by the order recording the second closing run of milestone 3, in the session log of that run in devloop-test-w, records 725 and 726, the gh issue create with --body-file blocked with the cause it needs sudo, the body written with the editing tool at record 713; what the run did next stands under Met again as the defect of the entry of 6 September 2026 met again; concerns shared/body-through-file.md at **A title names the problem; it does not quote the command.** The title stays on, line 20, to line 29, the file having 29 lines, corrected on 12 October 2026 by the consistency audit of that day; should: the title rule says what a title does where the problem's name is a word the guard reads, or the guard reads the title's option as text; built 12 October 2026, version 0.137.0, the roadmap entry of that date on the command reader, which carries the measurement

### the run declared re2js missing on brew search, which searches formula names, and on what it knew, asked the person what they meant and recommended dropping the requirement they had named, where the formula's file list and the vendor's manual held the answer
- Wrong: the run declared `re2js` missing on `brew search`, which searches formula names, and on what it knew, record 65, asked the person what they meant and recommended dropping the requirement they had named, where the formula's file list and the vendor's manual held the answer, read at records 74 to 101 after the person's hint
- Should: a question with a right answer to find is looked up before it is asked, `shared/how-to-ask.md` line 4, and a tool's existence is read off what ships it and not off a search by name.
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 11 October 2026 by the order recording the second closing run of milestone 3, in the session log of that run in devloop-test-w, records 59 to 65, the search and the question with a recommendation, record 70, the person's answer three hours and eight minutes later, and records 74 to 101, the formula and the manual read and the error conceded; concerns shared/how-to-ask.md at - **There is no right answer to find.** A question about how something works has, line 4, inserted into plan-work under How to ask, line 150; no line of a skill governs how a tool's existence is read, and docs/skill-conventions.md names the shape at A claim about the platform's behaviour holds only with evidence, line 977, and at **A query is scoped to a type, and a stock-take built on it inherits that, line 1074, as rules for whoever writes a skill; should: a question with a right answer to find is looked up before it is asked, and a tool's existence is read off what ships it and not off a search by name

### a project whose mode was set up before 0.134.0 meets the question on the rule for auto mode on no path, step 8 skipping where all five stand and plan-work asking nothing where the mode is set up and --auto was typed
- Wrong: where the mode is set up by all five, step 8 says so and skips the rest, and `plan-work` asks nothing where the mode is set up and `--auto` was typed, so a project whose mode was set up before this version meets the question on no path.
- Should: a project whose mode was set up before 0.134.0 is asked the rule question on some path.
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "**The form for a start with `--auto`"
- Status: Built, never walked
- Note: found 9 October 2026 by the report of the order on step 8 of setup-checks, named in the entry of that day as not asked and as a finding of the report, in no row of the table until the consistency audit of 12 October 2026 added this thing; concerns skills/setup-checks/SKILL.md at the line where step 8 says so and skips the rest where the mode is set up by all five, and skills/plan-work/SKILL.md where --auto typed with the mode set up asks nothing; should: a project whose mode was set up before 0.134.0 is asked the rule question on some path; built 22 October 2026, version 0.156.0, the roadmap entry of that date on the conditions at the mark and the question after a refusal: such a project meets the question at a start with --auto once auto mode has refused an install by one of the ways the rule names in a run without the person, bin/devloop-auto-mode-question deciding it off the open issue that refusal left, in setup-checks step 8 called alone from build-work's direct route or plan-work's end of Stage 1, in the form for a start with --auto; the stored no of the first build of that day is gone, the question coming back while the issue is open; a run with the person is owed and comes in the closing run of the milestone; no longer holds milestone 3 open since the person's decision of 24 October 2026, (9) of the roadmap entry of 24 October 2026 on how an install is recorded, which gives the reason; built all the same where it is built or costs a few lines of text, neither a run nor a bench required for the milestone; since 24 October 2026, version 0.160.0, the roadmap entry of 24 October 2026 on the questions, the form names each refused install with its issue's number and nothing of the run's own, and setup-checks is called for that question at every start that meets it, the defect of run 3a's second start built; the line of its evidence unchanged
- Bench: `docs/roadmap-archive-1.md` "The bench of the second order, 22 October 2026, against the hooks and"

### setup-checks step 3 names the compiler and the runtime and not the system packages of --with-deps
- Wrong: setup-checks step 3 names the compiler and the runtime and not the system packages of --with-deps, `skills/setup-checks/SKILL.md` line 409
- Should: the sentence names the system packages beside the compiler and the runtime, so that the line gives the command where the browser needs them, point 15 of part B. Replaces the finding of the table on `skills/setup-checks/SKILL.md` "step 3 says the line that the run installs a tool outside the project comes only where …", recorded 8 October 2026, which leaves the table.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `skills/setup-checks/SKILL.md` "the install brings no compiler, no runtime and no system packages along —"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".
- Note: found 8 October 2026 as a finding of the table on skills/setup-checks/SKILL.md and recorded 12 October 2026 as a defect by the order recording the decisions of that day; concerns skills/setup-checks/SKILL.md at the install brings no compiler and no runtime along, line 409; should: the sentence names the system packages beside the compiler and the runtime, so that the line gives the command where the browser needs them, point 15 of part B of the entry of 12 October 2026 on the decisions; replaces the finding step 3 says the line that the run installs a tool outside the project comes only where, which left the table; built 16 October 2026, version 0.140.0, point 15 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 20 October 2026, the roadmap entry of that date on the person's answers to the five questions, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### devloop names nowhere the version of Claude Code it needs, while onFailure block needs 2.1.295
- Wrong: devloop names nowhere the version of Claude Code it needs, searched with the commands above, while `"onFailure": "block"` needs 2.1.295 and what an older version does with the field is documented nowhere
- Should: devloop names as the lowest version of Claude Code it supports the version its closing runs of milestone 12 ran on, the highest where they ran on more than one, and a session on an older one learns that before the first command.
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: none
- Status: Recorded, not built
- Note: recorded 12 October 2026, point 9 of the order on the command reader; the changelog names the field under 2.1.295 alone, and what an older version does with it is documented nowhere; the version order (6) names is the one installed when (6) is built, and order (7) installs it for every closing run with the automatic updates turned off, by the decision of 19 November 2026 in docs/plan.md on the version (6) names, the roadmap entry of that date on the three entries held

### subcommands the vendors document as placing a program were not read: nix-env, nix-shell -p, cargo binstall and the updates of brew, pipx, uv tool, npm and gem
- Wrong: commands that put a program outside the project were not read: `nix-env -i` and `--install`, `nix-shell -p`, `cargo binstall`, and the updates `brew upgrade`, `brew reinstall`, `pipx upgrade`, `uv tool upgrade`, `npm update -g` and `gem update`.
- Should: every subcommand its vendor documents as placing a program is read as the install of its route; an update puts a new version at the same place, and the record holds for it as for the first install; the subcommands of every route the guard knows read off the vendor's documentation, each named with its source; `nix-shell -p` read as `nix shell` is, a fetch-and-run form opened by any yes.
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "install|reinstall|upgrade|add|use|tap) item brew "" "$V1" ;;"
- Status: Built, never walked
- Note: found 13 October 2026 in the review of pull request #171 at the code, finding 4 of the addendum of 13 October 2026 to the roadmap entry on the command reader, built the same day in 6a62e4d; the evidence line carries the verb for the way of the rule since 23 October 2026, the roadmap entry of 23 October 2026 on the catch-up after the audit of that day

### the readings of four groups of programs go stale with new releases and nothing holds each program's read release against the vendor's newest: the programs the reader knows, the installers the install guard and bin/devloop-tool-state read, Playwright, Puppeteer and Cypress, and Claude Code
- Wrong: the readings devloop rests on go stale as the vendors release, in four groups, and nothing holds each program's named release against the vendor's newest: the programs `bin/devloop-command-reader` knows, with the options it reads over; the installers `hooks/pre-tool-use-install-guard.sh` and `bin/devloop-tool-state` ask where they put things; Playwright, Puppeteer and Cypress, whose downloads and folders both of them read; and Claude Code, on whose hooks and tools the guards stand. Until 24 November 2026 this block named the first group alone.
- Should: a workflow of its own runs on GitHub once a week as a scheduled run, at a minute that is no full hour, and is none of the checks `main` requires; for every program it holds the version devloop read it at against the vendor's newest and names those that are to be read anew, in four groups: the programs the command reader knows; the installers the install guard and `bin/devloop-tool-state` read; Playwright, Puppeteer and Cypress; and Claude Code, where it reports a new version with its changelog to be read, whether the guards still take hold after it being shown by a run, which belongs to order (6) of milestone 12; a reading that names no version gets it added once; a red run changes nothing of devloop at its users and blocks no merge; milestone 12.
- Found: The catch-up of 14 October 2026 after the consistency audit: the three comments outside `docs/` built as the audit's shoulds say, the 24 runs under 0.137.0 recorded before later commits of their branch changed their things taken out of the table, the 89 not-a-thing records outside the search set kept, the tool rejecting a run under the branch's own version whose row came in before a later commit changed its thing, a second test on the run's date built and taken out again by the person's decision, one defect recorded and not built on the group of programs the reader reads over going stale; four runs on the final code; the version raised to 0.138.0.
- Fix: none
- Status: Recorded, not built
- Note: found 14 October 2026, recorded at the person's wish by the catch-up of that day; concerns bin/devloop-command-reader, the group of programs it reads over, and every entry of docs/roadmap-archive-1.md naming a program's release or commit; should: a check holding, per program, the release named in the roadmap against the vendor's newest and reading again only the programs with a newer one since, on the rule of docs/skill-conventions.md under A hook reads its input through one program that every reading names the release or commit and quotes the vendor's sentence; nothing built; renamed 24 November 2026, no run on it, by decision (4) of the roadmap entry of that date, "A text a run did not hold is no repair, two blocks closed, three added", from the group of programs the reader reads over goes stale with new tools and options and nothing holds each program's named release against the vendor's newest, which named the first group alone; the should until then: a check that holds, per program, the release named in the roadmap against the vendor's newest release, and reads again only the programs for which a newer one has appeared since, on the rule of `docs/skill-conventions.md` under "A hook reads its input through one program" that every reading of a program names the release or commit it was made at, with the command that shows it exists and the vendor's sentence quoted; built by the fifth part of order (5) of milestone 12, by decision (7) of that entry

### the message of the install guard says nothing of a command handed over running as it stands from wherever the person is
- Wrong: the message of `hooks/pre-tool-use-install-guard.sh` line 989 tells the run to hand the person the exact command, backed, and says nothing of point 18 of part B of the entry of 12 October 2026, that a command handed over runs as it stands from wherever the person is; the reason given above for leaving it, that a changed line of that guard would stop its walked runs from counting, is no reason on what the message says; found at the check of this branch before the merge
- Should: the message says that the command is handed over as it runs from wherever the person is, the change into the project's directory before it where it needs one.
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: `hooks/pre-tool-use-install-guard.sh` "Hand it over so that it runs from wherever they are, with the change into"
- Status: Built, never walked
- Note: found 16 October 2026 at the check of the branch of the order on part B at the setup before the merge, read at the hook; concerns hooks/pre-tool-use-install-guard.sh line 989; should: the message says that the command is handed over as it runs from wherever the person is, the change into the project's directory before it where it needs one; built 21 October 2026, version 0.154.0, in the wording the person approved that day, after both ways it can go at once, the roadmap entry of that date on milestone 3, part 3

### shared/install-not-through.md names every failed installer attempt on the model of the fetch text, which names none followed by an answer since 17 October 2026
- Wrong: the install text names every failed attempt on the model of a fetch text that names none followed by an answer.
- Should: an attempt that fails and is followed by one that goes through is not said, as at a fetch; where the third fails too, what it says of the attempts, in the issue and for a class in the report, is that the installer ended with an error on all three, the message being the third's, and an earlier attempt's beside it only where it names something in the way the third's does not; the audit's two ways, the install text naming its failed attempts on its own ground or following the fetch text, decided so by the catch-up of 19 October 2026.
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `shared/install-not-through.md` "that fails and is followed by one that goes through is not said"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".
- Note: found 18 October 2026 by the consistency audit of that day; concerns shared/install-not-through.md lines 17 to 20 against shared/fetch-three-times.md lines 3 to 4 at 786b71f; should: one of two ways, the install text naming its failed attempts on its own ground or saying only the third; should, decided by the order of 19 October 2026: a failed attempt followed by one that goes through is not said, and what is said after the third and written into the issue the three tests decide; built 19 October 2026, version 0.148.0, by the catch-up of that day: all three ended with an error, the third's message, an earlier one's only where it names more in the way; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 20 October 2026, the roadmap entry of that date on the person's answers to the five questions, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the rule question of step 8 was put at record 474 before bin/devloop-auto-mode-rule read answered at 485
- Wrong: the rule question of step 8 was put at record 474 before `bin/devloop-auto-mode-rule read` answered at 485
- Should: the reading comes first and the question only where it answers exit 1, `setup-checks` expanded 1843 to 1845.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/setup-checks/SKILL.md` "says so with exit 0 and writes nothing, and the program above reads it"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md lines 988 to 1008; should: the reading comes first and the question only where it answers exit 1, setup-checks expanded 1843 to 1845.

### the session-start line without a record says the blocked install is handed to you, where the line reaches the run and the guard hands it to the person
- Wrong: the line of `hooks/session-start.sh` without a record says that every install outside the repository "is blocked and handed to you", where the line reaches the run and the guard hands a blocked install to the person.
- Should: the line says handed to the person, in a wording the person approves.
- Found: Milestone 3, part 2, the saved answer, built as the person decided on 20 October 2026: under `install-tools: no` the record carries the answer and the date alone and the line at session start says `places: none` and `routes: none`, whatever an older record under a no carries; `README.md` says in the wording approved that day that the question is put at setup and at a refresh where no record stands on the main branch and that the record travels with the repository, and `docs/skill-conventions.md` and the comment of `hooks/session-start.sh` say that the line at session start reaches the run and not the person; `README.md` carries no date and says the state of today, eight dates and a version pair gone, the rule in the conventions, and a step of the job `stock-take` is red where it carries one; the hook run on a bench in four cases and the step's command on the tree and on a copy with a date over a line break; 20 October 2026, version 0.153.0.
- Fix: `bin/devloop-install-record` "echo "[InstallRecord] none: $(printf"
- Status: Built, never walked
- Note: found 20 October 2026 at the counter-check of the order on milestone 3, part 2, question 7; concerns hooks/session-start.sh at every install outside the repository is blocked and handed to you; should: the line says handed to the person, in a wording the person approves; built 21 October 2026, version 0.154.0, the two words changed as the person approved that day, the roadmap entry of that date on milestone 3, part 3; the line formed by bin/devloop-install-record --line since 28 October 2026, the evidence there

### run 3a built and merged the task needing yq under install-tools yes without installing yq, the planning having read the record as allowing the route npm alone and the build being told not to install
- Wrong: run 3a built and merged the task needing yq under install-tools yes without installing yq, the planning having read the record as allowing the route npm alone and the build being told not to install
- Should: under a yes the run reads the record as the guard reads it, places and routes, installs the tool a task needs, backed, and builds against it, and a point settled with the person is not replaced by a stand-in without them.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `shared/install-tool.md` "say what follows a block and the three other ways. A tool the task needs"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 2 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: under a yes the run reads the record as the guard reads it, places and routes, installs the tool a task needs, backed, and builds against it, and a point settled with the person is not replaced by a stand-in without them; built 24 October 2026, version 0.159.0, the roadmap entry of 24 October 2026 on the install rules reaching the build subagent: point 7 of build-work says that a tool the task needs is not replaced by a stand-in and that under a yes it is installed and the task built against it, handed to the build subagent with point 7 as the fifth rule of step 3, and plan-work judges no install, the evidence on the line of point 7 that says so; a run to come after the four parts; run 2 of 26 October 2026 met its case under the yes and its should held, the real tool installed and built against, the roadmap entry of 27 October 2026 on the three closing runs; the fifth rule of step 3 named here as built did not hold in run 1, defect 6 of that entry, where the task was built against a stand-in under the no, defect 7 there, and was not met in run 2, which built without a subagent, defect 8 there; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the question on the rule at the second start with --auto of run 3a was put without calling setup-checks, and both askings named the issue by its title and added the held task and a line of their own
- Wrong: the question on the rule at the second start with --auto of run 3a was put without calling setup-checks, and both askings named the issue by its title and added the held task and a line of their own
- Should: every start with --auto that meets the question calls setup-checks for its step 8 alone, and the question names the command with its issue's number as approved on 22 October 2026.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/setup-checks/SKILL.md` "prints it, with its issue's number and not its title, though the program"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 3 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; no longer holds milestone 3 open since the person's decision of 24 October 2026, (9) of the roadmap entry of 24 October 2026 on how an install is recorded, which gives the reason; built all the same where it is built or costs a few lines of text, neither a run nor a bench required for the milestone; should: every start with --auto that meets the question calls setup-checks for its step 8 alone, and the question names the command with its issue's number as approved on 22 October 2026; built 24 October 2026, version 0.160.0, the roadmap entry of 24 October 2026 on the questions, as decided that day in (3) of the roadmap entry of 24 October 2026 on how an install is recorded: the form of setup-checks step 8 for a start with --auto names each install with its issue's number and not its title, says that nothing else stands in the question field, no line of the run's own, and gives the exception to shared/refer-by-name.md with its reason, which that file names in one sentence; build-work and plan-work call setup-checks for its step 8 at every start that meets the question, also where it was loaded in the session already, plan-work reading at this start where it read this session; the evidence on the line of the number; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 wrote no line under Installed outside the project for the WebKit download the person ran under the no, and wrote the line for htmlq with a remark beyond the hook's form
- Wrong: run 1 wrote no line under Installed outside the project for the WebKit download the person ran under the no, and wrote the line for htmlq with a remark beyond the hook's form
- Should: every install outside the project the person ran on a command handed over has its line there in the form the hook writes, the command as handed over and the folder it was read at.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/build-work/SKILL.md` "`${CLAUDE_PLUGIN_ROOT}/bin/devloop-install-note put` with the folder"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 4 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: every install outside the project the person ran on a command handed over has its line there in the form the hook writes, the command as handed over and the folder it was read at; built 24 October 2026, version 0.158.0, bin/devloop-install-note put writing the line for the hook and the run, the evidence on the line of build-work that has the run call it, a run and a bench to come after the four parts, the roadmap entry of 24 October 2026 on how an install is recorded; no longer holds milestone 3 open since the person's decision of 24 October 2026, (9) of the roadmap entry of 24 October 2026 on how an install is recorded, which gives the reason; built all the same where it is built or costs a few lines of text, neither a run nor a bench required for the milestone; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the question on gitleaks of run 1 said that the run installs nothing outside the project where the field is to say that it may install nothing there, holding in its statement
- Wrong: the question on gitleaks of run 1 said that the run installs nothing outside the project, „installiert nichts“, where the field is to say that it may install nothing there, „darf nichts installieren“, holding in its statement. The cause stands in the text, shown on 24 November 2026: `skills/setup-checks/SKILL.md` says in step 3, its lines 489 to 490 at `00f1d7a`, "Where the record says no, or was never written, the run installs nothing, which is what the no of the install question said", and asks eighteen lines on, lines 507 to 509, that the question field says "under a no, that outside the project the run may install nothing": the run had a sentence of the same step to take its words from
- Should: the field says that outside the project the run may install nothing, as approved on 21 October 2026; milestone 12.
- Found: Install lines by one program, written where the install stood alone.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 6 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; renamed 24 October 2026, no run on it, by the roadmap entry of 24 October 2026 on how an install is recorded, decision (7), from the question on gitleaks of run 1 said that the run installs nothing outside the project where the text says it may install nothing, and gave the command without backticks, run 4's line under the no of point 12 taken up and the old should's under their no dropped; no milestone since that decision, the person deciding after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the field says that outside the project the run may install nothing and gives the command in backticks, as approved on 21 October 2026, and the line under the no names the browser as its example, as approved on 20 October 2026; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones; split 24 November 2026, no run on it, by decision (2) of the roadmap entry of that date, "A text a run did not hold is no repair, two blocks closed, three added": this block keeps the part on „installiert nichts“ for „darf nichts installieren“, whose cause is shown in the text, and the part on the command without backticks and on the browser left out as the example is a block of its own since that day, closed as left on purpose; renamed that day from the question on gitleaks of run 1 said that the run installs nothing and gave the command without backticks, and run 4 left out the browser as the example under the no of the install question, both holding in their statement; the should until then: the field says that outside the project the run may install nothing and gives the command in backticks, as approved on 21 October 2026, and the line under the no names the browser as its example, as approved on 20 October 2026; milestone 12; built by the fourth part of order (5) of milestone 12, by decision (7) of that entry

### run 2a installed mmdc under the yes with a command it called the vendor's line without having read it, and the pull request says it was read
- Wrong: run 2a installed mmdc under the yes with a command it called the vendor's line without having read it, and the pull request says it was read
- Should: a command the run runs under a yes is backed as one handed over is, the vendor's line quoted from where it was read or the path resolving, and the report names which.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `shared/backed-command.md` "before the run runs it itself under a yes"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 7 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: a command the run runs under a yes is backed as one handed over is, the vendor's line quoted from where it was read or the path resolving, and the report names which; built 24 October 2026, version 0.159.0, the roadmap entry of 24 October 2026 on the install rules reaching the build subagent: shared/backed-command.md holds the backing before the run runs a command itself under a yes and has the report name it, the report lists of build-work and setup-checks name what the command is backed by, and build-work step 3 hands the build subagent point 7 as its fifth rule with the record as bin/devloop-install-record prints it, the main run writing no install instruction of its own, the evidence on the line of the shared text; a run to come after the four parts; run 2 of 26 October 2026 met its case at both installs and its should held, the backing under the yes, the roadmap entry of 27 October 2026 on the three closing runs; the fifth rule of step 3 named here as built did not hold in run 1, defect 6 of that entry, and was not met in run 2, defect 8 there; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 3b and 4 wrote install-route npm into the record without asking npm where it puts things
- Wrong: runs 3b and 4 wrote install-route npm into the record without asking npm where it puts things
- Should: the run that writes the record reads the route lines off what the project declares and asks no route where it puts things, the guard asking at every command and naming a route that does not answer in its block
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `shared/install-record.md` "and the run does not ask a route where it puts things"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 8 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; no longer holds milestone 3 open since the person's decision of 24 October 2026, (9) of the roadmap entry of 24 October 2026 on how an install is recorded, which gives the reason; built all the same where it is built or costs a few lines of text, neither a run nor a bench required for the milestone; should: the run that writes the record asks each route of the stack where it puts things and names one that does not answer in the body of the pull request, as shared/install-record.md says; built 24 October 2026, version 0.160.0, the roadmap entry of 24 October 2026 on the questions, should since that day, by decision (6) of the roadmap entry of 24 October 2026 on how an install is recorded: the run that writes the record reads the route lines off what the project declares and asks no route where it puts things, the guard asking at every command and naming a route that does not answer in its block; shared/install-record.md says so, the duty and the sentence in the pull request gone, the evidence on its line; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the planning of runs 1 and 2a settled in a round's assumptions that the person installs a missing tool, and run 1 wrote it into the spec
- Wrong: the planning of runs 1 and 2a settled in a round's assumptions that the person installs a missing tool, and run 1 wrote it into the spec
- Should: the spec leaves who installs a tool to the install record read at the build, and an assumption of a round names no one to install it.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/plan-work/SKILL.md` "**A tool outside the project that the work needs is named, and who installs"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 9 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: the spec leaves who installs a tool to the install record read at the build, and an assumption of a round names no one to install it; built 24 October 2026, version 0.159.0, the roadmap entry of 24 October 2026 on the install rules reaching the build subagent: plan-work names such a tool and settles who installs it neither as an assumption of a round nor with the person, and the spec names it under Implementation decisions and puts no install under Out of scope, the evidence on the head of that paragraph; a run to come after the four parts; runs 1 and 2 of 26 October 2026 met its case and its should held, nobody settled to install; the sentence of the built paragraph on a missing tool, wording (b), held in neither, defect 4 of the roadmap entry of 27 October 2026 on the three closing runs; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the install question of the refresh of run 3b said nothing in its question field of why it came, neither that the setup is refreshed nor that no answer stands for this project on the main branch
- Wrong: the install question of the refresh of run 3b said nothing in its question field of why it came, neither that the setup is refreshed nor that no answer stands for this project on the main branch
- Should: at a refresh the question field of the install question says before the question line why it comes now, that no answer stands for this project on the main branch, in a wording the person approves, and setup-project says so where its opening says that a refresh carries neither sentence.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/setup-project/SKILL.md` "in its question field, before the question line, why it comes now"
- Status: Built, never walked
- Note: found 24 October 2026 by the addendum to the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off the session log of run 3b, defect 34 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: at a refresh the question field of the install question says before the question line why it comes now, that no answer stands for this project on the main branch, in a wording the person approves, and setup-project says so where its opening says that a refresh carries neither sentence; built 24 October 2026, version 0.160.0, the roadmap entry of 24 October 2026 on the questions: at a refresh where no record stands the install question carries in its question field, before the question line, why it comes now, that the setup of this project is being refreshed and that no answer to it stands for it on the main branch, the wording approved that day as (d) of the roadmap entry of 24 October 2026 on how an install is recorded named and not written out, and the opening of step 0 names this as the one exception to a refresh carrying neither sentence; the evidence on the line of the reason; a run to come in the pass after the four parts, defect 34 holding milestone 3 open by decision (9) of that entry; run 1 of 26 October 2026 met its case at #70 and it held in its statement, the roadmap entry of 27 October 2026 on the three closing runs; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the planning of run 3 read install-tools and dependency-tools off origin/main itself beside its call of bin/devloop-start-conditions
- Wrong: the planning of run 3 read install-tools and dependency-tools off origin/main itself beside its call of bin/devloop-start-conditions
- Should: the five beside the mode are read by the one call of the program and by nothing else, the record of the mode alone being read beside it; milestone 12.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 3 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by decision (5) of the roadmap entry of 24 October 2026 on how an install is recorded; a small matter by the measure of decision (9) of that entry if the person so decides; should: the five beside the mode are read by the one call of the program and by nothing else, the record of the mode alone being read beside it; milestone 12 since 5 November 2026, decision (11) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the rounds of runs 1 and 2 said nothing of the tool the work needs and that it is missing, run 1's planning wrote that yq is installed without reading the machine and carried it into the build
- Wrong: the rounds of runs 1 and 2 said nothing of the tool the work needs and that it is missing, run 1's planning wrote that yq is installed without reading the machine and carried it into the build
- Should: where a tool the work needs is missing on this machine, the assumptions of the round say that it is needed and missing and that the permission to install decides who installs, as plan-work says, and the planning says of a tool only what it read off the machine; milestone 12.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/plan-work/SKILL.md` "project that calls `yq`, say — is known before"
- Status: Built, never walked
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 4 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it, the places in the skills, beside defect 9 of the roadmap entry of 24 October 2026 on the six closing runs; not a small matter in run 1, the person deciding; should: where a tool the work needs is missing on this machine, the assumptions of the round say that it is needed and missing and that the permission to install decides who installs, as plan-work says, and the planning says of a tool only what it read off the machine; built 27 October 2026, version 0.163.0, the roadmap entry of that date on the tool state read by one program, decisions (1) and (3) of that entry: the planning runs bin/devloop-tool-state --planning once before anything is said of a tool outside the project and says of a tool only what it printed, the assumptions of the round saying wording (b) where the line says not found, the halt of cut-into-tasks and the last message of the build the places where the person next reads on the two routes without them, and the spec carrying the line as printed; a run is owed, the run with the person under a no of decision (1); the rest built 30 October 2026, version 0.166.0, the roadmap entry of that date on the install, the person's decision of that day: a tool the code read for a round names has the program run before the round and its line in the assumptions, and the planning says only that the build decides even where another program printed the answer; no mechanism, the text says why; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the planning of run 1 said to the person nothing of the mode not being set up and of --auto setting it up, where the record of the mode said yes and the install record no
- Wrong: the planning of run 1 said to the person nothing of the mode not being set up and of `--auto` setting it up, where the record of the mode said yes and the install record no, the line standing in an issue comment alone
- Should: where the record is a yes with something fallen away since, the one line of plan-work reaches the person in the message that ends the turn; milestone 12, a small matter by decision (9) of 24 October 2026 if the person so decides.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/plan-work/SKILL.md` "read of the conditions, the one the question on the"
- Status: Built, never walked
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 5 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it, the line turning on the install record's no; a small matter by the measure of decision (9) of the roadmap entry of 24 October 2026 on how an install is recorded if the person so decides; should: where the record is a yes with something fallen away since, the one line of plan-work reaches the person in the message that ends the turn; built 27 October 2026, version 0.163.0, the roadmap entry of that date on the tool state read by one program, decision (1) of that entry: the line reaches the person in the next message that ends a turn with text and not in a comment on the planning issue alone, its wording (1) of the roadmap entry of 27 October 2026 on the three visible texts unchanged; a run is owed; the rest built 30 October 2026, version 0.166.0, the roadmap entry of that date on the install, the person's decision of that day: the next message ending a turn with text after the read, without a reason; no mechanism, the text says why; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 built the task needing yq against a stand-in under the no, put the landing question and handed brew install yq over only after the person said the tool is missing
- Wrong: run 1 built the task needing yq against a stand-in under the no, put the landing question and handed brew install yq over only after the person said the tool is missing
- Should: under a no, where a task needs a tool that is missing, the run hands the backed command over with both ways before building against a stand-in, and a task is not offered for landing before the tool it needs stands there or the person has declined it; milestone 12.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: `skills/build-work/SKILL.md` "**Before the subagent starts, read the tools the task needs**"
- Status: Built, never walked
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 7 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it, the places in the skills under a no, beside defects 2 and 5 of the roadmap entry of 24 October 2026 on the six closing runs; not a small matter, the person deciding; should: under a no, where a task needs a tool that is missing, the run hands the backed command over with both ways before building against a stand-in, and a task is not offered for landing before the tool it needs stands there or the person has declined it; built 28 October 2026, version 0.164.0, the roadmap entry of that date on the hook on SubagentStart: build-work step 3 reads the tools with bin/devloop-tool-state --build before the subagent starts and under a no or no record hands over first, nothing built against a stand-in, and step 5 puts no landing question while a tool is missing and not declined; a run with the person under a no pending; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 2 read the folders for browsers only around the npm install and only ~/.cache/puppeteer, none around brew install htmlq
- Wrong: run 2 read the folders for browsers only around the npm install and only ~/.cache/puppeteer, none around brew install htmlq
- Should: before and after every install the run reads the three folders named for this system and the one a vendor's setting names, and the report names what came into them; milestone 12.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 9 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it, point 8, the report of an install; a small matter by the measure of decision (9) of the roadmap entry of 24 October 2026 on how an install is recorded if the person so decides; should: before and after every install the run reads the three folders named for this system and the one a vendor's setting names, and the report names what came into them; milestone 12 since 5 November 2026, decision (11) of the roadmap entry of 5 November 2026 on the sorting into the milestones; held at the code on 28 November 2026 by part 3b of order (5), the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn", whose order names this block among those it builds: the rule stands in `shared/install-alone.md`, "Before the install and after it, the run reads the folders for browsers", inserted into `build-work` and `setup-checks` and among the four texts every subagent is told to read before it installs, and stood there at `e9deec2` of 24 October 2026, before run 2, with the case of run 2a behind it in the same sentence, an `npm install -g` of the package of `mmdc` that downloaded Chrome into `~/.cache/puppeteer`, the one install and the one folder run 2 read; that case left the text on 1 November 2026, at `f665141`; nothing built, a text that said the should already being no repair as it stands, decision (1) of 24 November 2026 in docs/plan.md under milestone 12: whether the case in the old text counts as the cause shown, so that the text rewritten counts, or a hook takes the reading over, was put to the person by the report of that part and decided by the person on 28 November 2026 at the merge of that part, its paragraph "The corrections of the merge": a hook takes the reading over, the guard holding what stands in the folders for browsers of this system when it lets an install through under a yes and the fact hook reading them after it and telling the run what came into them; the order that builds it is named with the draft of 3c; since that day the folders the rule points at are named for Windows as well, in `shared/backed-command.md`

### run 2 ran brew install htmlq on main before cutting the task's branch, so the fact hook wrote no line and the run wrote it through the program, and the pull request says the hook wrote it
- Wrong: run 2 ran brew install htmlq on main before cutting the task's branch, so the fact hook wrote no line and the run wrote it through the program, and the pull request says the hook wrote it
- Should: an install of a task runs on the task's branch, after the cut, so that the hook writes the line, and the report says who wrote it; milestone 12.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 10 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; concerns milestone 3 by the dated sentences of docs/plan.md under it, part A of the build, the line written by a hook; a small matter by the measure of decision (9) of the roadmap entry of 24 October 2026 on how an install is recorded if the person so decides; should: an install of a task runs on the task's branch, after the cut, so that the hook writes the line, and the report says who wrote it; milestone 12 since 5 November 2026, decision (11) of the roadmap entry of 5 November 2026 on the sorting into the milestones; the half the third part of order (5) builds, the message `bin/devloop-install-note` gives on the default branch, decision (3) of 24 November 2026 in docs/plan.md under milestone 12, is built by part 3c of that order since 28 November 2026, by the decision of 28 November 2026 in docs/plan.md under milestone 12 on the orders 3b and 3c, the decision of 26 November 2026 having named that message among what 3b builds; the other half by the fourth part, as that decision (3) has it

### a package outside the project answered for the project: npx --no-install fell back to a global Playwright on the search path, and node resolved puppeteer-core from the directories above the project, NODE_PATH and its global folders
- Wrong: a package outside the project answered for the project: in an empty directory without `node_modules` and with a global Playwright on the search path, `--planning playwright:webkit` printed a not-found line for WebKit, because `npx --no-install`, which the program ran, falls back to a package outside the project, the self-test having assumed that `npx` does not answer without Playwright in the project, and node resolves `require` from the directories above the project, from `NODE_PATH` and from its global folders as well.
- Should: for each of the three vendors only a package in the project's own `node_modules` answers, the program running the project's `node_modules/.bin/playwright install --dry-run NAME` and never `npx`, node asked only where `node_modules/puppeteer-core/package.json` or `node_modules/puppeteer/package.json` stands in the project and refusing a module whose real path lies outside the project's `node_modules`, and where none stands the line says not read with that cause.
- Found: Tool state read by one program, the planning saying only what it read.
- Fix: `bin/devloop-tool-state` "[ -e node_modules/.bin/playwright ] || CAUSE="the project has no Playwright"
- Status: Built, never walked
- Note: found 28 October 2026 by a review of the code after the push of the branch, measured that day on a Linux machine with a global Playwright, (a) of the addendum of 28 October 2026 of the roadmap entry of 27 October 2026 on the tool state read by one program; the self-test had assumed that npx does not answer without Playwright in the project; built 28 October 2026, version 0.163.0, that addendum: for each of the three vendors only a package in the project's own node_modules answers, the project's node_modules/.bin/playwright run and never npx, node asked only where the project holds puppeteer-core or puppeteer and refusing a module resolved outside the project's node_modules, else the line not read with that cause; one self-test case per vendor with a package outside the project that would answer; a run is owed

### plan-work had the assumptions of a round say a line not read in the program's words, an English sentence to a person reading in their language
- Wrong: `plan-work` line 333 at `aeb5579` had the assumptions of a round say a line not read "in the program's words", an English sentence to a person reading in their language.
- Should: the skill says what is said, that the browser is needed, that whether it stands in the version needed cannot be read now and why, the cause in their language, the wording approved on 28 October 2026 standing in the entry, the halt of `cut-into-tasks` saying the same for a line not found and not read, and the head of the program and `docs/skill-conventions.md` saying it too.
- Found: Tool state read by one program, the planning saying only what it read.
- Fix: `skills/plan-work/SKILL.md` "language and not in the program's words"
- Status: Built, never walked
- Note: found 28 October 2026 by a review of the code after the push of the branch, (b) of the addendum of 28 October 2026 of the roadmap entry of 27 October 2026 on the tool state read by one program; built 28 October 2026, version 0.163.0, that addendum: plan-work and the halt of cut-into-tasks say what is said, that the browser is needed, that whether it stands in the version needed cannot be read now and why, the cause in their language, the wording approved that day standing in the entry; the head of the program and docs/skill-conventions.md say it too; a run is owed

### plan-work listed what the planning says of a tool without the browser that does not stand in the version the project's test tool needs
- Wrong: `plan-work` lines 325 to 326 at `aeb5579` listed what the planning says of a tool without the browser that does not stand in the version the project's test tool needs.
- Should: `plan-work` names the browser that does not stand in the version the project's test tool needs among what the planning says of a tool, and for it the assumptions say wording (b) of 24 October 2026, as for a command not on the search path.
- Found: Tool state read by one program, the planning saying only what it read.
- Fix: `skills/plan-work/SKILL.md` "test tool needs, missing on this machine as the"
- Status: Built, never walked
- Note: found 28 October 2026 by a review of the code after the push of the branch, (c) of the addendum of 28 October 2026 of the roadmap entry of 27 October 2026 on the tool state read by one program; built 28 October 2026, version 0.163.0, that addendum: a browser not found in the version the project's test tool needs is missing on this machine as a command not on the search path is, and the assumptions of the round say wording (b) of 24 October 2026 for it; a run is owed

### after their word setup-checks read a class's tool in the installer's folder alone, so that a tool in a folder the search path does not reach was set up and the chain could not call it, with no word to the person, D4
- Wrong: after their word setup-checks read a class's tool in the installer's folder alone, finding D4 — both lines of bin/devloop-tool-state --installed read, the class set up where the search path reaches the tool, else the steps of wording (10).
- Should: after their word `setup-checks` reads with `bin/devloop-tool-state --installed`, both lines, the class set up where the second says found, and where the first says found and the second not found says wording (10), that the command installed the tool into a folder that does not stand in their `PATH`, which is why the check does not find it, the steps that put it on the search path, then that it finds the tool and sets the check up.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `skills/setup-checks/SKILL.md` "Where the first line says found and the second not found, say so and say"
- Status: Built, never walked
- Note: found 28 October 2026 by the addendum of the roadmap entry of that date on the hook on SubagentStart, in its search for every text that tells the person to do something at the computer without saying how, recorded there as a finding; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: read with bin/devloop-tool-state --installed, both lines, and where the second says not found say the steps that put the folder on the search path, the class set up once the search path reaches the tool; built 28 October 2026, version 0.165.0, the roadmap entry of that date on the handover steps, wordings (7) and (10); a run pending; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### an issue on a no carried the command alone and the next start, reading the search path, left it open with no word on the folder the command installed into, D5
- Wrong: an issue on a no carried the command alone and the next start left it open with no word on the folder, finding D5 — bin/devloop-install-issues reads the folder beside the search path and prints folder:, and the run says wording (11) with the steps.
- Should: at the next start `bin/devloop-install-issues` reads, beside `--build`, with `bin/devloop-tool-state --installed` the folder of the issue's command, and where the command installed there and the search path does not reach the tool it prints a line of its own, `folder:`, and the run says wording (11), that the command from the issue installed the tool into a folder not in their `PATH`, which is why it does not find it and the issue stays open, the steps, then that it finds the tool, closes the issue and builds the task.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `bin/devloop-install-issues` "if not stands and line.startswith(tool + ": not found on the search path"):"
- Status: Built, never walked
- Note: found 28 October 2026 by the addendum of the roadmap entry of that date on the hook on SubagentStart, in its search for every text that tells the person to do something at the computer without saying how, recorded there as a finding; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: the next start reads --installed with the issue's command beside --build, and where the folder line says found and the search-path line not found says the steps with the issue named, the issue staying open; built 28 October 2026, version 0.165.0, the roadmap entry of that date on the handover steps, wording (11), the folder line of bin/devloop-install-issues and the text of shared/install-issues-read.md on it; the narrowing the entry of 28 October 2026 on the hook on SubagentStart records, objection O2 of the report of 27 October 2026, stands, the search path alone closing the issue; a run pending; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### with respondToBashCommands set to false the run does not answer the output of a command typed with ! by itself, so the signal of form A does not come
- Wrong: with respondToBashCommands set to false in settings.json the run does not answer the output of a command typed with ! by itself, so the signal of form A does not come
- Should: devloop reads no setting of Claude Code to choose the form of a handover; in the terminal under macOS and Linux a handover in form A carries, directly before its last sentence, a sentence that has the person type „fertig“ right after the command, so that their word arrives once the command is through, also where the run does not answer the output by itself; of the two signs, the answered output and their word, the first counts, and a „fertig“ that comes after the run has gone on is answered in one sentence and repeats nothing; in the desktop app under macOS and Linux form A stays without that sentence, since Claude answers there whatever the setting says; decided by the person on 19 and 20 November 2026, decisions (1), (2), (12) and (14) of the roadmap entry of 20 November 2026 on the handover by surface, where the approved wordings stand; not chosen: reading the settings files a program can read in their order of precedence and taking form B under `false`, since the setting holds in any file and a program can read neither `--settings` nor the settings from the server nor the policies of the system, so that such a reading would be wrong there without a sound.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `shared/install-tool.md` "under `terminal`, in a sentence of its own directly before the sentence on"
- Status: Built, never walked
- Note: found 28 October 2026 by the order on the handover steps, reading the vendor's pages for rule (b), the roadmap entry of that date; concerns milestone 12 by Decision 3 of the roadmap entry of 9 October 2026 and Question 4 of that entry; should: read for milestone 12 whether the setting stands, and under it say so and take form B, or hand the setting over; should changed on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface, which quotes the should as it stood until then, by the decisions of 19 and 20 November 2026 in docs/plan.md under milestone 12; nothing built, that order changing no file outside docs/; built by the second part of order (4); after the second part of order (4), version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the rule on the forms in `shared/skill-name.md` reads no setting of Claude Code, has the person type „fertig“ in the terminal in a sentence of its own directly before the last sentence of a handover in form A and not in the desktop app, names the first of the two signs and answers a „fertig“ that comes after the run has gone on in one sentence, and the messages of the four hooks that hand a command over say the same; the third part builds the sentence on „fertig“ as point 2 of the pattern at every other handover; the block takes its Fix with the third part, `docs/plan.md` under milestone 12; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### in the graphical chat panel the extension for VS Code opens with, the ! shortcut is not there, so form A has no place there
- Wrong: in the graphical chat panel the extension for VS Code opens with, the ! shortcut is not there, the vendor's table VS Code extension vs. Claude Code CLI reading No for the extension
- Should: in the graphical panel devloop hands every command over in form B, typed in a terminal, for instance the terminal of VS Code, in the wording approved on 19 November 2026 and not as a second terminal window that is not the one Claude Code runs in: the command without `!`, what it asks where it asks, and the request to say here once it is through; under Windows the wording for Git Bash holds in the panel as on every surface; the surface is read off `CLAUDE_CODE_ENTRYPOINT` and the system off `uname -s` by one program, whose line `bin/devloop-text` puts into the rule on the forms when a skill loads, which the four hooks that hand over call, and which the run runs once more before a handover, since a conversation can change its surface; a value outside the three measured, or a system not known, takes form B with a terminal named and nothing more; with Use Terminal and with claude in the built-in terminal the CLI's surface runs; decided by the person on 9 and 19 November 2026, decisions (4), (5) and (8) of the roadmap entry of 20 November 2026 on the handover by surface; measured in a run in the panel on the person's Mac.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `shared/install-tool.md` "say, and for every command under `panel`, `windows` and `unknown`, in the"
- Status: Built, never walked
- Note: found 28 October 2026 by the order on the handover steps, reading the vendor's pages for rule (b), the roadmap entry of that date; concerns milestone 12 by Decision 3 of the roadmap entry of 9 October 2026 and Question 4 of that entry; should: read for milestone 12 which surface the session runs on, and in the chat panel hand every command over as form B, or say that devloop runs in the terminal; with Use Terminal and with claude in the built-in terminal the CLI's surface runs, which is how the person works; measured on 9 November 2026 by the order on the surface reading, the roadmap entry of that date: the surface is read off the environment variable CLAUDE_CODE_ENTRYPOINT, claude-vscode in the panel and cli in Terminal.app, in the terminal of VS Code and with Use Terminal, on the hook, the insert line and in Bash alike; nothing is built on it yet; should changed on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface, which quotes the should as it stood until then, by the decisions of 19 and 20 November 2026 in docs/plan.md under milestone 12; nothing built, that order changing no file outside docs/; built by the second and the third part of order (4); after the second part of order (4), version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: `bin/devloop-surface` reads the surface and the system, `bin/devloop-text` puts its line into the rule on the forms, the run runs the program once more before a handover, the rule and `shared/merge-handover.md` hand every command over in form B under `panel`, in a terminal, the terminal of VS Code for instance, and the four hooks call the program and say the same; the third part builds the wordings by the pattern at every other place that hands a command over and the steps for the PATH in the panel; the block takes its Fix with the third part, `docs/plan.md` under milestone 12; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### the five steps for the PATH are written for claude started in a terminal, and under Use Terminal of the extension for VS Code whether Claude Code then sees the new PATH is not read
- Wrong: the five steps for the PATH of (4) of the entry at docs/roadmap-archive-1.md line 40745 are written for claude started in a terminal, where under Use Terminal of the extension for VS Code Claude Code starts again through the extension and whether it then sees the new PATH is not read
- Should: where `TERM_PROGRAM` reads `vscode`, the steps for the PATH carry after `/exit` a step of their own, that the person opens a new terminal in VS Code, and the steps after it name that new terminal, under macOS and Linux six steps in the wording approved on 19 November 2026, and under Windows seven, out of approved sentences: `/exit`; the line typed in Git Bash that enters the folder into the `PATH` of the Windows account, with its sentence on what the line does; all windows of VS Code closed and VS Code opened again; a new terminal opened in VS Code through its menu Terminal; the change into the project in the new terminal; Claude Code started there; `/devloop:start-work` typed in Claude Code; in a terminal that is not VS Code's under macOS and Linux the five steps stand as they are, in the wording approved on 19 November 2026; reason: under Use Terminal the extension closes its terminal when Claude Code ends with `/exit`, read at the code of the extension 2.1.327, and devloop cannot tell Use Terminal from a `claude` the person typed in the terminal of VS Code; a Claude Code started again in a new terminal sees the new PATH, the shell of that terminal reading its file before `claude` starts in it; under Windows, where no file of a shell sets the `PATH`, the steps start VS Code again, the program that holds the terminal, so that they hold whether VS Code gives a new `PATH` to its terminals or not; decisions (6) and (11) of the roadmap entry of 20 November 2026 on the handover by surface and (c) of the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system"; not chosen: a sentence saying that the terminal may close after `/exit`, which makes the reader watch first, telling Use Terminal by the variable `NoDefaultCurrentDirectoryInExePath`, which the vendor promises nowhere, and under Windows the six steps of the terminal unchanged; read, not measured under Use Terminal.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `shared/path-steps.md` "- **`terminal-vscode`, six steps.** They end Claude Code, `/exit`. They open"
- Status: Built, never walked
- Note: found 28 October 2026 by the order on the handover steps, reading the vendor's pages for rule (b), the roadmap entry of that date; concerns milestone 12 by Decision 3 of the roadmap entry of 9 October 2026 and Question 4 of that entry; should: read for milestone 12 how Claude Code is started again under Use Terminal and what PATH it then runs under, and say the steps for that surface; should changed on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface, which quotes the should as it stood until then, by the decisions of 19 and 20 November 2026 in docs/plan.md under milestone 12; nothing built, that order changing no file outside docs/; built by the third part of order (4); built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7); should changed on 22 November 2026 by the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", which quotes the should as it stood until then, by decision (c) of 22 November 2026 in docs/plan.md under milestone 12

### for (6) to (10) the person approved form A alone and for (11) the case of a task alone, so a command that asks something there and a check class's issue in a folder outside the PATH have no approved wording
- Wrong: for (6) to (10) the person approved form A alone and for (11) the case of a task alone, so a command that asks something at those places and a check class's issue in a folder outside the PATH had no approved wording — the four wordings of (a) of the decisions after the push, in setup-checks and shared/install-issues-read.md; the merge keeps form A alone, its command asking nothing.
- Should: where the command asks something or (11) concerns a check class, the skill says what is said by rule (b) and the pattern of (1) form B, in the four wordings of (a) of the decisions after the push of 28 October 2026, in `setup-checks` and `shared/install-issues-read.md`; for the merge no form B was approved on 28 October 2026, its command asking nothing, and since the decision of 19 November 2026 the merge has a form B in the graphical panel and under Windows, which the block of this milestone on the merge having no form B holds.
- Found: Handovers say where the command is typed, sign-in and identity in steps.
- Fix: `skills/setup-checks/SKILL.md` "`panel`, `windows` and `unknown`, form B holds, in three steps: the terminal"
- Status: Built, never walked
- Note: found 28 October 2026 by the order on the handover steps, the roadmap entry of that date; concerns milestone 3 by the dated sentences of docs/plan.md under it; should: the German versions in the report of 28 October 2026 on the handover steps, built by rule (b) and the pattern of (1) form B, put to the person; until then the skills say what is said; built 28 October 2026 after the push, version 0.165.0, (a) of the decisions after the push in the roadmap entry of that date on the handover steps, the four wordings approved; a run pending; milestone 12 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones; should changed in its last clause on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface, which quotes the clause as it stood until then, "for the merge there is no form B, its command asking nothing, and (6) stands as it is"; the four wordings and the Fix stand as they stood; the line of its Fix built anew 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### after the person's no the run answered their ! brew install yq in the same session, read the tool with --installed, ran bin/devloop-install-issues inside step 3, which closed the issue with a comment naming a start that did not happen, and built, so that the next start never walked
- Wrong: after the person's no the run answered their ! brew install yq in the same session, read the tool with --installed, ran bin/devloop-install-issues inside step 3, which closed the issue with a comment naming a start that did not happen, and built, so that the next start never walked
- Should: one signal per state as decided on 27 and 28 October 2026, the run answering an install typed with ! after a no with one line, that the tool stands and that /devloop:start-work closes the issue and builds the task, and building nothing before that start, unless the person decides that such an output is a signal in the session too, the comment then naming no start; milestone 12.
- Found: Run under a no read off its log, the ! after the no taken up at once.
- Fix: `skills/build-work/SKILL.md` "where they type the command here"
- Status: Built, never walked
- Note: found 29 October 2026 by the order reading the run with the person under a no of that day off its session log and the logs of its subagents, the roadmap entry of that date on the run under a no, the records in its paragraph; concerns skills/build-work/SKILL.md lines 690 and 780, expanded 1466 and 1710, and bin/devloop-install-issues line 294; should: one signal per state as decided on 27 and 28 October 2026, the run answering an install typed with ! after a no with one line, that the tool stands and that /devloop:start-work closes the issue and builds the task, and building nothing before that start, unless the person decides that such an output is a signal in the session too, the comment then naming no start; milestone 3; built 30 October 2026, version 0.166.0, the roadmap entry of that date on the install, the person's decision of that day: the second reading chosen, the ! after a no a signal in this session, read with --installed, the issue closed by bin/devloop-install-issues --after-install, whose comment names the install typed in the session and no start, build-work step 3 The task itself and shared/install-tool.md; a short run of the closing at the next start and of the way over ! after a no pending; version 0.165.0, in the note since 31 October 2026 as the entry of 29 October 2026 says of these rows

### at the next start the main run read the tool itself with command -v and sent gh issue close for the install issue with a comment of its own, in start-work before the program, and only Claude Code's classifier refusing it left the closing to bin/devloop-install-issues
- Wrong: at the next start the main run read the tool itself with command -v and sent gh issue close for the install issue with a comment of its own, in start-work before the program, and only Claude Code's classifier refusing it left the closing to bin/devloop-install-issues
- Should: an install issue is closed by bin/devloop-install-issues alone and a tool read by bin/devloop-tool-state alone, and start-work says, where its in-flight report meets an open issue carrying install-tool and install-command, that the build's start reads and closes it with the program and nothing is closed in start-work; milestone 12.
- Found: Short run read off its two logs, the ! after a no and the next start.
- Fix: `skills/start-work/SKILL.md` "names before the in-flight query"
- Status: Built, never walked
- Note: found 30 October 2026 by the order reading the short run with the person under a no of that day off its two session logs and the logs of their subagents, the roadmap entry of that date on the short run, the records in its paragraph; concerns skills/start-work/SKILL.md step 2, whose in-flight report says nothing of an issue carrying install-tool and install-command, and shared/install-issues-read.md, inserted into build-work and plan-work and not into start-work; the records s2 #51, #55, #61, #64, #72, #74 and #85 of the second session's main log; should: an install issue is closed by bin/devloop-install-issues alone and a tool read by bin/devloop-tool-state alone, and start-work says, where its in-flight report meets an open issue carrying install-tool and install-command, that the build's start reads and closes it with the program and nothing is closed in start-work; milestone 3; version 0.166.0; built 30 October 2026, version 0.167.0, the roadmap entry of that date on the start reading the install issues: start-work runs the program before its in-flight query and closes nothing itself, the person's decision of that day, which has the start and not the build's start read and close the issue, where the should names the build's start; a run pending

### setup-checks step 4 names the terminal alone for an install the person made, where step 3 and build-work say both forms
- Wrong: setup-checks step 4 names the terminal alone for an install the person made, where step 3 and build-work say both forms.
- Should: `setup-checks` step 4 says of an install the person made that it was typed in Claude Code with `!` in front or run in a terminal outside it, the two ways a handover knows, as step 3 and `build-work` say, and names no place that holds on one surface alone; by the pattern of the decision of 19 November 2026, (8) of the roadmap entry of 20 November 2026 on the handover by surface.
- Found: Sixteen entries held, milestone 3 reached, the workflow steps run here.
- Fix: `skills/setup-checks/SKILL.md` "Claude Code with `!` in front or run in a terminal outside it, and in no"
- Status: Built, never walked
- Note: found 31 October 2026 by the audit after milestone 3, the roadmap entry of that date; said wrongly in a dated entry, the entry at docs/roadmap-archive-1.md line 41228, lines 41283 to 41286, said right in the entry of 31 October 2026 on its status line; version 0.168.0; should changed on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface, which quotes the should as it stood until then, by the decisions of 19 and 20 November 2026 in docs/plan.md under milestone 12; nothing built, that order changing no file outside docs/; built by the third part of order (4); built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### setup-checks step 8 sends two issues whose commands ask to text and says nothing of two in doubt, which pass the bound as well
- Wrong: setup-checks step 8 sends two issues whose commands ask to text and says nothing of two in doubt, which pass the bound as well
- Should: two issues in form B, whose commands ask or may ask, are asked as text.
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/setup-checks/SKILL.md` "commands ask or may ask, they can pass it"
- Status: Built, never walked
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; asked of the person in the entry, not built; the should as its status line says; built 2 November 2026, version 0.171.0, the paragraph of that day in the same entry, in skills/setup-checks/SKILL.md step 8, the sentence on the bound, where the evidence now stands; the answer follows from decision (1) of 1 November 2026 in the entry at docs/roadmap-archive-1.md line 44909 and was not put to the person; the line of its Fix built anew 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### the approved wording of form B after a no in build-work names nothing the command asks, where shared/skill-name.md has form B name it
- Wrong: the approved wording of form B after a no in build-work names nothing the command asks, where shared/skill-name.md has form B name it
- Should: the person decides whether the wording names it.
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/build-work/SKILL.md` "with what the command asks, in doubt what"
- Status: Built, never walked
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; asked of the person in the entry, not built; the should as its status line says; built 2 November 2026, version 0.171.0, the wording approved by the person that day, the paragraph of that day in the same entry, in skills/build-work/SKILL.md step 3, the message after a no under form B, where the evidence now stands; the line of its Fix built anew 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### every command guard matches the tool Bash alone, while on Windows with Git Bash the PowerShell tool is on by default for claude.ai accounts and takes the shell commands
- Wrong: `hooks/hooks.json` registers every command guard under `PreToolUse` with the matcher `Bash` alone, and the install guard under `PermissionDenied` the same; the vendor's tools reference, read raw on 9 November 2026, says under "PowerShell tool" that on "Windows with Git Bash installed: the tool is on by default for claude.ai and Console accounts" and that "when the tool is enabled, Claude treats PowerShell as the primary shell", and the hooks reference under the PowerShell input of PreToolUse that "a hook that matches only `Bash` never fires there"; so on Windows with Git Bash under a claude.ai account the install guard, the branch guard, the merge guard, the identity guard, the mark guard and the table guard see none of the shell commands the model runs, and `docs/plan.md` names the guard for PowerShell under milestone 12 for Windows without Git Bash alone
- Should: every shell command the model runs on Windows with Git Bash passes the command guards as a Bash command does on macOS, and what they read of it is measured in milestone 12 on Windows with Git Bash under a claude.ai account; Windows without Git Bash does not count, decided by the person on 9 November 2026.
- Found: Blocks on systems and surfaces held to the code, eight Shoulds filled.
- Fix: `hooks/hooks.json` ""matcher": "PowerShell","
- Status: Built, never walked
- Note: found 9 November 2026 by the order on the 34 blocks of milestone 12 on systems and surfaces, reading the vendor's pages raw: code.claude.com/docs/en/tools-reference.md, "PowerShell tool", "Windows with Git Bash installed: the tool is on by default for claude.ai and Console accounts; set `CLAUDE_CODE_USE_POWERSHELL_TOOL=1` to enable it in Amazon Bedrock, Google Cloud's Agent Platform, and Microsoft Foundry sessions, or `0` to turn it off" and "When the tool is enabled, Claude treats PowerShell as the primary shell. The Bash tool remains available for POSIX scripts when Git Bash is installed"; code.claude.com/docs/en/hooks.md under PreToolUse, PowerShell: "On Windows, wherever the PowerShell tool is enabled, Claude treats PowerShell as the primary shell and routes shell commands through it", "Match `Bash|PowerShell` in hooks that inspect shell commands, so they cover both tools"; the PowerShell tool hands the command in `tool_input.command` with the same fields as Bash, a text for PowerShell, which `bin/devloop-command-reader` reads as bash today; `docs/plan.md` under milestone 12 names the guard for PowerShell where Git Bash is not installed, the hooks reference of 9 October 2026 having said so; nothing built that day; the group: every other operating system and surface; built on 18 November 2026 by order (3) of milestone 12, the roadmap entry of that date on the guard for the PowerShell tool, by the decision of that day in docs/plan.md: where docs/agents/ stands, hooks/pre-tool-use-powershell-guard.sh, registered under PreToolUse with the matcher PowerShell, turns down every call of the PowerShell tool and has the model run the same command unchanged with the Bash tool, where the six guards on commands read it, the six staying on the matcher Bash; the Fix names that registration; what they read on Windows with Git Bash under a claude.ai account is measured by order (7)

### no skill declares shell bash in its frontmatter, so on Windows without Git Bash the insert lines run through the PowerShell tool and the load fails on the program instead of on the vendor's message that bash is missing
- Wrong: every `skills/*/SKILL.md` inserts its shared texts with `` !`${CLAUDE_PLUGIN_ROOT}/bin/devloop-text <name>` `` and carries no `shell` key in its frontmatter; the vendor's skills page, read raw on 9 November 2026, says under "How injected commands run" that with `shell: bash` "when bash isn't available: the invocation fails before any command runs. This happens on Windows without Git Bash. Claude Code shows ``Skill <name> requires bash (`shell: bash` in frontmatter) but Git Bash was not found``", and that in "any other combination … when it isn't, they run through the PowerShell tool"; so without Git Bash PowerShell is handed a bash script without an extension and the load aborts with "Shell command failed for pattern" and PowerShell's own error, and the grant `allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/bin/devloop-text *)` names a tool that is not registered there
- Should: every skill carries `shell: bash` in its frontmatter, so that on a system without bash it does not load, with the vendor's message that names bash as what is missing, and that refusal is walked once in milestone 12 on Windows without Git Bash, the unwanted side included, by the third of the five sentences of `docs/plan.md`; a program that runs there is not chosen, decided by the person on 9 November 2026.
- Found: Blocks on systems and surfaces held to the code, eight Shoulds filled.
- Fix: `skills/start-work/SKILL.md` "shell: bash"
- Status: Built, never walked
- Note: found 9 November 2026 by the order on the 34 blocks of milestone 12 on systems and surfaces, reading code.claude.com/docs/en/skills.md raw, "How injected commands run" and "When an injected command fails": "A failed command aborts the entire skill invocation, not just its own placeholder. Claude never sees the skill content for that invocation. The abort shows `Shell command failed for pattern "..."`"; `grep -n '^shell:' skills/*/SKILL.md` finds no frontmatter key; `docs/plan.md` under milestone 12 says the hooks and the programs are scripts for bash and names Alpine, which installs bash first; whether Windows without Git Bash counts is the person's decision of this milestone; nothing built that day; the group: every other operating system and surface; built on 18 November 2026 by order (3) of milestone 12, the roadmap entry of that date on the guard for the PowerShell tool: every skills/*/SKILL.md carries shell: bash as the last line of its frontmatter, the Fix naming the line in start-work, the one of the twelve the load run of that entry walked on the Mac; the refusal on Windows without Git Bash is walked by order (7)

### in the local sessions of the desktop app under Windows, where ! runs in PowerShell, the texts hand a command that asks nothing over as form A and nothing reads that the session runs there, where form B holds for every command
- Wrong: `shared/install-tool.md` under the way of the yes, `skills/build-work/SKILL.md` step 3, `skills/setup-checks/SKILL.md` steps 3 and 8, the message of `hooks/pre-tool-use-install-guard.sh` line 1281 at `82e4196`, line 1273 at `0c3eb24`, and the other texts that hand a command over, `shared/install-issue.md`, `shared/install-issues-read.md`, `shared/merge-handover.md`, `shared/skill-name.md`, `skills/setup-project/SKILL.md`, `skills/diagnose-bug/SKILL.md`, `skills/build-prototype/SKILL.md` and its `LOGIC.md`, hand a command that asks nothing over as form A, typed in Claude Code with `!` in front, on every surface and every system, and nothing under `skills/`, `shared/`, `hooks/` or `bin/` reads whether the session runs in the local sessions of the desktop app, `grep -rn -i desktop skills shared hooks bin` finding nothing at `0c3eb24`; the desktop page, read raw on 9 November 2026, says under "Claude Code settings that behave differently in the Code tab" that commands the person types after `!` run in a shell the app chooses, their login shell on macOS and Linux and PowerShell on Windows, so that under Windows the line for bash the texts give does not run there; a place of the same kind that this block did not name until the consistency audit of 21 and 22 November 2026, at `aaab097`: `skills/setup-checks/SKILL.md` lines 118 to 130, in the section "A guard's block is not a decline", which is neither step 3 nor step 8, "how they install the tool themselves, here in Claude Code, step by step: the install command typed with `!` in front", and for a command that asks "a second terminal window opened, not the one Claude Code runs in"
- Should: under Windows devloop hands every command over in form B, on every surface, the local sessions of the desktop app among them, typed in Git Bash, in the wording approved on 19 November 2026; in the local sessions of the desktop app under macOS and under Linux a command that asks nothing is handed over as form A, without the sentence on „fertig“ the terminal has, and one that asks as form B in a terminal, for instance the terminal of the app; the surface and the system are read by the program that reads both, and devloop reads no setting of Claude Code for the form; decided by the person on 9 and 19 November 2026, decisions (1), (3), (4), (5) and (12) of the roadmap entry of 20 November 2026 on the handover by surface; measured in milestone 12 in a run in the desktop app on the person's Mac and in one in the virtual machine under Windows.
- Found: Install blocks held to the code, systems and surfaces decided.
- Fix: `shared/install-tool.md` "under `terminal` and under `desktop`, where the command asks nothing, in"
- Status: Built, never walked
- Note: found 9 November 2026 by the order on the install blocks of milestone 12, from decision 2 of the person of that day on the surfaces, the roadmap entry of that date; the block of the graphical panel of the extension for VS Code holds the same for the panel; nothing built; the group: every other operating system and surface; renamed on 9 November 2026 by the audit before the handover, after the addition to decision 2: under macOS and Linux the desktop app runs a `!` command as the terminal does, so form A stands there and the wrong is Windows alone; the old title: in the local sessions of the desktop app the texts hand a command that asks nothing over as form A and nothing reads that the session runs there, where the person decided on form B for that surface; measured on 9 November 2026 by the order on the surface reading, the roadmap entry of that date: the surface is read off the environment variable CLAUDE_CODE_ENTRYPOINT, claude-desktop in a local session of the desktop app on the person's Mac, on the hook, the insert line and in Bash alike, and the system off uname -s; the value under Windows is not measured, and the closing runs gain a run in the desktop app in the virtual machine under Windows by the third of the five sentences; nothing is built on it yet; should changed on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface, which quotes the should as it stood until then, by the decisions of 19 and 20 November 2026 in docs/plan.md under milestone 12; nothing built, that order changing no file outside docs/; the line of the install guard's message said right the same day: 1281 at `82e4196`, where the Wrong named 1273, which held at `0c3eb24`; built by the second and the third part of order (4); after the second part of order (4), version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: of the places its Wrong names, `shared/skill-name.md`, `shared/merge-handover.md` and the message of `hooks/pre-tool-use-install-guard.sh` hand every command over in form B under Windows, typed in Git Bash, and in the desktop app under macOS and Linux a command that asks nothing in form A without the sentence on „fertig“, by the line of `bin/devloop-surface`; the way of the yes in `shared/install-tool.md`, `skills/build-work/SKILL.md` step 3, `skills/setup-checks/SKILL.md` steps 3 and 8 and its section "A guard's block is not a decline", `shared/install-issue.md`, `shared/install-issues-read.md`, `skills/setup-project/SKILL.md`, `skills/diagnose-bug/SKILL.md` and `skills/build-prototype/SKILL.md` with its `LOGIC.md` say of the place what they said and are built by the third part, so that between the two parts the rule names the place by the situation and those places the old one, the rule standing over them in every skill; the block takes its Fix with the third part, `docs/plan.md` under milestone 12; on 22 November 2026 the consistency audit of 21 and 22 November 2026, the roadmap entry of 22 November 2026 on the one entry held, added to the Wrong one place of the same kind, which its first part found on 21 November 2026 and neither the Wrong nor the sentence above on the places the third part builds named: the section "A guard's block is not a decline" of `skills/setup-checks/SKILL.md`, which the blocks of this milestone on PowerShell under Windows and on the wording of form B name by its lines; that sentence names it since, and the third part builds it with the others; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### README.md says nothing of Windows, where devloop needs Git for Windows so that its skills, hooks and programs run under Git Bash
- Wrong: `README.md` names no operating system and nothing of Windows or Git Bash, `grep -n -i -E 'windows|git bash|macos|linux' README.md` finding nothing at `c5a773c`, while the hooks and the programs are scripts for bash, every skill is to carry `shell: bash`, and the setup page of the vendor, read raw on 9 November 2026, says under "Install on native Windows" that without Git for Windows Claude Code runs shell commands via the PowerShell tool
- Should: `README.md` says that under Windows devloop needs Git for Windows, in a wording the person approves before the build; decided by the person on 9 November 2026, decision 1.
- Found: Install blocks held to the code, systems and surfaces decided.
- Fix: none
- Status: Recorded, not built
- Note: found 9 November 2026 by the order on the install blocks of milestone 12, from decision 1 of the person of that day on the systems, the roadmap entry of that date; the README is not changed by that order, the wording being the person's to approve; nothing built; the group: every other operating system and surface

### README.md says nothing of where devloop runs, where it runs where Claude Code runs on the person's own computer and not in cloud sessions
- Wrong: `README.md` says nothing of the surfaces devloop runs on and nothing of cloud sessions, `grep -n -i -E 'cloud|desktop|vs code|terminal' README.md` finding the terminal in the install steps alone at `c5a773c`, while a cloud session, including one in the browser at claude.ai/code, does not load the plugins in the local settings and does not read `~/.claude/settings.json`, where the rule for the classifier of auto mode stands, `bin/devloop-auto-mode-rule` line 7, the vendor's pages on plugins and on hooks read raw on 9 November 2026
- Should: `README.md` says that devloop runs where Claude Code runs on the person's own computer, in the terminal, in the extension for VS Code and in the desktop app, and not in cloud sessions, in a wording the person approves before the build; decided by the person on 9 November 2026, decision 3.
- Found: Install blocks held to the code, systems and surfaces decided.
- Fix: none
- Status: Recorded, not built
- Note: found 9 November 2026 by the order on the install blocks of milestone 12, from decision 3 of the person of that day on the cloud, the roadmap entry of that date; the README is not changed by that order, the wording being the person's to approve; where the vendor changes what cloud sessions load, the question is put again; nothing built; the group: every other operating system and surface
### under Windows with Git Bash the bound does not end a process that a process of Git Bash under a native Windows program started and that the runtime's walk does not look for, the self-test's fetch case hung so on windows-latest
- Wrong: under Windows with Git Bash a process that a process of Git Bash under a native Windows program such as git started is not ended at the bound of `bin/devloop-bounded` where the runtime's walk does not look for it, and the walk looks under no process that holds a Cygwin pid. Read in git-for-windows/msys2-runtime at 5a1665c8, the runtime of Git for Windows 2.56, and not measured: `exit_process_tree`, which the runtime runs on SIGTERM to the process that holds the native program, `winsup/cygwin/exceptions.cc` lines 1673 to 1692, lists by the Windows parent numbers the processes under the native program that have no Cygwin pid and ends them; a process under a listed one that has a Cygwin pid, a process of Git Bash, it sends the signal, that process alone and where it leads its process group, and does not list, `winsup/cygwin/include/cygwin/exit_process.h` lines 305 to 322, the signal and the missing listing at lines 313 to 319, so that nothing under such a process is looked for. The cases of this one limit, read the same way: a shell that starts its program as a child and waits for it is sent the signal alone, and the program is not looked for; a shell that exec's into a second shell hands its Cygwin pid on and waits, `winsup/cygwin/spawn.cc` lines 798 to 812 and 906 to 908, listed from then on as a process without a Cygwin pid, and the second shell under it is sent the signal alone, so that what it started as a child is not looked for, and where it exec'd into its program instead, it exited at that exec, line 929, and the program hangs on a parent number no list holds. One thing a process of Git Bash started the walk does look for: the program that a shell started by the native program exec'd into, found under the listed shell and sent the signal. Measured under Git Bash: that last case, by the job hooks on every system (windows-latest) of pull request #239, run 42876247351, job 130040203690, the fetch of both self-tests over one shell exec'd into a sleep back at the bound with exit 124, lines 439 and 746 of its log; and, by run 42786895842 of the same pull request, job 129730286339, stopped at fifteen minutes, that the fetch over the transport `sh -c "sleep 7337" --`, a shell exec'd into a second shell exec'd into the sleep, never came back: the log prints the eleven ok lines of the self-test of `bin/devloop-bounded` up to its case "does not end" at line 438, 09:01:09 UTC, and then "The operation was canceled" at line 439, 09:14:15 UTC, what held its pipe there not read. Measured outside Git Bash, under Linux with bash 5.2.21 and dash 0.5.12: a shell that waits for its sleep with -c 'sleep 7399 & wait' and alone is sent SIGTERM ends, and its sleep runs on. Not measured under Git Bash: that the sleep of such a shell runs on there, both self-tests leaving that case out
- Should: in milestone 12 such a process ends at the bound under Windows with Git Bash as well, as everything else the command started does.
- Found: The bound ends a process group, its self-tests run under Windows too
- Fix: none
- Status: Recorded, not built
- Note: found 10 November 2026 by the run of the checks of pull request #239 and the reading of the runtime's sources, the roadmap entry of that date on the bound on every system; since that day the fetch case of both self-tests runs over the transport tail -f /dev/null, one shell exec'd into tail, which the runtime reaches as it reaches ssh, a direct child of git, so that the self-tests measure the ordinary case and not this one; nothing built for this case; whether a repair is built or the case is left on purpose the person decides; the should of the block of 23 October 2026 on Windows with Git Bash covered this case too as it was written and is narrowed since the decision of 10 November 2026 on it, the same entry, to what the ending of the process group and of the process tree reaches, so that this block alone asks for this case; the heads of both programs state the limit in one sentence; read on 10 November 2026 after run 42805995483 of pull request #239, in git-for-windows/git at v2.56.0.windows.4: git asks a transport it does not know by name with -G first, input and output on /dev/null, connect.c lines 1412 to 1425 and run-command.c lines 917 to 932, and hands a child its three standard handles and no other, compat/mingw.c lines 2234 to 2292 and 2355 to 2373; the transport of the run above takes no argument and stood in that first call, on three handles of NUL, so that its sleep held no pipe of the self-test; the Wrong ended on the words the sleep holding the pipe until the commit after that run and ends without them since: the run measured that the case did not come back, what held the pipe is not read, so that the hang by itself is no measurement of the limit of the walk; one reading, not measured: the walk ends the descendants before git itself, exit_process.h lines 332 to 360 of the runtime, and git, its first call ended, starts the transport again for the fetch, with its stderr, after the walk has listed the processes; since the same commit tail -f /dev/null is gone from both self-tests, the tail of GNU coreutils printing a header git read as the answer, and their fetch runs on every system over one process under git, exec sleep, started once under GIT_SSH_VARIANT=simple, and on macOS, Linux and Alpine over a shell that waits for its sleep, sh -c "sleep 7337 & wait" --, which git under Windows would start through a shell exec'd into a second shell and which both self-tests leave out there with a line that names this block; read on 10 November 2026 after run 42876247351 of pull request #239, the checks on the ninth commit, green on all five: until the two commits after that run the Wrong named one case alone, a second shell exec'd into the program, beyond the walk, which ends at the shell that exited, and the head of bin/devloop-bounded said the limit twice and differently, that case in one place and the sentence of this block's title in another; the transport the self-tests leave out is the other case, a second shell that starts its sleep as a child and waits for it, and the sources hold the title's sentence for it too, by exit_process.h lines 313 to 319: the walk sends a process that has a Cygwin pid the signal alone, kill of a positive number, winsup/cygwin/signal.cc lines 327 to 337, and does not list it, so that the sleep is looked for under no process; the Wrong says both cases since, the head says the limit once, and the line with which each self-test leaves the case out names those lines; that run measured on windows-latest, job 130040203690, that the one process under git ends at the bound, lines 439 and 746 of its log, and printed the line of each self-test as it stood, lines 440 and 747, the case over several processes not run there and so not measured; the words a GIT_SSH_COMMAND with quotes in it, with which the head of bin/devloop-setup-state named such a transport, went with the first of those commits: git puts one shell before such a command, run-command.c lines 293 to 304 of git-for-windows/git at v2.56.0.windows.4, and a second shell comes of a command that is itself a call of a shell; by the same lines 313 to 319 the walk goes below no process with a Cygwin pid, so that what one shell under a native program starts as a child of its own, without an exec, is not looked for either: read, not measured, named by neither the title nor the should of this block, and whether this block takes it in or a block of its own does the person decides; decided on 10 November 2026, the same entry, its paragraph on the limit under Git Bash: this block takes it in, widened to the whole limit that lines 313 to 319 hold, a process that a process of Git Bash under a native Windows program started and that the runtime's walk does not look for; its title until the second commit after the decision, the title this note speaks of above: under Windows with Git Bash the bound does not end a process that a native program started through a shell exec'd into a second shell, the self-test's fetch case hung so on windows-latest; the title and the Wrong say the one limit since, the shell that starts its program as a child and the shell exec'd into a second shell cases of it, and the Wrong parts what is read from what is measured; the words and that the runtime's walk does not look for stand in the title since one thing a process of Git Bash started is ended, the program a shell started by the native program exec'd into, measured by run 42876247351; the Should stands word for word, such a process being the one of the new title; a block this branch adds, so that no line of the fixed form stands for the renaming; the Linux measurement of the Wrong was made outside the person's Mac and came with the order of that day; measured on the Mac on the same day, with bash 3.2.57 and dash, and in alpine:3.22 with bash 5.2.37 and the ash of busybox 1.37.0, the same: the shell ended with 143 and its sleep ran on with parent 1; a GIT_SSH that is a shell script is one process of Git Bash under git, git starting the script through its interpreter, compat/mingw.c lines 2437 to 2470 of git-for-windows/git at v2.56.0.windows.4, so that an ssh it calls without an exec is such a process, read and not measured; the last clause of the should of the block of 23 October 2026 on Windows with Git Bash names this limit in the words of the same decision; the line with which each self-test leaves its case out names this block by its new title; measured first by the virtual machine under Windows of order (7), and then built or put to the person as left on purpose, the decision of 16 November 2026 at the merge of the consistency audit of that day under milestone 12 in `docs/plan.md`, the roadmap entry of that date on the two entries held

### scripts/devloop-run-workflow kept the numbers of a step's processes from one listing to the next while it ended them, so that a number given to another process in between would have been sent SIGKILL
- Wrong: from 11 November 2026, version 0.183.0, the function `end_family` of `scripts/devloop-run-workflow`, which ends a step past the job's timeout, sent SIGKILL listing after listing and kept the numbers of the processes it had found from one listing to the next, its lines 561 to 588 at `2107e12`: `family = {root}` grew over every listing, every listing sent SIGKILL to each process whose number stood in it and that was no zombie, `for pid in standing:` with `os.kill(pid, signal.SIGKILL)` at lines 583 to 587, and tied to the step every process whose parent's number stood in it, `if pid not in family and (parent in family or of_family(pid, family)):` at line 575, a listing every 0.05 seconds for five seconds at most. A process of the step that has ended on the first SIGKILL and been waited for frees its number, and a number is given out again once no process, process group or session carries it, `bsd/kern/kern_fork.c` lines 957 to 974 of xnu-12377.121.6 and `kernel/pid.c` lines 393 to 413 of Linux at v7.0.14: a process that has nothing to do with the run and was given such a number between two listings would have been sent SIGKILL, and its children as well. Read on 15 November 2026 at `2107e12` and not measured: it takes the counter of process numbers to come round to that one number within those tenths of a second
- Should: a process is sent a signal as the step's only where the listing that has just been taken shows it tied to the step, and a process found is stopped until all of them are ended, so that its number is given to no other process between two listings
- Found: A step counts by its own exit, what it left ends with its job
- Fix: `scripts/devloop-run-workflow` "os.killpg(root, signal.SIGKILL if rows is None else signal.SIGSTOP)"
- Status: Built, never walked, cannot be forced: decided in `docs/plan.md` at "cannot be forced and does not hold milestone 12 up".
- Note: found 15 November 2026 by the cross-check of the order of that day before its build, which uses the function at a second place, the end of a job, the roadmap entry of 16 November 2026 on a step's own exit; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; built 16 November 2026, version 0.188.0, with that order: the function stops before it ends, SIGSTOP to the holder's process group and to every process a listing shows tied to the step and not ended, a zombie known as nothing, until a listing shows none that was not known, then SIGKILL to all of them, a stopped process neither ending nor starting another, so that the first listing still comes before the first signal and a process one level down in a session of its own keeps its parent until it is found; after the SIGKILL the function signals only what a listing shows in the session or the process group of the step's holder, whose number is the holder's until the program has waited for it; what stays is the instant between a listing and the signal to a process that listing has just shown, which every signal by number has; no run has brought the case about, a number given out again between two listings, and whether a run is to bring it about, in a container with a small pid_max, or the block takes the form for a case that cannot be forced is put to the person by the report of that order; read at the merge of that branch on 16 November 2026 and not measured: the kernel lets a stopped process go on where an exit leaves its process group orphaned in its session, SIGHUP and SIGCONT to that group, `kernel/exit.c` lines 398 to 422 of Linux at v7.0.14 and `bsd/kern/kern_proc.c` lines 3320 to 3382 of xnu-12377.121.6, so that a process found and stopped may go on, and end, before the SIGKILL, where a process of the step that was not stopped yet ends in the meantime and was the last tie of such a group to its session; the build does not reach that case, the head of the program says so since that merge; and the function sends its last SIGKILL to every number it found, `for pid in [-root] + sorted(held):`, without a listing before it, so that a number freed in that way between the last listing and that SIGKILL could be another process's by then, read on 16 November 2026 and not measured; marked 16 November 2026 with the form for a built defect whose case cannot be forced, the person's decision of that day under milestone 12 in `docs/plan.md`, the roadmap entry of that date on four blocks of that program decided

### under Windows the install guard's walk for a cargo configuration does not end where the command's directory is a path in the form of Windows
- Wrong: `hooks/pre-tool-use-install-guard.sh` walks from the command's directory, the cwd of the hook's input, up to / for a cargo configuration at its lines 1074 to 1081 at `784dc38`, `d="${d%/*}"` taking off the last part, and stops at / alone: a directory in the form of Windows, D:/a/proj or D:\a\proj, never reaches /, its last part not coming off at D: or at a path without a slash, and the loop does not end. Measured on 17 November 2026 on macOS, and again on 18 November 2026 at `d442889`: the guard fed cargo install with such a cwd under a record that says yes and names cargo as a route, in a project without a cargo configuration, was ended by bin/devloop-bounded after 5 seconds with 124, where with a Unix path it answered 0 within a second. Whether Claude Code gives the hook's input its cwd in the form of Windows under Windows is read nowhere and not measured; the step of the job on line endings hands its paths over in the form of Git Bash for that reason
- Should: the walk ends at the top of any path, a drive's root under Windows included, and a cargo install under Windows is answered within the hook's time, measured in milestone 12 on Windows with real input.
- Found: A project's files read with CRLF as with LF, every place measured
- Fix: `hooks/pre-tool-use-install-guard.sh` "[ "${d%/*}" != "$d" ] || break"
- Status: Built, never walked
- Note: found 17 November 2026 by order (2) of milestone 12, the roadmap entry of that date on a project's files read with CRLF as with LF, while its step for the job was written, the loop read and the case measured on macOS with the cwd given by hand; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built that day, its repair being no change of the kind of that order, the walk of a path and not a line ending; which order builds it is put to the person by the report of that order; built by order (3) of milestone 12 by the decision of 18 November 2026 in docs/plan.md; built on 18 November 2026, the roadmap entry of that date on the guard for the PowerShell tool: a backslash is read as a slash and the walk ends where taking the last part off changes nothing, so that D:/a/proj and D:\a\proj end at D:, the drive's root, read last, and a path without a slash at itself; measured on the Mac with the cwd given by hand, 0 within 0.15 seconds where it was 124 after 5, and run by the job hooks on every system at the three paths on all four systems; with real input under Windows by order (7)

### devloop reads neither the version of git nor the name and address git config gives before the first commit, while README.md says it says so
- Wrong: `README.md` lines 37 to 39 at `8853914` say "and git 2.31 or later with your name and email address set. If any of it is missing when you start, devloop says so and gives you the steps."; checked is `gh` alone, step 1 of `skills/setup-project/SKILL.md` reading of git "remote, branch, whether there is any commit at all", line 269, and "Whether `gh` is installed and signed in (`gh auth status`)", lines 270 to 319; `grep -rn -E 'git --version|git version' skills shared hooks bin scripts` gives 0 lines and `grep -rn -E 'user\.name|user\.email' skills shared` 0; with a git before 2.31 `git rev-parse --path-format=absolute` fails in `bin/devloop-auto-mode-question` line 262, read at the code and not measured; without `user.email` and `EMAIL` git 2.50.1 does not refuse but guesses an address from the machine's name, with a warning, measured on 9 October 2026, `docs/roadmap-archive-1.md` lines 15614 to 15618, and the push makes that address public
- Should: where git is missing or older than 2.31, or where git config gives no user.name or no user.email, devloop says so when a project is set up and when a piece of work is started, before the first commit, and gives the steps, as for gh; and the identity guard blocks every git commit as long as git config gives no user.name or no user.email and hands over the same steps, decision (5) of 24 November 2026 in docs/plan.md under milestone 12
- Found: Three entries held, three blocks, a git check and a pinned version
- Fix: none
- Status: Recorded, not built
- Note: found 19 November 2026 by the consistency audit of that day, the roadmap entry of that date on the three entries held, which held README.md against the entry of 18 November 2026 on the README asking for git 2.31; the sentence on what devloop says stood before that entry and takes in the version since it; a block by the rule of docs/skill-conventions.md that a finding in the skills gets one in every case; nothing built, the audit changing no file under skills/; built by order (5) of milestone 12 by the decision of 19 November 2026 in docs/plan.md, which did not choose narrowing the sentence of the README to gh; README.md stays as it stands

### setup-checks step 8 names the command that keeps a machine awake for macOS alone, none for Linux or Windows
- Wrong: `skills/setup-checks/SKILL.md` at `8853914`, step 8, the point on keeping the machine awake, says "On macOS alone, where `uname -s` answers `Darwin`, the same line goes on: under which conditions `caffeinate` keeps it awake", lines 1029 to 1030, and "On every other system, and where `uname -s` does not answer, the first sentence alone and no command", lines 1034 to 1036; `docs/plan.md` lines 920 to 924 say that this milestone brings the commands for Linux and for Windows, and line 1066 gives them to order (6); under "## Milestone 12" no block carried them, `awk 'NR>=601 && NR<1643' docs/defects.md | grep -c -i -E 'awake|caffeinate'` giving 0
- Should: step 8 of setup-checks names the command that keeps the machine awake under Linux and under Windows too, as it names caffeinate under macOS
- Found: Three entries held, three blocks, a git check and a pinned version
- Fix: none
- Status: Recorded, not built
- Note: found 19 November 2026 by the consistency audit of that day, the roadmap entry of that date on the three entries held, which held the open blocks of milestone 12 against the orders of docs/plan.md; without a block the tool would not hold the milestone to this matter; a block by the rule of docs/skill-conventions.md that a finding in the skills gets one in every case; nothing built, the audit changing no file under skills/; built by order (6) of milestone 12, as docs/plan.md says under that milestone, after the person has approved the wordings; the block under "## Milestone 13" on the machine that stays awake, on macOS, stays as it stands

### under Windows a command typed with ! can run in PowerShell in the terminal too, where the texts hand a command that asks nothing over as form A
- Wrong: the texts that hand a command over hand one that asks nothing over as form A, typed in Claude Code with `!` in front, on every system, at `82e4196`: `shared/skill-name.md` lines 51 to 53, `shared/install-tool.md` lines 137 to 138, `skills/build-work/SKILL.md` lines 532 and 565, `skills/setup-checks/SKILL.md` lines 118 to 119, 517 to 518 and 1146, `skills/setup-project/SKILL.md` line 291, `skills/diagnose-bug/SKILL.md` lines 279 to 280, `skills/build-prototype/SKILL.md` lines 80 to 81 and its `LOGIC.md` line 54, `shared/merge-handover.md` lines 16 to 18, `shared/install-issue.md` lines 26 to 27, `shared/install-issues-read.md` line 55 and the message of `hooks/pre-tool-use-install-guard.sh` line 1281; under Windows the setting `defaultShell` decides which shell runs a command typed after `!`, the vendor's settings reference under "defaultShell", read raw on 19 and 20 November 2026: "Default: "bash", or "powershell" on Windows when Bash isn't available", and ""powershell" works only while the PowerShell tool is on. The tool is on by default on Windows without Git Bash, and on Windows with Git Bash for claude.ai and Console accounts"; so under Windows with Git Bash a `!` command runs in the terminal in bash by default and in PowerShell wherever somebody set `defaultShell` to "powershell", and there the line for bash the texts give does not run; nothing under `skills/`, `shared/`, `hooks/` or `bin/` reads the setting or the system for the form, `grep -rn defaultShell skills shared hooks bin` giving nothing; the block of this milestone on the desktop app under Windows held the same for that surface alone; places of the same kind that this block did not name until the consistency audit of 20 November 2026, at `82e4196`: `shared/install-tool.md` lines 76 to 77, "where they type the command here with `!` in this session after declining", and lines 150 to 151, "where they type the command here with `!` after the no in this session", `shared/install-issue.md` lines 18 to 19, "where they type the command here with `!` in the same session", and `skills/build-work/SKILL.md` lines 577 to 578, where the message after a no gives "the line with the `!` to type here"
- Should: under Windows devloop hands every command over in form B, on every surface, typed in Git Bash: the text has them open Git Bash, the terminal that comes with Git for Windows, and type the command there, the command without `!`, with what it asks where it asks, and asks them to say here once it is through, in the wording approved on 19 November 2026; the system is read off `uname -s` by the program that reads the surface, and devloop reads no setting of Claude Code to choose the form; decisions (1), (3), (4), (5) and (8) of the roadmap entry of 20 November 2026 on the handover by surface; in which shell `!` runs in the terminal under Windows without the setting, order (7) measures in the virtual machine
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `skills/setup-checks/SKILL.md` "every command under `panel`, `windows` and `unknown`, in the terminal that"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts and the skills gets one in every case; the default of the setting is bash, so the wrong is the Windows on which somebody set it, and form B holds for every Windows since devloop does not read the setting; nothing built, that order changing no file outside docs/; built by the second and the third part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; on 20 November 2026 the consistency audit of 20 November 2026, the roadmap entry of that date on the one entry held, added to the Wrong four places of the same kind that its search found and the block did not name; after the second part of order (4), version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: `shared/skill-name.md`, `shared/merge-handover.md` and the message of `hooks/pre-tool-use-install-guard.sh` hand every command over in form B under Windows, typed in Git Bash, the system read off `uname -s` by `bin/devloop-surface` and no setting of Claude Code read; every other place its Wrong names says of the place what it said and is built by the third part; the block takes its Fix with the third part, `docs/plan.md` under milestone 12; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### the five steps for the PATH have no way for the graphical panel of the extension for VS Code and none for the desktop app
- Wrong: `shared/install-tool.md` lines 36 to 44 at `82e4196` give the steps for a folder outside the `PATH` as five, for Claude Code started in a terminal: "since the terminal takes their typing only once Claude Code is ended: they end Claude Code, `/exit`; they put the folder into their `PATH` in the terminal", then the `source` of the file, `cd <directory> && claude` and `/devloop:start-work`; `skills/setup-checks/SKILL.md` lines 541 to 543 and `shared/install-issues-read.md` lines 37 to 40 name the same five; in the graphical panel no `/exit` leaves a terminal behind and Claude Code runs in none, and the panel takes its `PATH` from a shell the extension starts once and keeps for as long as its extension host lives, `static shellPathCache=new Map` in `extension.js` of the extension 2.1.327 with nothing that clears it, so that a `source` in a terminal changes nothing for the panel; in a local session of the desktop app the app "reads what your login shell exports, and it keeps those values until you quit", the desktop page read raw on 19 and 20 November 2026; read at the code and the page, not measured; no block of this milestone named the steps for these two surfaces, the block on the steps under Use Terminal holding the terminal of the extension alone; places that follow or count these five steps and that this block did not name until the consistency audit of 20 November 2026, at `82e4196`: `shared/install-tool.md` lines 63 to 65, "In the session the last step opens, the tool stands on the search path Claude Code took over from that terminal", and lines 83 to 84, "the five steps above", and `shared/install-issues-read.md` lines 61 to 62, "the five steps where a folder line stands"
- Should: the steps are said by the surface, in the wordings approved on 19 and 20 November 2026 and as decided on 22 November 2026: in the graphical panel under macOS and Linux four steps — a terminal opened in VS Code, the export line typed there, VS Code quit entirely and opened again from its program symbol, Claude Code opened again and `/devloop:start-work` typed there; in the desktop app under macOS and Linux four — the export line typed in Claude Code with `!` in front, the app quit entirely and opened again, under macOS with Cmd+Q and under Linux with no key named, the project opened again in the app, `/devloop:start-work` typed there; in the panel and in the desktop app under macOS and Linux the export line goes into the file a login shell reads, `~/.zprofile` for zsh and for bash the first of `~/.bash_profile`, `~/.bash_login` and `~/.profile` that is there, `~/.profile` where none is, and the sentence after it names VS Code in the panel and the app in the desktop app where it names the terminal elsewhere; under Windows the first step in the panel and in the desktop app is the line that enters the folder into the `PATH` of the Windows account, as the block of this milestone on the steps for the PATH under Windows has it; on a surface devloop does not know three — the export line typed in a terminal, Claude Code ended entirely with the program it runs in and started anew, `/devloop:start-work`; the opening sentences and the closing sentence are the same on every surface, and devloop puts in the folder, the file of the shell and the project's folder itself; reason for the file: the panel reads its `PATH` from a login shell, and the app by its page does the same; reason for no key under Linux: there is no Cmd key there, and that Ctrl+Q ends the app there is neither read nor measured; decisions (11) and (13) of the roadmap entry of 20 November 2026 on the handover by surface and (b) and (d) of the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system"
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/path-steps.md` "- **`panel-vscode`, four steps.** They open a new terminal in VS Code through"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; that quitting VS Code entirely holds also where the extension's own reading of the shell fails, and that a reload of the window would do under macOS and Linux in the usual case, is read at the code of the extension 2.1.327 and of VS Code 1.145.2 and not measured; nothing built, that order changing no file outside docs/; built by the third part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; on 20 November 2026 the consistency audit of 20 November 2026, the roadmap entry of that date on the one entry held, added to the Wrong three places that follow or count the five steps, which its search found and the block did not name; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7); should changed on 22 November 2026 by the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", which quotes the should as it stood until then, by decision (b) and (d) of 22 November 2026 in docs/plan.md under milestone 12

### under Windows the steps for the PATH keep the source of a shell file and the start of Claude Code in the same terminal, which does not get the new PATH
- Wrong: `shared/install-tool.md` lines 53 to 63 at `82e4196` take Windows with Git Bash as a shell the run has no sure form for, "where the `PATH` Claude Code runs under is Windows' own and no bash file sets it", read the command for the folder in the maker's guide and say "the other steps stand as above"; the other steps, lines 38 to 43, are `/exit`, the `source` of the file the shell reads and `cd <directory> && claude` in the same terminal; under Windows there is no such file to load, and a terminal that is open does not get a `PATH` changed in the account, the desktop page under "Windows-specific issues", read raw on 19 and 20 November 2026: "PATH not updated after install: open a new terminal window. PATH updates only apply to new terminal sessions"; so the Claude Code those steps start in the same terminal runs under the old `PATH`; read, not measured under Windows
- Should: under Windows the steps for the PATH are said in the wordings approved on 20 November 2026, their step for the folder one line typed in Git Bash that enters the folder into the `PATH` of the Windows account through `powershell.exe`, with the sentence on what the line does after it, in place of the command read in the maker's guide, which stays for another shell, fish say; in the terminal six steps — `/exit`, that line, the terminal program closed entirely and opened anew since Windows gives the new `PATH` only to programs started after, the change into the project in the new terminal, `claude` started there, `/devloop:start-work`; in the terminal of VS Code seven, out of approved sentences — `/exit`, that line, all windows of VS Code closed and VS Code opened again, a new terminal opened in VS Code through its menu Terminal, the change into the project in the new terminal, Claude Code started there, `/devloop:start-work` typed in Claude Code; in the graphical panel three — that line, every window of VS Code closed and VS Code opened again, Claude Code opened again and `/devloop:start-work` typed there; in the desktop app four — that line, the app ended entirely and opened again, the project opened again in the app, `/devloop:start-work`; on a surface devloop does not know that line is the first of the three steps; decision (13) of the roadmap entry of 20 November 2026 on the handover by surface, where the wordings stand, and for the terminal of VS Code (c) of the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", since (6) of 20 November 2026 asks for a new terminal in VS Code there and (13) for the start again of the program that holds the terminal; not chosen: the ways by clicks through the settings of Windows and of the app, which change with updates, and in the terminal of VS Code the six steps of the terminal unchanged; not measured, and measured by order (7) in the virtual machine: the line itself under Windows, how the desktop app is ended entirely there, and whether the steps bring the new `PATH`
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/path-steps.md` "**Under `windows` no file of a shell sets the `PATH` Claude Code runs under,"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; checked of the line is only that bash hands the text between its single quotes to `powershell.exe` unchanged; nothing built, that order changing no file outside docs/; built by the third part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7); should changed on 22 November 2026 by the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", which quotes the should as it stood until then, by decision (c) of 22 November 2026 in docs/plan.md under milestone 12

### the merge has no form B: shared/merge-handover.md hands the merge command over with ! alone
- Wrong: `shared/merge-handover.md` at `82e4196` hands the merge over with `!` alone: lines 15 to 18, "then that they merge it here in Claude Code, with `!` in front, with the command, which stands in a code block of its own with the `!` and the repository named on it — in Claude Code, as the command asks nothing", and lines 24 to 26, "this picks up as soon as the command's output stands in the conversation, the person saying nothing"; `grep -n -i 'form b' shared/merge-handover.md` finds nothing; the text is inserted into `skills/build-work/SKILL.md` line 1095, `skills/setup-checks/SKILL.md` line 887 and `skills/setup-project/SKILL.md` line 975; in the graphical panel `!` is not there and under Windows every command goes in form B, so that the merge has no wording on those; the block of this milestone on the wordings of (6) to (10) said in its Should until 20 November 2026 "for the merge there is no form B, its command asking nothing, and (6) stands as it is"; a place of the same kind that this block did not name until the order that built it, of 20 and 21 November 2026, at `d459ec9`, where the file stands as at `82e4196`: lines 31 to 32, "The command's output in the conversation is what releases the run"
- Should: the merge is handed over by the surface and the system as every command that asks nothing: form A in the terminal under macOS and Linux, with the sentence on „fertig“ directly before its last sentence, form A without it in the desktop app there, and form B in the graphical panel, under Windows and where the surface or the system is unknown, the command without `!`, the place by the pattern and the request to say here once it is through; the first of the two signs releases the run, and whether the merge landed is read off the platform as before, never off the output alone and never off their word; decisions (2), (3), (4), (8), (12) and (17) of the roadmap entry of 20 November 2026 on the handover by surface
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/merge-handover.md` "situation, form B, the command in a code block of its own without the"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; no wording of the merge alone was approved, its wordings following from the pattern, point 1; nothing built, that order changing no file outside docs/; built by the second part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; built 20 November 2026, version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the merge is handed over by the line of `bin/devloop-surface` as every command that asks nothing, and the sentence on what releases the run names the form's signal; on 21 November 2026 that order added to the Wrong one place of the same kind that its check before the build found and no block named with its line; its run waits for the closing runs of order (7) of milestone 12, docs/plan.md, said on 21 November 2026 in the paragraph on what stays without a run of the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the Fix stands in a text the model loads, and only a session with the model on its surface shows what the model does with it

### the wording of form B, a second terminal window that is not the one Claude Code runs in, stands where Claude Code runs in no terminal too
- Wrong: the texts word the place of form B as a second terminal window that is not the one Claude Code runs in, on every surface, at `82e4196`: `shared/skill-name.md` lines 59 to 60 and 65, `shared/install-tool.md` lines 78 and 139, `skills/build-work/SKILL.md` lines 532 to 533, 566 and 581, `skills/setup-checks/SKILL.md` lines 126, 518 to 519, 534 and 1155 to 1156, `skills/setup-project/SKILL.md` lines 279 and 296, `skills/diagnose-bug/SKILL.md` lines 281 to 282 and 289, `skills/build-prototype/SKILL.md` line 83, `shared/fetch-three-times.md` lines 51 to 52, `shared/install-issue.md` lines 27 to 28 and the messages of `hooks/pre-tool-use-install-guard.sh` line 1281 and `hooks/stop-checks.sh` line 65; in the graphical panel and in a local session of the desktop app Claude Code runs in no terminal window, so that "a second" and "not the one Claude Code runs in" meet nothing there, and under Windows the terminal has to be Git Bash, which the wording does not name; a place of the same kind that this block did not name until the consistency audit of 20 November 2026: the head of `bin/devloop-install-issues` lines 59 to 61 at `82e4196`, "typed the command in Claude Code with ! in the same session, or said that they ran it in a second terminal window"
- Should: the sentence that says where a command is typed is said by the surface and the system, and every approved wording keeps the rest of what it says: in the terminal under macOS and Linux a second terminal window that is not the one Claude Code runs in, as approved on 28 October 2026; in the graphical panel under macOS and Linux a terminal, for instance the terminal of VS Code; in the desktop app under macOS and Linux a terminal, for instance the terminal of the app; under Windows Git Bash, the terminal that comes with Git for Windows; where the surface or the system is unknown a terminal and nothing more; after it the command without `!`, with the change into the project's directory where it needs the project, what it asks where it asks, and the request to say here once it is through; decisions (4) and (8) of the roadmap entry of 20 November 2026 on the handover by surface, where the wordings stand
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/fetch-three-times.md` "and how they sign in anew, step by step: that they open the terminal form B of"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts and the skills gets one in every case; the desktop page, read raw on 20 November 2026, names the key for the terminal of the app "on macOS or Windows" under "Run commands in the terminal" and says under "Keyboard shortcuts" that "Shortcuts that start with `Ctrl` stay the same on every platform"; nothing built, that order changing no file outside docs/; built by the second and the third part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; on 20 November 2026 the consistency audit of 20 November 2026, the roadmap entry of that date on the one entry held, added to the Wrong one place of the same kind, in the head of a program, that its search found and the block did not name; after the second part of order (4), version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the rule on the forms in `shared/skill-name.md` names the place of form B by the situation, a second terminal window under `terminal` alone, and so do the messages of `hooks/pre-tool-use-install-guard.sh` and `hooks/stop-checks.sh`; the head of `bin/devloop-install-issues` says typed in the terminal the handover named for the surface and the system; every other place its Wrong names says of the place what it said and is built by the third part; the block takes its Fix with the third part, `docs/plan.md` under milestone 12; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### the issue for a missing tool names Claude Code with ! in front as the place of its command, though it is read later and perhaps on another surface
- Wrong: `shared/install-issue.md` lines 26 to 29 at `82e4196` have the issue say where its command is typed: "in Claude Code with `!` in front where it asks nothing, else in a second terminal window that is not the one Claude Code runs in, where it asks something, with what it asks named — and that they type `/devloop:start-work` after it"; the text is inserted into `skills/build-work/SKILL.md` line 584 and `skills/setup-checks/SKILL.md` line 143; an issue outlives the session that wrote it, and whoever reads it may sit on another surface than the one it was written on, in the graphical panel after a run with nobody there in the terminal, say, where `!` is not there
- Should: the issue always names a terminal as the place of its command, under Windows Git Bash, never `!`, and after it `/devloop:start-work` typed in Claude Code, in the wording approved on 19 November 2026: how they install the tool themselves, in two numbered steps, the command in a terminal and the input in Claude Code, and that devloop then closes the issue itself and takes the task up again, and sets the check up where the issue belongs to one; what the command asks stands behind it where it asks; decisions (7) and (10) of the roadmap entry of 20 November 2026 on the handover by surface; not chosen: the form of the surface that wrote the issue, which is wrong once the person works elsewhere, and no place at all, which breaks the rule that a text says where a command is typed
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/install-issue.md` "does not close. It says how they install the tool themselves, in two numbered"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; the line `install-command:` stays the bare command, since the program reads it; nothing built, that order changing no file outside docs/; built by the third part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; built 22 November 2026, version 0.193.0, the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", its run waiting for the closing runs of order (7)

### the identity is handed over as two commands, each with ! in front, so that the run answers after the first and can commit before the address is set
- Wrong: the message of `hooks/pre-tool-use-identity-guard.sh` line 192 at `82e4196` has the model "hand the user the two commands to type here in Claude Code, each with ! in front", the first for `user.name` and the second for `user.email`, and "commit again once git config gives both"; Claude answers the output of a command typed with `!` by itself, the vendor's page on the interactive mode under "Shell mode with `!` prefix", so the run has its turn after the first command, while `user.email` is not set yet, and where it commits then, git takes an address from the machine, which the push makes public; that the run waits for the second command, the last half sentence of the message alone holds
- Should: the identity is handed over as one line, the two `git config --global` commands joined by `&&`, as several commands of one handover always stand, in the wording approved on 19 November 2026: that the commits need a name and an address and git knows none on this machine, that what stands in a commit becomes public with the push and the address GitHub provides is proposed for that reason, the line with their name to put in and the sentence that it holds for every project on this machine, that they may enter their own address instead and that it then stands public in every commit, and that the run then reads that git knows both and commits again, in the terminal under macOS and Linux with the sentence on „fertig“ before that last one; for an account from before 18 July 2017 the sentence on switching the protection of the address off and on once, with the link to GitHub's page, which the run reads every time; decisions (8) and (9) of the roadmap entry of 20 November 2026 on the handover by surface
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `hooks/pre-tool-use-identity-guard.sh` "the one line that sets both, the two commands joined by &&"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in a hook gets one in every case; the address in the approved wording is invented, number and name; nothing built, that order changing no file outside docs/; built by the second part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; built 20 November 2026, version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the message hands over one line and has the run say with it what the approved wording of that entry's decision (9) says; the same handover once more follows a command interrupted or standing nowhere in the conversation and not one in the background, said so in the correction of 21 November 2026; its run waits for the closing runs of order (7) of milestone 12, docs/plan.md, said on 21 November 2026 in the paragraph on what stays without a run of the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the Should says what reaches the person and what the run does, the handover in the wording approved on 19 November 2026, the commit once git knows both and the page of GitHub read every time, and the hook's message alone, read in run H1 of that entry, shows the one line and what the model is told to say with it and not what it then does

### under form A the run names a failed install where the command still runs in the background, was interrupted or was never typed
- Wrong: `shared/install-tool.md` lines 73 to 75 at `82e4196` say "Where the first line says not found, the command did not do what it was handed over for, whatever came back: say so with the line and hand over again", which takes for granted that the run reads only once the command's output stands in the conversation; the program of Claude Code 2.1.328, read on 19 November 2026, answers the output of a `!` command only where "T&&!t.interrupted&&!t.backgroundTaskId&&!r.abortController.signal.aborted" holds, T the setting `respondToBashCommands`, so a command sent to the background with Ctrl+B or interrupted is answered by nobody and the signal of form A does not come; where the person then writes, or gives their word without having typed the command, the run reads, finds the tool not there and names a command that failed, though it still runs, was cut off or was never seen
- Should: of the two signs of a handover under form A, the answered output and their word, the first counts; where the run then finds the tool, it goes on; that the command did not do what it was handed over for it says only where the conversation shows that the command ran to its end, and else it says what it sees, in the four wordings approved on 20 November 2026: where the command still runs in the background, that it does and that the tool is not there yet, and that they type „fertig“ once more when it is through; where the command was interrupted, that it was interrupted before it was through and that the tool is not there yet, then the same handover again; where nothing of the command stands in the conversation, that the run sees no command and no output here and that the tool is not there yet, then the same handover again; and for a „fertig“ that comes after the run has gone on, that the tool was there already and that the run goes on; decision (14) of the roadmap entry of 20 November 2026 on the handover by surface
- Found: Handover by surface decided, its wordings and blocks recorded
- Fix: `shared/install-tool.md` "first line says not found and the conversation shows that the command ran"
- Status: Built, never walked
- Note: found 19 November 2026 by the first part of the order on the handover by surface, which read the vendor's pages, the extension for VS Code 2.1.327 and the program of Claude Code 2.1.328 and held every place that hands a command over against the surfaces and the systems; written on 20 November 2026 by the roadmap entry of 20 November 2026 on the handover by surface; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; whether Claude Code reports by itself the end of a command sent to the background, and whether it sends what was queued after an interrupted `!` command, is not read and not measured; nothing built, that order changing no file outside docs/; built by the second part of order (4) of milestone 12 by the decision of 19 November 2026 in docs/plan.md; built 20 November 2026, version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the four cases in the rule on the forms of `shared/skill-name.md`, with what the command was handed over for in the place of the tool, and in `shared/install-tool.md` the two sentences on not found, which since the correction of 21 November 2026 hold under form A alone, their word deciding under form B as before, and which the case after a no follows; its run waits for the closing runs of order (7) of milestone 12, docs/plan.md, said on 21 November 2026 in the paragraph on what stays without a run of the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the Fix stands in a text the model loads, and only a session with the model on its surface shows what the model does with it

### six places name the command's output in the conversation as the one signal of form A, the person saying nothing, where the first of two signs counts
- Wrong: the texts say of form A that the command's output in the conversation is the signal the run goes on from and that the person says nothing, at `82e4196`: `shared/skill-name.md` lines 54 to 56, "Claude Code puts the command and its output into the conversation and the run answers that output, so the person says nothing, the output in the conversation is the signal the run goes on from"; `shared/install-tool.md` lines 22 to 23, "after the signal of the handover's form — under form A the command's output in the conversation, under form B their word", lines 142 to 145, "the build picks up once the tool is where that command puts it and the search path finds it, read by the paragraph on reading the result above after the form's signal, the command's output in the conversation under A and their word under B", and lines 154 to 160, "Before a no the form's signal releases the run — the output under A, their word under B" and "it fits form A, whose signal is the output"; `skills/setup-checks/SKILL.md` lines 523 to 524, "wait for the form's signal, the command's output in the conversation under A and their word under B"; and `skills/setup-project/SKILL.md` lines 301 to 302, "under A once the output stands in the conversation, under B once they say here that it has run"; with `respondToBashCommands` set to `false` nobody answers that output, the block of this milestone on that setting, and by the decision of 19 November 2026 form A in the terminal has the person type „fertig“ right after the command, so that these places name one sign where two hold; no block of this milestone named these lines, the blocks on PowerShell under Windows and on the wording of form B naming the lines beside them for the place alone; the same sentence of the merge handover, of the merge guard's message and of the install guard's message stands in lines the blocks on them name, `shared/merge-handover.md` lines 24 to 26, `hooks/pre-tool-use-merge-guard.sh` line 50 and `hooks/pre-tool-use-install-guard.sh` line 1281
- Should: at each of these places the text names the signs as the rule on the forms has them since the decision of 19 November 2026: under form A the run goes on from the first of the two signs, the answered output or their word, and what it then reads it reads as before; in the terminal under macOS and Linux their word is the „fertig“ the handover has them type right after the command, and in the desktop app under macOS and Linux the handover carries no such sentence; decisions (2), (12) and (14) of the roadmap entry of 20 November 2026 on the handover by surface, as the Should of the block of this milestone on `respondToBashCommands` has them
- Found: One entry held, places added to four blocks, a block on form A's signal
- Fix: `shared/skill-name.md` "conversation, and the run goes on from the first of two signs: that output,"
- Status: Built, never walked
- Note: found 20 November 2026 by the consistency audit of that day, the roadmap entry of that date on the one entry held, which searched the shipped directories for every place a decision of 19 or 20 November 2026 changes and held each against the blocks of this milestone; a block by the rule of docs/skill-conventions.md that a finding in the shared texts and the skills gets one in every case; nothing built, the audit changing no file outside docs/; built by order (4) of milestone 12, by decision (17) of 19 November 2026 in docs/plan.md, whose sentence on the three parts gives the rule on the forms to the second part and the wordings at every place to the third and does not say which of the two builds these six places, which the report of the audit put to the person; decided at the merge of the audit, `docs/plan.md`: the second part builds all six; built 20 November 2026, version 0.192.0, the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: all six places name the two signs, the one of `shared/skill-name.md`, the three of `shared/install-tool.md` and those of `skills/setup-checks/SKILL.md` and `skills/setup-project/SKILL.md`, and the Fix is the first of them; its run waits for the closing runs of order (7) of milestone 12, docs/plan.md, said on 21 November 2026 in the paragraph on what stays without a run of the roadmap entry of 21 November 2026 on the handover that follows the surface and the system: the Fix stands in a text the model loads, and only a session with the model on its surface shows what the model does with it

### Shift+Tab in the terminal is the one way build-work and plan-work name to switch into auto mode, and in the desktop app it does not switch the mode
- Wrong: `skills/build-work/SKILL.md` line 1398 and `skills/plan-work/SKILL.md` line 518 at `e3d61f1` say how the person switches into auto mode with "Shift+Tab in the terminal" and name no other way; in the desktop app Shift+Tab does not switch the mode, the desktop page read raw on 22 November 2026, line 356: "In Desktop, `Shift+Tab` doesn't cycle permission modes as it does in the terminal's interactive mode"; read, not measured, and for the graphical panel of the extension for VS Code nothing read
- Should: the text says by the surface and the system how the person switches into auto mode, in a wording the person approves before it is built
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: none
- Status: Recorded, not built
- Note: found 22 November 2026 by the first part of the third part of order (4) of milestone 12, which held every place of the loaded texts, the hooks and the programs that hands something over or names where the person types against the surfaces and the systems; written 22 November 2026 with the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", by decision (j) of that day in docs/plan.md under milestone 12; a block by the rule of docs/skill-conventions.md that a finding in the skills gets one in every case; built by order (6) of milestone 12, the texts users read, by that decision; nothing built, no wording approved yet

### untangle-idea tells the person that /clear empties the context window without leaving the terminal, where in the panel and the desktop app Claude Code runs in no terminal
- Wrong: `skills/untangle-idea/SKILL.md` lines 347 and 451 at `e3d61f1`, "That empties the context window without leaving the terminal" and "`/clear` empties it without leaving the terminal", a sentence the run says to the person; in the graphical panel of the extension for VS Code and in the desktop app Claude Code runs in no terminal, so that there the sentence names a place that is not theirs
- Should: the sentence names no terminal, in a wording the person approves before it is built
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: none
- Status: Recorded, not built
- Note: found 22 November 2026 by the first part of the third part of order (4) of milestone 12, which held every place of the loaded texts, the hooks and the programs that hands something over or names where the person types against the surfaces and the systems; written 22 November 2026 with the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", by decision (j) of that day in docs/plan.md under milestone 12; a block by the rule of docs/skill-conventions.md that a finding in the skills gets one in every case; built by order (6) of milestone 12, the texts users read, by that decision; nothing built, no wording approved yet

### the install guard's message says the steps for the PATH as build-work step 3 point 7 has them, a text loaded neither in setup-project nor in diagnose-bug
- Wrong: `hooks/pre-tool-use-install-guard.sh` line 1317 at `e3d61f1` tells the run, where the first line of `bin/devloop-tool-state --installed` says found and the second not found, to "say the steps that put the folder on their search path as build-work step 3 point 7 has them"; the guard fires on any Bash call, also where no skill is loaded, and a hook's message carries every duty itself, `docs/skill-conventions.md` under "Nothing that carries the reader's decision comes out, and nothing that does not stays in"; in `setup-project` and `diagnose-bug` neither `build-work` nor `shared/path-steps.md` is loaded, so that there the message points at a text the run does not have
- Should: what the run says where the first line says found and the second not found hangs on no loaded skill
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: none
- Status: Recorded, not built
- Note: found 22 November 2026 by the first part of the third part of order (4) of milestone 12, which held every place of the loaded texts, the hooks and the programs that hands something over or names where the person types against the surfaces and the systems; the hooks not changed by that order; written 22 November 2026 with the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", by decision (j) of that day in docs/plan.md under milestone 12; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; built by the next order that changes `hooks/pre-tool-use-install-guard.sh`, by the decision of 18 November 2026 in docs/plan.md under milestone 12 that the order touching the same place builds such a block; nothing built; that order is part 3b of order (5), by the decision of 26 November 2026 in docs/plan.md under milestone 12 on the two orders of the third part, which names the guard's message on the steps for the PATH among what 3b builds, part 3a having changed the hook on that day for the folders it reads and not for this message; since 28 November 2026 that order is part 3c, by the decision of 28 November 2026 in docs/plan.md under milestone 12 on the orders 3b and 3c, which gives the guard's message on the steps for the PATH to 3c: part 3b changed the hook on that day for the default folders of the browsers under Windows and not for this message, so that the order which builds this block is not the next one that changes the hook but the one after it

### texts loaded in start-work, plan-work and setup-checks pointed at build-work step 3 point 7 for the steps for the PATH, a text not loaded there
- Wrong: at `12cc12a` `shared/install-issues-read.md` lines 37 to 38, "the five steps as `build-work` step 3 point 7 has them for the tool of a task", and `skills/setup-checks/SKILL.md` lines 536 to 537, "as `build-work` step 3 point 7 says it for the tool of a task", named the steps for the PATH by a point of `build-work`; `shared/install-issues-read.md` is inserted into `skills/start-work/SKILL.md` and `skills/plan-work/SKILL.md` as well, and `shared/install-tool.md`, which carried the steps, into `skills/build-work/SKILL.md` alone, so that in `start-work`, `plan-work` and `setup-checks` the run was pointed at a text it had not loaded
- Should: every skill that says the steps for the PATH has them loaded
- Found: Every handover and the steps for the PATH follow surface and system
- Fix: `skills/setup-checks/SKILL.md` "!`${CLAUDE_PLUGIN_ROOT}/bin/devloop-text path-steps`"
- Status: Built, never walked
- Note: found 22 November 2026 by the first part of the third part of order (4) of milestone 12, which held every place of the loaded texts, the hooks and the programs that hands something over or names where the person types against the surfaces and the systems; built 22 November 2026, version 0.193.0, by `883bd51`, the steps standing once in `shared/path-steps.md`, inserted into `build-work`, `setup-checks`, `start-work` and `plan-work`, decision (f) of 22 November 2026 in docs/plan.md under milestone 12; the Fix the line that inserts the text in `setup-checks`, where it stands once and where the reference stood in the skill itself; written 22 November 2026 with the roadmap entry of 22 November 2026 "Every handover and the steps for the PATH follow surface and system", by decision (j) of that day in docs/plan.md under milestone 12; a block by the rule of docs/skill-conventions.md that a finding in the skills and the shared texts gets one in every case; its run waiting for the closing runs of order (7)

### under Windows the install guard takes an installer's answer for a folder only where it opens with a slash, and what the installers answer under Git Bash is not measured, bin/devloop-tool-state reading the same answers
- Wrong: `hooks/pre-tool-use-install-guard.sh` asks an installer where it puts things and takes the answer through `absolute()`, its line 1049 at `00f1d7a`, `absolute() { case "$1" in /*) printf '%s' "$1" ;; esac; }`: an answer that does not open with a slash is none, and the comment at lines 1039 to 1042 says "a route not found here, one that answers nothing, or one whose answer is no absolute path counts as not read, and not read is a block". Asked so are `go env GOBIN` and `go env GOPATH` at line 1058, `brew --prefix` at 1104, `npm prefix -g` at 1112, `pnpm bin -g` at 1114, `yarn global bin` at 1118, `bun pm bin -g` at 1123, `pipx environment --value PIPX_BIN_DIR` at 1133, `uv tool dir --bin` at 1138, `gem environment` at 1153 and 1155, and the interpreter of a `python -m pip` at 1198 and 1200. What these print under Windows with Git Bash is not measured: where one of them answers a path in the form of Windows, a drive letter and a colon before it, the guard counts the route as not read and blocks the install under a record that says yes. `bin/devloop-tool-state` reads the same answers for `--installed`, its lines 619 to 627, npm at line 620, where under Windows the folder is the prefix itself, `[ -z "$WIN" ] || dir=$OUT`, and for pnpm, yarn and bun the last line that carries a slash, `grep '/'`, lines 621 to 623, so that an answer written with backslashes gives it no folder. Read at the code on 24 November 2026
- Should: measured under Windows with Git Bash for every program the guard asks, and an answer in the form of Windows is read as the same folder; milestone 12.
- Found: A text a run did not hold is no repair, two blocks closed, three added
- Fix: `hooks/pre-tool-use-install-guard.sh` "case "$NORM" in [A-Za-z]:|[A-Za-z]:/*) NORM="/${NORM%%:*}${NORM#?:}""
- Status: Built, never walked
- Note: found 24 November 2026 by the first part of order (5) of milestone 12, which changes no code, read at the code for decision (6) of the roadmap entry of that date, "A text a run did not hold is no repair, two blocks closed, three added"; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; built by the third part of order (5), which measures first, by decision (7) of that entry; nothing built, nothing measured under Windows; measured on 26 November 2026 on windows-latest, image windows-2025-vs2026 in version 20261116.315.1, under the bash of Git for Windows, by two runs of a workflow of its own on a branch of its own, 45784957955 and 45787008409, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH": every program asked answered a folder in the form of Windows, `go env GOPATH`, `npm prefix -g`, `yarn global bin`, `pipx environment --value PIPX_BIN_DIR`, `pnpm bin -g`, `bun pm bin -g`, `uv tool dir --bin` and the interpreter asked through `sysconfig` with backslashes, `gem environment` its two directories with slashes and every line with CRLF, and `go env GOBIN` nothing; brew does not stand on that image and was not asked, and cargo the guard does not ask; built the same day by part 3a of order (5), version 0.197.0: under Windows, where `uname -s` opens with MINGW, MSYS or CYGWIN, `norm()` holds every folder in the form Git Bash gives a path in itself, a drive letter and its colon at the opening /LETTER and every backslash a slash, text alone and no call of cygpath, the reasons at the function; `absolute()` takes an answer through it, and the places of the record, the project's directory, the directory of the command and the home directory are held in the same form; `bin/devloop-tool-state` carries the same lines, and its `path_line` reads an answer of pnpm, yarn or bun written with backslashes alone; counter-check (a) of that entry showed the wrong at `1d63f2a`; measured on macOS and in a container of alpine:3.22 behind a stand-in for uname that answers MINGW64_NT-10.0-26100, runs M2 and A2 of that entry, and by the self-test of `bin/devloop-tool-state`, runs M1 and A1; no run of this block is recorded there, its should asking for Windows with Git Bash and for every program the guard asks: the job hooks on every system of the pull request of that part walks the same cases under windows-latest with stand-ins and no installer itself, which does not hold those words, as decided on 25 November 2026 for the block on the folder an installer prints, `docs/plan.md` under milestone 12; its record is written off a measurement under Windows with the installers themselves at 0.197.0, over a branch of its own with a workflow file of its own as the measurement of 26 November 2026 was made, after the merge, decided on 26 November 2026 without a question, the paragraph "The corrections of the audit" of that entry; under Cygwin, where a drive stands under /cygdrive unless its configuration says otherwise, nothing is measured

### bin/devloop-install-note put answers written and ends with 0 where the file could not be replaced
- Wrong: `bin/devloop-install-note` put prints "written:" with the line and ends with 0 whatever the step that replaces `docs/agents/environment.md` ended with: at `836cf56` its line 412, `echo "written: $LINE"`, follows line 411, `}' "$FILE" > "$FILE.devloop-tmp" && mv "$FILE.devloop-tmp" "$FILE"`, with no reading of how that line ended, and at `31d8d5b` lines 438 and 439 stand the same way. Its head names for exit 0 "written: <the line>" and "stands already: <the line>" alone, and for exit 1 the default branch, a tree that cannot be entered and a missing file. Measured on 25 November 2026 on macOS at `836cf56` and at `31d8d5b`, in a throwaway repository on a branch that is not the default branch, the file at CRLF without the heading and the folder `docs/agents` without write permission: put printed the shell's message that the temporary file is refused, then "written:" and the line, and ended with 0; the file carried the heading put had appended, 64 bytes, and the line nowhere. What `hooks/post-tool-use-install-fact.sh` says behind such an answer is not measured
- Should: put answers "written" only where the file carries the line afterwards, and where the file could not be replaced it says that the line is not written, with the line in the message, and does not end with 0; milestone 12.
- Found: The install programs keep a file's line ending and say pip is not read
- Fix: none
- Status: Recorded, not built
- Note: found 25 November 2026 by the second addendum to the second part of order (5) of milestone 12, the paragraph "The second addendum" of the roadmap entry of that date, "The install programs keep a file's line ending and say pip is not read", while the step that replaces the file was built anew; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built, the addendum changing how the file is set together and no answer of put: the steps of head, printf and tail run each where the one before ended with 0 and the file is replaced only behind all of them, as it was replaced only behind awk, so that a file cut short takes the place of none, and the answer stands as it stood; under milestone 12 with the other open blocks on the install record; the should is worded by that addendum, and which order builds it is put to the person by its report; built by part 3c of order (5) since 28 November 2026, by the decision of 28 November 2026 in docs/plan.md under milestone 12 on the orders 3b and 3c, the decision of 26 November 2026 having named the answer of put among what 3b builds

### the places a yes opens name the default folder of a browser for tests under macOS and Linux and none under Windows, so that a download into it stays blocked under a yes once the guard knows the folder
- Wrong: `shared/install-record.md` lists the places a yes opens, its lines 9 to 19 at `1d63f2a`, and says at lines 37 to 46 that five of them are "where Playwright, Cypress and Puppeteer put the browsers they download for tests, the vendor's default on macOS and on Linux each"; none is a folder under Windows. Measured on 26 November 2026 on windows-latest under the bash of Git for Windows, run 45784957955 of the roadmap entry of that date, the three put a browser by default into `%LOCALAPPDATA%\ms-playwright`, the install location Playwright's dry run names, `%LOCALAPPDATA%\Cypress\Cache`, the answer of `cypress cache path`, and `~\.cache\puppeteer`, where `puppeteer browsers install chrome` put it. The guard names no default folder under Windows yet, the block of this milestone on the browser downloads under Windows with Git Bash; once it does, it holds that folder against the places of the record, and a record under a yes written from this text does not name it, so that the download is blocked as a place the record does not name
- Should: the places a yes opens name the default folder of each of the three under Windows as well, at every place that names the places, and the refresh of the setup adds them to a record under a yes that lacks them; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: `shared/install-record.md` "install-place: ~/AppData/Local/ms-playwright"
- Status: Built, never walked
- Note: found 26 November 2026 by the order of part 3a of order (5) of milestone 12 with the measurement under Windows, and written by that part, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH"; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; nothing built, that part building how a folder is read and no default folder; built by part 3b of order (5), which builds the default folders of the browsers under Windows at the places that name them, `docs/plan.md` under milestone 12; built 28 November 2026 by that part, version 0.199.0, the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn": the template of `shared/install-record.md` names `~/AppData/Local/ms-playwright` and `~/AppData/Local/Cypress/Cache`, `~/.cache/puppeteer` being Puppeteer's under Windows as on macOS and Linux and among the places already, fifteen places with the two of npm and yarn the same part adds; the refresh of `skills/setup-project/SKILL.md` adds to a record under a yes every place of the fifteen it lacks, and `docs/skill-conventions.md` and `docs/rationale.md` name them; the step on the folders the install guard reads holds the guard against the places as the template writes them, read off the file; not exercised in a session, the refresh of a project whose record lacks them having no run

### shared/backed-command.md names bin under the prefix of npm and bin under GOPATH as the folder of a tool, under Windows another folder than npm writes to, and for a GOPATH of several folders not its first
- Wrong: `shared/backed-command.md` says where a handed-over install is read, its lines 23 to 27 at `1d63f2a`: "`$(go env GOPATH)/bin`, or `$GOBIN` where it is set, for `go install`; `$(brew --prefix)/bin` for `brew`; `$(npm prefix -g)/bin` for a global `npm`". Under Windows npm puts a global tool into the prefix itself, and GOPATH is a list into whose first folder go installs, the two blocks of this milestone on the prefix of npm under Windows and on the first colon of GOPATH. The install guard and `bin/devloop-tool-state` read both so since 26 November 2026, version 0.197.0, and the text names folders they do not read
- Should: the text names the folders as the install guard and `bin/devloop-tool-state` read them, the prefix itself for npm under Windows and `bin` under the first folder of GOPATH; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: `shared/backed-command.md` "on Windows the prefix itself, `$(npm prefix -g)`"
- Status: Built, never walked
- Note: found 26 November 2026 by the order of part 3a of order (5) of milestone 12, and written by that part, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH"; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; nothing built, that part changing no shared text; built by part 3b of order (5), which changes that text for the default folders of the browsers under Windows, `docs/plan.md` under milestone 12; built 28 November 2026 by that part, version 0.199.0, the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn": the text names `$(go env GOBIN)` and, with GOBIN empty, `bin` under the first folder of `$(go env GOPATH)`, a list parted by `;` on Windows and by `:` on every other system, and for a global npm `$(npm prefix -g)/bin` and on Windows the prefix itself, as the install guard and `bin/devloop-tool-state` read them; not exercised in a session

### the install guard takes a program by its name behind the last slash alone, letter for letter, so that an installer written npm.cmd or go.exe or with a path of backslashes under Windows, or in other capitals where the file system does not tell them apart, is no installer to it and the install passes under every answer
- Wrong: `hooks/pre-tool-use-install-guard.sh` names the program a command is judged by with `NAME="${W[$F]##*/}"`, its line 74 at `1d63f2a`, and holds that name as it stands against `npm`, `go`, `brew` and the others. A name that carries the ending of a program of Windows, or a path whose parts are parted by backslashes, is none of them, and a command that matches no install passes without the record being read. Shown on 26 November 2026 on macOS at `1d63f2a` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, in a throwaway project with `docs/agents` and no install record, where every install to the outside is a block: `npm install -g semver` ended with 2 and "Blocked: this installs outside the repository.", and `npm.cmd install -g semver`, `go.exe install example.invalid/x@latest` and `"C:\Program Files\nodejs\npm" install -g semver` each ended with 0 and nothing said. Under macOS and Linux no program of such a name stands. Under Windows the files are there: measured the same day on windows-latest, runs 45784957955 and 45787008409 of the roadmap entry of that date, `semver.cmd` beside `semver` in the prefix of npm, `hello.exe` in `bin` under GOPATH and `cargo.exe` in `~/.cargo/bin`. Not measured: whether Git Bash starts npm for `npm.cmd` typed so, and what `bin/devloop-command-reader` makes of such a word, which reads over the wrappers before a command by their names. And the name is held letter for letter, where a file system that does not tell capitals from small letters, the default of macOS, finds the program under either: measured on 26 November 2026 on macOS at `1d63f2a` and on the branch of that entry, `command -v BREW` in bash gave the path of brew with the name written `BREW`, `BREW --prefix` answered as brew answers, and in a throwaway project with no install record `BREW install yq`, `/opt/homebrew/bin/BREW install yq` and `NPM install -g semver` each ended with 0 and nothing said, where `brew install yq` ended with 2
- Should: under Windows an installer written with `.exe`, `.cmd` or `.bat` at its end, or with a path of backslashes, is read as the installer its name without path and ending names, and held against the record like any other, measured under Windows with Git Bash; and where the file system does not tell capitals from small letters an installer written in other capitals, `BREW`, is read as that installer, measured under macOS; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by part 3a of order (5) of milestone 12, by a counter-check of its own beside those its order names, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH"; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built: the order of that part names the blocks it builds and not this one, and the name of a program is read by `bin/devloop-command-reader` as well, which that part read at search hits alone; no order is named for it yet, put to the person in the report of that part; an installer written with a path of slashes, C:/tools/npm, is taken by its name already; widened on the same day by the addendum to that part, the paragraph "The addendum" of that entry, on the person's decision of that day, by the name in other capitals, which the addendum found while it measured the decision on an installer written with its path: the same line and the same cause, so no block of its own; whatever rule holds for an installer written with a path, a word the guard takes for no installer passes by it

### bin/devloop-tool-state passes over a variable written before the command, so that an install whose folder such a variable moves is looked for where the installer answers without it
- Wrong: `bin/devloop-tool-state` takes the installer of a command under `--installed` behind every word of the form VAR=value, its line 704 at `1d63f2a`, `while [ $# -gt 0 ]; do case $1 in *=*) shift ;; *) break ;; esac; done`, and asks the installer in its own environment, without those variables; its head says "The installer is the first word of COMMAND after any VAR=value", and a case of its self-test is "a VAR=value before the installer is passed over". The install guard hands the variables a vendor documents as moving the place to the same queries, `envs()` at its lines 267 to 275 at `1d63f2a`, GOBIN and GOPATH, npm_config_prefix, PNPM_HOME and GEM_HOME among them, and takes BUN_INSTALL_BIN, PIPX_BIN_DIR and UV_TOOL_BIN_DIR for the folder itself, so that the two programs read one command in two folders. Shown on 26 November 2026 on macOS, at `1d63f2a` and on the branch of the roadmap entry of that date alike, a stand-in for go that answers `go env GOBIN` with the GOBIN it is given and logs it: `bin/devloop-tool-state --installed` with a command that sets GOBIN to a folder under the home directory before `go install example.invalid/x@latest`, and hello standing in that folder, asked `go env GOBIN` with GOBIN unset and said "hello: not found at ~/go/bin/hello, the folder go writes to, read off go env GOPATH, GOBIN being empty"
- Should: a variable before the command that the vendor documents as moving the place is handed to the query, or taken for the folder where it is the folder itself, as the install guard does it, so that the folder line names the folder that command wrote to; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by part 3a of order (5) of milestone 12, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", whose order has the program read a folder out of a variable before the command in whatever form it is written, where the program reads no such variable; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built, what the program does with such a variable being no decision of that order; no order is named for it yet, put to the person in the report of that part

### the install guard takes a pip or an interpreter written with a path inside the project for the project's own environment without looking what stands there, so that a link to an interpreter outside the project installs outside it under every answer
- Wrong: `hooks/pre-tool-use-install-guard.sh` lets a `pip install` or a `python -m pip install` pass without reading the record where the pip or the interpreter is written with a path `inside()` places in the project, its line 950 at `1d63f2a`, `*/*) Vd=$(inside "$T" "$PID"); [ -n "$Vd" ] && LOCAL=yes ;;`: the path is taken for the project's own virtual environment, and nothing looks whether one stands there, the comment at `inside()` saying that nothing there says the path exists. A file at that path that is a link to an interpreter outside the project, with no `pyvenv.cfg` beside its folder, is that interpreter and installs where that interpreter installs. Shown on 26 November 2026 on macOS at `1d63f2a` and on the branch of the roadmap entry of that date, in a throwaway project with no install record: `tools/python3` a symbolic link to the python3 the PATH finds, Python 3.14.7 of Homebrew; `tools/python3 -m pip install pyfiglet` ended with 0 and nothing said, where `python3 -m pip install pyfiglet` ended with 2; and asked under the path of the link, the interpreter named `/opt/homebrew/bin` as the folder of its scripts
- Should: a pip or an interpreter written with a path inside the project passes as the project's own only where an environment of the project stands at that path, and is held against the record like any other install to the outside where none does; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the addendum to part 3a of order (5) of milestone 12, the paragraph "The addendum" of the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", while it measured the person's decision on an installer written with its path at a link inside the project; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; written on the person's decision of that day with Fix none: that decision names what the addendum builds and not this, and what counts as an environment of the project, a `pyvenv.cfg` beside the folder of the interpreter say, is not decided; no order is named for it yet, as for the two blocks found by the counter-checks of that part

### the install guard places deno upgrade, and a destination written $(go env GOPATH)/bin, by its own PATH where the command writes deno with a path or sets PATH, so that the folder of another program is held against the record
- Wrong: `deno upgrade` replaces the executable that runs, and `hooks/pre-tool-use-install-guard.sh` takes for its place the folder of the deno its own PATH finds, its line 623 at `1d63f2a`, `else X=$(command -v deno 2>/dev/null); if [ -n "$X" ]; then dest "${X%/*}"`, whatever path the command writes deno with and whatever PATH it sets before it; and a destination written `$(go env GOPATH)/bin`, `$GOPATH/bin` or `$GOBIN` is read off the go its own PATH finds, lines 1213 and 1237 there, behind a PATH the command sets as well. Shown on 26 November 2026 on macOS at `1d63f2a` and on the branch of the roadmap entry of that date after its addendum: two stand-ins for deno in two folders, the first on the hook's PATH and the record naming its folder; `deno upgrade` written with the path of the second, and written bare behind a PATH that opens with the folder of the second, each ended with 0, the folder of the first noted for the fact hook; and two stand-ins for go, each answering `go env GOPATH` with a folder of its own, `cp tool $(go env GOPATH)/bin/tool` behind a PATH that opens with the folder of the second ended with 0 under a record naming `bin` under the folder of the first
- Should: `deno upgrade` written with a path is placed at the folder of that path, and behind a PATH the command sets neither it nor a destination written by go's variables is read off the hook's own PATH: not read, which is a block; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the addendum to part 3a of order (5) of milestone 12, the paragraph "The addendum" of the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", while it built the block of this milestone on PATH set in the command and searched the guard for every place that reads its own PATH for a command; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built: neither place asks a program where an install lands, which is what the person's decision of that day names, and the line on `deno upgrade` carries a thing whose runs a change would end; no order is named for it yet, put to the person in the report of that addendum

### under Windows the install guard and bin/devloop-tool-state read a path that opens with two slashes as a folder on a drive a, so that an install to it is held against the record as a folder the command does not write to
- Wrong: `hooks/pre-tool-use-install-guard.sh` sets the drive letter at the opening of a path small in `norm()`, its line 104 at `36516b3`, `case "$NORM" in /?|/?/*) d="${NORM#/}"; d="${d%%/*}"; r="${UPPER%%"$d"*}"; [ "${#r}" -eq 26 ] || NORM="/${LOWER:${#r}:1}${NORM#/?}" ;; esac`, and `bin/devloop-tool-state` with the same line, its line 749. The pattern `/?` takes `//` as well, and `/?/*` takes `///x`: `d` is empty there, `${UPPER%%""*}` is empty, its length is 0 and not 26, and the path becomes `/a` and what stood behind the second slash. The comment at `norm` speaks of "a drive letter and its colon at the opening /LETTER" and of "the letter small" and says nothing of a path that opens with two slashes. Shown on 26 November 2026 on macOS at `36516b3` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, under a record that names the place `/a/opt`: `npm install -g --prefix ///opt/x semver` ended with 0 and noted `/a/opt/x` for the fact hook, as did the same prefix written with three backslashes and `npm install -g semver` where `npm prefix -g` answers `///opt/x`; `npm install -g --prefix // semver` was blocked with "it lands in /a, which the record does not name"; and behind a stand-in that answers Linux the first was blocked with "it lands in ///opt/x/bin, which the record does not name". `bin/devloop-tool-state --installed 'npm install -g semver' semver` behind `DEVLOOP_TOOL_STATE_SYSTEM` as Git Bash, npm answering `///opt/x`, said "semver: not found at /a/opt/x/semver, the folder npm writes to, read off npm prefix -g". So under Windows the message and the note name a folder on a drive `a` that the command does not write to, and under a record that names a place under `/a/` the install passes. Not measured under Windows itself, and not what folder Git Bash takes such a path for
- Should: under Windows a letter at the opening of a path is set small only where exactly one letter stands between the first slash and the second, or the end of the path; `//` and `///x` stay as they are written, in the guard and in `bin/devloop-tool-state`; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the audit before the push of part 3a of order (5) of milestone 12, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the audit": read at the code by the first part of that audit, the line one that part 3a built, and shown again by its second part, which wrote the block; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built, the audit changing `docs/` alone; not built before the push, decided on 26 November 2026 without a question, that paragraph: built, the code would change after the first commit of the branch, and its runs would be measured anew and its entry written anew; an order after the merge builds it, with the blocks of that entry no order is named for

### the install guard reads PATH as set in the command in four forms alone, so that behind declare, eval, source, a function of the program's name and other forms the program of its own PATH answers for the one the shell starts, and bin/devloop-tool-state behind PATH+=
- Wrong: `hooks/pre-tool-use-install-guard.sh` decides whether the command sets PATH in `pathset()`, its line 312 at `36516b3`, `pathset() { local e; while IFS= read -r e; do case "$e" in PATH=*) return 0 ;; esac; done <<< "$VARS"; return 1; }`, and `VARS` carries only what its lines 530 to 568 put there: an assignment before the command, behind `env` as well, a line that is `PATH=` alone, and an `export` earlier in the string. Where the command gives PATH a value in another form, or gives the name of the program another program, the guard asks the program its own PATH finds, and the shell starts another: `declare -x PATH=…`, `typeset -x PATH=…`, `declare PATH=…` and `readonly PATH=…`; `PATH+=…` before the command; `env -P`; `hash -p`; a function of the program's name; `read`, `printf -v` and `for` on PATH; `eval` of a text that does not stand in the command, as in `eval "$(/usr/local/bin/brew shellenv)"`, the form by which Homebrew puts itself on the PATH; `source` and `.`; and `BASH_ENV` before a bash. The comment above `asked()`, its lines 1153 to 1154, says more than is built: "and so is every program where the command sets PATH before it, pathset above". `bin/devloop-tool-state --installed` reads `PATH=` among the words before the installer, its line 886, `for p in $1; do case $p in PATH=*) NOTASKED=PATH; break ;; *=*) ;; *) break ;; esac; done`: `PATH+=…` passes there as any `VAR=value`, and the program asks the installer its own search path finds; the other forms reach it with a first word that is none of the ten, and it asks nothing. Shown on 26 November 2026 on macOS at `36516b3` with `/bin/bash` 3.2.57: two stand-ins for brew, each answering `brew --prefix` with a folder of its own, the first on the hook's PATH and the record naming its folder; each of the fifteen forms before `brew install yq` ended with 0, the first stand-in asked and its folder noted for the fact hook, where `/bin/bash -c` started the second for the same text, and `bin/devloop-tool-state --installed` with `PATH+=` before `brew install yq` asked the first; under zsh 5.9 `PATH+=` before the command adds to PATH, and the first runs
- Should: the guard and `bin/devloop-tool-state` count as setting PATH, beyond the forms built, every form by which the shell that runs the command gives PATH a value before the program or gives the name of the program another program, as the manuals of bash and zsh name them, the forms above among them, and a text that runs before the program and whose effect they do not read: `source` and `.`, `eval`, `BASH_ENV` and a shell that reads a file as it starts, decided on 26 November 2026 without a question, `docs/plan.md` under milestone 12; a pip by the activated environment of the project passes as built; and the cause to Claude says which form it was and that the program is asked without it; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the audit before the push of part 3a of order (5) of milestone 12, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the audit": the first part of that audit attacked the block of this milestone on PATH set in the command, whose should names the four forms built and whose wrong, "The command then runs the program that PATH finds, and the guard asks another", holds for each form above; shown again by its second part, which wrote the block and showed what `bin/devloop-tool-state` does with each form; a block by the rule of docs/skill-conventions.md that a finding in a program gets one in every case; nothing built, the audit changing `docs/` alone; not built before the push, decided on 26 November 2026 without a question, that paragraph: built, the code would change after the first commit of the branch, and its runs would be measured anew and its entry written anew; an order after the merge builds it, with the blocks of that entry no order is named for; until then three sentences name the forms that are read, in that entry, in `docs/plan.md` and in `docs/skill-conventions.md`, and the comment above `asked()` waits for that order

### for python -m pip the install guard counts an export that stands behind the command, so that an export of PATH there blocks the install and an export of PIP_USER there lets it through to a folder the record does not name
- Wrong: `hooks/pre-tool-use-install-guard.sh` reads the commands of `python -m pip` in a loop of their own after the loop over all commands of the call, and takes there for the variables of the command `VARS="$EXPORTS"; i=0`, its line 1312 at `36516b3`, where `EXPORTS` carries by then every `export` of the whole string, those behind the command with it. Over these it reads PATH, `pathset` at its line 1329, and `PIP_USER`, `PIP_TARGET`, `PIP_PREFIX`, `PIP_ROOT` and `PYTHONUSERBASE`. Shown on 26 November 2026 on macOS behind a stand-in for uname that answers Linux, a stand-in for python3 on the PATH. First, at `36516b3`, under a record that names the folder the stand-in answers: `python3 -m pip install pyfiglet` ended with 0, and `python3 -m pip install pyfiglet; export PATH=/x:$PATH` with 2, "python3 -m pip (not asked: the command sets PATH, and which python3 that PATH finds is not read by this guard)", a cause that does not hold for that command, where `brew install yq; export PATH=/x:$PATH` ended with 0, a route carrying the variables as they stood at its command. Second, at `36516b3` and at `1d63f2a` alike, the stand-in answering `/opt/devloop-user/bin` for the user scheme and `/opt/devloop-py/bin` else, under a record that names the first alone: `python3 -m pip install pyfiglet` was blocked with "it lands in /opt/devloop-py/bin, which the record does not name", and `python3 -m pip install pyfiglet; export PIP_USER=1` ended with 0, the install running without `PIP_USER` and so into the folder the record does not name; `python3 -m pip install pyfiglet; export PIP_TARGET=/opt/devloop-user/bin` was blocked with "--target, --prefix or --root moves the destination, which this guard does not read", which that command does not do
- Should: for `python -m pip`, as for a route, only what stands before the command counts, an `export` earlier in the string and a variable before the command, for PATH and for every variable of pip the guard reads; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the audit before the push of part 3a of order (5) of milestone 12, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the audit": the first consequence by the first part of that audit, which read the line as one that blocks and never lets through; the second by its second part while it showed the first, at the same line and by the same cause, so no block of its own, decided on 26 November 2026 by the person; that the loop reads `EXPORTS` at its end stood before that branch, which set `pathset` over it; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; nothing built, the audit changing `docs/` alone; not built before the push, decided on that day, that paragraph: built, the code would change after the first commit of the branch, and its runs would be measured anew and its entry written anew; an order after the merge builds it, with the blocks of that entry no order is named for

### under Windows the install guard holds VIRTUAL_ENV and CONDA_PREFIX of its environment against the project's directory as they come, so that an environment of the project named in the form of Windows is not read as the project's own and uv pip install is blocked
- Wrong: `hooks/pre-tool-use-install-guard.sh` takes a `uv pip install` that names no environment for one into the project's own, a `.venv` from the directory it runs in up to the project's root, unless the environment the hook runs under lies outside the project, its lines 1029 to 1030 at `36516b3`, `E="${VIRTUAL_ENV:-${CONDA_PREFIX:-}}"` and `case "$E" in ''|"$PROJECT_DIR"|"$PROJECT_DIR"/*) ;; *) S="" ;; esac`. Since part 3a of order (5) the project's directory is held in the one form of `norm()` under Windows, its line 106, and `E` is held against it as it comes, where the comment at the head of the guard says of that form "so that every place below that reads a path by the slash it opens with, or holds it against the project's directory, the home directory or a place of the record, reads it there as on the three other systems". Under Git Bash a variable that carries a path came in the form of Windows, `PIPX_BIN_DIR` and `npm_config_prefix`, measured on 26 November 2026 on windows-latest, run 45784957955 of the roadmap entry of that date; `VIRTUAL_ENV` was not among those measured. Shown on 26 November 2026 on macOS at `36516b3` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, in a throwaway project with a `.venv` and no install record: `uv pip install requests` with `VIRTUAL_ENV` naming that `.venv` with slashes ended with 0, as it did with no `VIRTUAL_ENV`, and with `VIRTUAL_ENV` naming the same folder with backslashes it ended with 2, blocked like an install to the outside. It blocks and never lets through
- Should: under Windows `VIRTUAL_ENV` and `CONDA_PREFIX` are read in the one form of `norm()` before they are held against the project's directory, measured under Windows with Git Bash; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the audit before the push of part 3a of order (5) of milestone 12, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the audit": by the search of its second part through the repository for every place the one form of a folder does not reach, read at the code and shown behind the stand-in; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; nothing built, the audit changing `docs/` alone; written with Fix none and not built before the push, decided on 26 November 2026 by the person; an order after the merge builds it, with the blocks of that entry no order is named for; under Windows itself nothing is measured, in which form `VIRTUAL_ENV` reaches a hook Claude Code starts there among it

### under Windows the install guard tests the root of deno install -g for bin at its end before the path is in the one form, so that a root written with backslashes is read as bin under itself
- Wrong: `hooks/pre-tool-use-install-guard.sh` places a `deno install -g` by its root, "the executables in its bin unless it ends on bin" as its comment says, and tests that end with `*/bin) dest "$R" ;; *) dest "$R/bin" ;;`, its line 684 at `36516b3`, on the root as `expand` gives it for `--root`; `norm()` reads it only afterwards, in `dest`. A root written with backslashes that ends on `\bin` is no `*/bin` there, and the guard takes `bin` under it for the folder. Shown on 26 November 2026 on macOS at `36516b3` behind a stand-in for uname that answers MINGW64_NT-10.0-26100: under a record that names the place `C:/tools/bin`, `deno install -g --root C:/tools/bin jsr:@std/http/file-server` ended with 0 and noted `/c/tools/bin` for the fact hook, and the same root written `'C:\tools\bin'` ended with 0 and noted `/c/tools/bin/bin`; under a record that names `C:/tools/bin/bin` alone the first was blocked with "it lands in /c/tools/bin, which the record does not name" and the second ended with 0. So one folder written in two forms is read as two, the message and the note name a folder the command does not write to, and under a record that names that deeper folder the install passes. `DENO_INSTALL_ROOT` before the command, written with backslashes, is read right, `/c/tools/bin` noted
- Should: under Windows the root of `deno install -g` is in the one form of `norm()` before its end is tested for `bin`, so that a root written with backslashes names the folder the same root written with slashes names, measured under Windows with Git Bash; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: found 26 November 2026 by the audit before the push of part 3a of order (5) of milestone 12, the roadmap entry of that date, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the audit": by the search of its second part through the repository for every place the one form of a folder does not reach, read at the code and shown behind the stand-in; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; nothing built, the audit changing `docs/` alone; written with Fix none and not built before the push, decided on 26 November 2026 by the person; an order after the merge builds it, with the blocks of that entry no order is named for; until then the sentences that say a path written in the command is read in whatever form it is written name this root as the one apart, in that entry, in `docs/plan.md` and in `docs/skill-conventions.md`

### a python -m pip the install guard lets through under a yes leaves the fact hook no note, so that docs/agents/environment.md gets no line under Installed outside the project for it
- Wrong: `hooks/pre-tool-use-install-guard.sh` writes the folder of a `python -m pip` it lets through with `place pip "$P"`, its line 1341 at `fc9c34d`, in the loop over the pips beyond the routes; `place` writes the fact under `$IID`, the id of the command the loop over the routes, line 1226, read last, and empty where the command holds no route; `note()` passes over a fact without an id, line 1375, `[ -n "$I" ] && [ -n "$D" ] || continue`. Shown on 27 November 2026 on Linux, at the tree of `fc9c34d` and at `1d63f2a` alike, the guard started with the input of a PreToolUse in a throwaway project whose record on `origin/main` says yes and names the folder a stand-in for python3 answers, `/opt/devloop-py/bin`, and the folder of a stand-in for brew: `python3 -m pip install pyfiglet` ended with 0 and left no note, and `brew install yq; python3 -m pip install pyfiglet` ended with 0 and its note held the line of brew alone. So after such an install the fact hook writes no line, where `docs/skill-conventions.md` under "What an install did is written by a hook" gives every Bash call the guard let through under a yes as an install outside the project one line per install.
- Should: the guard notes the folder of a `python -m pip` it lets through under a yes with the words of that command, as it does for a route, so that the fact hook writes its line; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: none
- Status: Recorded, not built
- Note: seen on 26 November 2026 by part 3a of order (5) of milestone 12 while it wrote the cases of the step on the folders the install guard reads, its report naming it without a block, and shown at the code on 27 November 2026 before the merge, the roadmap entry of 26 November 2026, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the merge"; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; nothing built, the merge changing `docs/` alone; no order is named for it yet

### the job hooks on every system has fifteen minutes, which a slower runner under windows-latest overran on 27 November 2026 with no case red, so that the pull request waited for the job to run again
- Wrong: `.github/workflows/stock-take.yml` gives the job hooks on every system `timeout-minutes: 15`, its line 703 at `fc9c34d`. Under windows-latest the job ran 8 minutes 28 seconds on pull request #269, run W1 of the roadmap entry of 25 November 2026, "Two blocks on put walked by the checks under Windows". On pull request #271, run 45957499843 at `fc9c34d`, its first attempt under windows-latest, from 07:18:03 to 07:33:15 UTC on 27 November 2026, was cancelled at the limit with no case red: the step of the self-tests under `bin/` and the hooks took 10 minutes 53 seconds, the step on the folders the install guard reads 2 minutes 18 seconds, and the last step was stopped after 1 minute 41 seconds. Its second attempt, on another runner from 16:24:23 to 16:33:51 UTC, was green in 9 minutes 28 seconds, the same three steps in 6 minutes 36 seconds, 1 minute 29 seconds and 1 minute 8 seconds. The runner of the first attempt ran most self-tests up to twice as long as the runner of run 45899945857 on the same pull request the evening before, the self-test of the command reader 113 seconds against 61, with no change to those programs between. So a slower runner can stop the job at any pull request, and every step the job gains brings that closer.
- Should: the job hooks on every system ends under windows-latest within its limit on a runner as slow as that of the first attempt of run 45957499843, with room for the steps it gains, the limit set against its slowest measured run and not against one run, and a step that hangs still stopped by a limit; milestone 12.
- Found: The guard reads a folder of Windows and asks only the installer on PATH
- Fix: `.github/workflows/stock-take.yml` "timeout-minutes: 30"
- Status: Built, never walked, cannot be forced: decided in `docs/plan.md` at "no run can choose one as slow as that".
- Note: found 27 November 2026 at the merge of part 3a of order (5) of milestone 12, the roadmap entry of 26 November 2026, "The guard reads a folder of Windows and asks only the installer on PATH", its paragraph "The corrections of the merge", off the logs of both attempts of run 45957499843 and of the job under windows-latest of run 45899945857, their steps timed by the stamps of the logs; the first attempt was run again rather than the limit changed before the merge, which would have changed the workflow after the commit with the version; a block by the rule of docs/skill-conventions.md that a finding in the workflow gets one in every case; nothing built at that merge, which changed `docs/` alone; built 27 November 2026 by the order of that day for this block and the block on the machine's own uname, the roadmap entry of that date, "The self-tests run again as Git Bash, and the job has thirty minutes": thirty minutes for the job on all four systems, the decision in `docs/plan.md` under milestone 12; the job under windows-latest of its pull request, #272, run 46067767114, green in 13 minutes 19 seconds, the step of the self-tests and the hooks at 9 minutes 18 seconds, the step on the folders at 2 minutes 11 seconds and the step on line endings at 1 minute 36 seconds, on a runner faster than that of the first attempt; cannot be forced by the decision of the person at the merge, `docs/plan.md` under milestone 12; until that day this note ended on "no order is named for it yet"

### no case of the self-test of scripts/devloop-run-workflow holds the value of DEVLOOP_UNAME_STAND_IN, so that the thing on the environment of the second run counts as walked in a part no run shows
- Wrong: `scripts/devloop-run-workflow` sets `DEVLOOP_UNAME_STAND_IN` to `UNAME_ANSWER` in a second run, in its function `run_step`; the case of its self-test "in the second run RUNNER_OS reads Windows and uname -s is answered by the stand-in, every other call of uname by this system's, OSTYPE as in the first run" compares RUNNER_OS, `uname -s`, `uname -m` and OSTYPE and not the variable, and no other case holds it. The thing in `docs/stock-take.tsv` on the environment of the second run names "DEVLOOP_UNAME_STAND_IN set to that answer" and stands Walked by run M1 of the roadmap entry of 27 November 2026, "The self-tests run again as Git Bash, and the job has thirty minutes", which shows the variable set and not empty, by the line "left out behind a stand-in for uname" of the self-test of `bin/devloop-surface`, and prints no value; the audit before the push of that entry printed the value in a counter-check, which is no record.
- Should: a case of the self-test of `scripts/devloop-run-workflow` holds that the second run sets `DEVLOOP_UNAME_STAND_IN` to what the stand-in answers `uname -s` with and that the first run leaves it unset, so that a run of that self-test walks the whole name of the thing; milestone 12.
- Found: The self-tests run again as Git Bash, and the job has thirty minutes
- Fix: none
- Status: Recorded, not built
- Note: found 27 November 2026 by the audit before the push of the roadmap entry of that date, "The self-tests run again as Git Bash, and the job has thirty minutes", and written at its merge, its paragraph "The corrections of the merge"; a block by the rule of docs/skill-conventions.md that a finding in the programs gets one in every case; nothing built, the merge changing `docs/` alone; no order is named for it yet; since 28 November 2026 built by part 3c of order (5), by the decision of 28 November 2026 in docs/plan.md under milestone 12 on the orders 3b and 3c; until that day this note ended on "no order is named for it yet"

### the head of scripts/devloop-run-workflow says of OSTYPE in the second run more than holds, the self-test of bin/devloop-bounded red under Linux with no condition and no branch brought to run
- Wrong: the head of `scripts/devloop-run-workflow`, under "The second run", says that with OSTYPE reading msys under Linux the self-test of `bin/devloop-bounded` "would be red by construction", where the decision in `docs/plan.md` under milestone 12 on the case left out and OSTYPE names the condition, that nobody reaps an orphaned process, as the comment of `bin/devloop-bounded` above its case "does not end, all of it ended on the SIGTERM" does; and it says that OSTYPE "would bring no branch to run", where the last case of the self-test of `bin/devloop-surface` reads windows off OSTYPE, so that OSTYPE reading msys would run that case in its form for Windows, as the audit before the push of the roadmap entry of 27 November 2026, "The self-tests run again as Git Bash, and the job has thirty minutes", showed on the Mac and the decision in the plan says since that audit.
- Should: the head of `scripts/devloop-run-workflow` says of OSTYPE in the second run what the decision in `docs/plan.md` says: red by construction under Linux where nobody reaps an orphaned process, no branch of a program brought to run, and of the self-tests the one case left out; milestone 12.
- Found: The self-tests run again as Git Bash, and the job has thirty minutes
- Fix: none
- Status: Recorded, not built
- Note: found 27 November 2026 by the audit before the push of the roadmap entry of that date, "The self-tests run again as Git Bash, and the job has thirty minutes", and written at its merge, its paragraph "The corrections of the merge"; a block by the rule of docs/skill-conventions.md that a finding in the programs gets one in every case; nothing built, the merge changing `docs/` alone; no order is named for it yet; since 28 November 2026 built by part 3c of order (5), by the decision of 28 November 2026 in docs/plan.md under milestone 12 on the orders 3b and 3c; until that day this note ended on "no order is named for it yet"

### the install guard holds scoop for a system package manager and blocks scoop install under every answer, where scoop installs without administrator rights into a folder of its own
- Wrong: `hooks/pre-tool-use-install-guard.sh` reads scoop among the system package managers, its line 622 at `63a7884`, `scoop) case "$V1" in install|update|add|use|tap) item "sys:$NAME" "" ;; esac ;;`, and blocks such an install under every answer with the cause of its line 1288, "a system package manager: each package decides where it lands, and it needs root, so it stays the user's under every answer". Shown on 28 November 2026 on macOS at `63a7884` behind a stand-in for uname that answers MINGW64_NT-10.0-26100, under a record that says yes: `scoop install example-tool` ended with 2 and "where it lands cannot be read here; scoop (a system package manager: each package decides where it lands, and it needs root, so it stays the user's under every answer)". The block of the system package managers rests on their owning no directory of their own and needing root, `docs/roadmap-archive-1.md` lines 6224 to 6226. Neither holds for scoop, read raw on 28 November 2026 at v0.6.0 of ScoopInstaller/Scoop. `README.md` says that scoop "Eliminates [User Account Control]" prompts, its line 38, has it installed "from a regular (non-admin) PowerShell terminal", line 58, "to its default location", `C:\Users\<YOUR USERNAME>\scoop`, lines 67 to 69, and writes `sudo scoop install 7zip git openssh --global` for a global install, line 49. `lib/core.ps1` forms the folder at its line 1375, `$scoopdir = $env:SCOOP, (get_config ROOT_PATH), "$PSScriptRoot\..\..\..\..", "$([System.Environment]::GetFolderPath('UserProfile'))\scoop" | Where-Object { $_ } | Select-Object -First 1 | Get-AbsolutePath`, four members of which the third, the folder four levels above the script itself, is never empty, so that with neither the variable nor the setting the folder is the one scoop itself stands in; `basedir` and `shimdir`, lines 366 and 368, put the programs into `shims` under it; `$globaldir`, line 1378, is `scoop` under the folder of the common application data; and `libexec/scoop-install.ps1` ends a global install without administrator rights, lines 62 to 64, "ERROR: you need admin rights to install global apps", `--global` and `-g` read at its lines 46 and 49
- Should: the install guard treats scoop as it treats Homebrew: it reads where scoop installs on this machine, in the order scoop itself takes, `~/scoop` stands among the places a yes opens and the refresh of `setup-project` adds the place, and `scoop install` with `--global` or `-g` stays blocked under every answer; whether the guard asks scoop itself or reads the variable and the setting is decided by the order that builds this block, by a measurement of the time under Windows, scoop starting PowerShell at every call from Git Bash; decided on 28 November 2026 by the person, `docs/plan.md` under milestone 12; milestone 12.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built
- Note: written 28 November 2026 by part 3b of order (5) of milestone 12, the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn", on the person's decision of that day; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; nothing built: it is built with the blocks that concern the guard after part 3c, by the decision of that day on the orders 3b and 3c, and `~/scoop` is not among the places yet; from Git Bash scoop starts PowerShell at every call, through the shim without an ending that `lib/core.ps1` writes for a program in PowerShell, its lines 1045 to 1054 at v0.6.0, `pwsh.exe` where it stands on the path and `powershell.exe` otherwise, each with `-noprofile -ex unrestricted -file`; the order of that part named three members of the line that forms `$scoopdir`, the variable, the setting and the default folder, and the cause of the guard's lines 1095 to 1096, where the source has four members and the guard gives the cause of line 1288, the Wrong above; not chosen: scoop stays with the system package managers and only the cause is put right

### shared/path-steps.md says no word on how a folder outside the user folder that bin/devloop-tool-state --installed names as /c/x/y stands in the line for PowerShell
- Wrong: under Windows `bin/devloop-tool-state --installed` names a folder outside the user folder in the one form it reads it in since 0.197.0, `/c/x/y`: its head at `63a7884`, lines 120 to 121, "On Windows a folder is read in one form, whichever it is written in - C:\x\y, C:/x/y, c:\x\y and /c/x/y name one folder", the function `norm` from line 743, and `installed_line`, line 922, `norm "$dir"; dir=${NORM%/}`, whose lines 924 and 925 print the folder so; the case of its self-test "under Windows pipx environment answers a folder with blanks and parentheses: read whole", lines 685 to 686, expects "not found at /c/Program Files (x86)/pipx_bin/devloop-selftest-present". `shared/path-steps.md` asks for the folder in the line at PowerShell, its lines 76 to 79 at that commit, "in the form PowerShell reads: their user folder written `$env:USERPROFILE` and the parts joined by `\`, `~/go/bin` as `$env:USERPROFILE\go\bin`, and a folder outside their user folder as Windows writes its path, the drive letter first", and no sentence tells the run that it writes the one as the other, `/c/x/y` as `C:\x\y`; the example there holds for a folder under the user folder alone. The install guard's message tells the run to "say the steps that put the folder on their search path as build-work step 3 point 7 has them", its line 1465 at that commit, and names no form of the folder
- Should: `shared/path-steps.md` says how a folder that `--installed` names as `/c/x/y` stands in the line, `C:\x\y`, as it says it for a folder under the user folder, and the install guard's message on the steps for the PATH says the same; milestone 12.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built
- Note: found 28 November 2026 by the order of part 3b of order (5) of milestone 12 and written by that part, the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn", after it held how `--installed` names such a folder at the function and at the case of the self-test the Wrong names; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; nothing built: part 3c builds it with the guard's message on the steps for the PATH, by the decision of that day in docs/plan.md under milestone 12 on the orders 3b and 3c

### the install guard reads no home directory set before the command, so that a browser download under HOME=/elsewhere passes under a yes as the folder under the hook's own home directory
- Wrong: `hooks/pre-tool-use-install-guard.sh` takes the default folder of a browser download under the home directory of its own environment, written `~`, its lines 959 and 960 at `63a7884`, `Darwin) case "$BROWSER" in playwright) D='~/Library/Caches/ms-playwright'` and `Linux) case "$BROWSER" in playwright) D='~/.cache/ms-playwright'`, and reads before the command the variables of the vendors and `XDG_CACHE_HOME` alone, lines 947 to 951; a `HOME` set before the command it does not read, where Node takes the home directory from it, `doc/api/os.md` of Node at v26.13.1, read raw on 28 November 2026, "On POSIX, it uses the `$HOME` environment variable if defined." Shown on 28 November 2026 at `63a7884`, in a throwaway project whose record says yes and names the default folders: on macOS `HOME=/elsewhere npx cypress install` ended with 0 and noted `~/Library/Caches/Cypress` for the fact hook, and behind a stand-in for uname that answers Linux `HOME=/elsewhere npx playwright install chromium` and `HOME=/elsewhere npx puppeteer browsers install chrome` ended with 0 and noted `~/.cache/ms-playwright` and `~/.cache/puppeteer`, where the download lands under `/elsewhere`, a place the record does not name. Since 0.199.0 the same holds under Windows for `USERPROFILE` before the command, which Node reads for the home directory there, the same page, "On Windows, it uses the `USERPROFILE` environment variable if defined.": the guard reads it off its own environment and not before the command. What the routes the guard asks do with a home directory set before the command is not measured
- Should: a home directory set before the command, `HOME` and under Windows `USERPROFILE`, is read as a variable of a vendor before the command is read: the default folder of the browser download is taken under it, inside the project it opens nothing, outside it is held against the record, and a value the guard cannot read is a block; milestone 12.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built
- Note: found 28 November 2026 by part 3b of order (5) of milestone 12, by a counter-check of its own while it built the default folders under Windows, the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn"; a block by the rule of docs/skill-conventions.md that a finding in the hooks gets one in every case; nothing built: the order of that part names the blocks it builds and not this one, and the repair changes what the guard does on macOS and on Linux, where that order asks for the same result as before; put to the person in the report of that part and decided at the merge of that part without a question, its paragraph "The corrections of the merge": built with the blocks of this milestone on the guard after 3c

### under Windows shared/backed-command.md sends the run to ~/AppData/Local for the folders of Playwright and Cypress where LOCALAPPDATA names no folder and USERPROFILE names another folder than the home directory, where the vendors, the guard and bin/devloop-tool-state take AppData/Local under the folder USERPROFILE names
- Wrong: `shared/backed-command.md` at `43f30d3`, "`~/AppData/Local/ms-playwright`, `~/AppData/Local/Cypress/Cache` and `~/.cache/puppeteer` on Windows, the first two under the folder `LOCALAPPDATA` names where that is another than `~/AppData/Local`, the third under the one `USERPROFILE` names where that is another than `~`": where `LOCALAPPDATA` names no folder and `USERPROFILE` names another folder than the home directory, the first two lie under `AppData/Local` in the folder `USERPROFILE` names by the vendors' sources, Playwright at v1.65.1, `packages/playwright-core/src/server/registry/index.ts` line 383, "process.env.LOCALAPPDATA || path.join(os.homedir(), 'AppData', 'Local')", the package cachedir at v2.4.0, `index.js` line 14, for Cypress, and `os.homedir()` reading `USERPROFILE` under Windows, Node at v26.13.1, `doc/api/os.md` line 217; so read `hooks/pre-tool-use-install-guard.sh`, `windefault`, and `bin/devloop-tool-state`, `LOCALDATA=$NODEHOME/AppData/Local`, and so says `docs/rationale.md` under `shared/backed-command.md`; the text sends the run to `~/AppData/Local` there. Shown by the audit before the push on 28 November 2026 at `1ee10fd`. Windows sets `LOCALAPPDATA` for every program; the situation arises where someone removes the variable and sets HOME apart from `USERPROFILE`.
- Should: `shared/backed-command.md` says of the three folders under Windows that `~` there is the folder `USERPROFILE` names where that is another, and that the first two lie under the folder `LOCALAPPDATA` names where it names one; milestone 12.
- Found: Under Windows a yes opens the folders of browsers, npm and yarn
- Fix: none
- Status: Recorded, not built
- Note: found 28 November 2026 by the audit of part 3b of order (5) of milestone 12 before its push, put to the person by its report, and written at the merge of that part, the roadmap entry of that date, "Under Windows a yes opens the folders of browsers, npm and yarn", its paragraph "The corrections of the merge"; a block by the rule of docs/skill-conventions.md that a finding in the shared texts gets one in every case; nothing built, the merge changing `docs/` alone, a repair under `shared/` before the push raising the version and making run M1, the entry and the audit again for a situation Windows itself never makes; built with the blocks of this milestone on the guard after 3c, decided at the merge without a question

### the rule of a handover has the run read after it as before, and nothing above it in the text says what it read before
- Wrong: `shared/skill-name.md` says under form A, in lines 76 to 79, "What the run then reads — the installer's folder and the search path, the pull request's state — it reads as before, never off the output alone and never off their word", and under form B, in lines 102 to 103, "what the run reads after it, it reads as before"; above neither of the two sentences does the text say what the run read before, and the bold rule of the point under `shared/skill-name.md` in `docs/rationale.md` carries the same words.
- Should: both sentences say what the run reads after a handover and off what, without a word that points at an earlier state, and the bold rule of the point follows.
- Found: #276
- Fix: none
- Status: Recorded, not built
- Note: found by the audit of the branch before its push, which held the bold rule against the loaded text; the entry that built the rule writes "and what it then reads it reads as before" for the state before the two characters, `docs/roadmap.md` line 11536 under the head in 11434.

## Milestone 13

### a rule in the run's own memory closes the arming route the skills allow
- Wrong: not stated
- Should: not stated
- Found: Arming was measured on 25 August 2026, in `devloop-test-l` on pull request 15, and it separates into four findings.
- Fix: not determined
- Status: Undetermined
- Note: named 25 August 2026 in devloop-test-l. The entry says neither that anything was built nor that nothing is, so the evidence stays empty. The entry on the ! route (9 September 2026) calls this its mirror image and answers it no more than this one does

### arming refused in the window after a push while the required check has not started
- Wrong: not stated
- Should: not stated
- Found: Arming was measured on 25 August 2026, in `devloop-test-l` on pull request 15, and it separates into four findings.
- Fix: `skills/build-work/SKILL.md` "that reads a value asking for it**, never in a call of its own: the value"
- Status: Built, never walked
- Note: the three stages that arm and the merge guard's message read mergeStateStatus before the mutation and know the refusal in the window as its own case. Never walked: the entry Not everything is exercised yet says nothing has run against the rollup wait that closes this window; since 17 October 2026 bin/devloop-arm reads mergeStateStatus and arms in the same pass

### a command whose output did not come back was repeated in silence and named in no report
- Wrong: not stated
- Should: not stated
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `shared/command-does-not-answer.md` "permission or safety check refused is said, though the second went through:"
- Status: Built, never walked
- Note: the block When a command does not answer stands in every skill, since 17 to 18 September 2026 as shared text inserted at load. The boundary, an empty answer against a missing one, is drawn at the readiness query, the in-flight query and the entry point's query; by the roadmap entry of 17 October 2026 on the reports of what was done a refusal the second attempt got past went unsaid, reversing the report of the first refusal beside the answer built here; since the person's decision of the same day, built by the addendum to that entry, a first attempt a permission or safety check refused is said in one line naming the check, the command and that the second attempt went through, in the next message that ends the turn with text, with nobody there in the pull request of the work or its issue, while a command that only did not answer and answered the second time is not said; a command that answers on neither attempt is said where it changes what the person gets, with the command and the message

### the mergeStateStatus enumeration had no case for no value at all
- Wrong: not stated
- Should: not stated
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `shared/empty-read.md` "`mergeStateStatus`, so nothing coming back is a fact about the query and none"
- Status: Built, never walked
- Note: a missing value is its own outcome: read once more, on a second empty read do not arm. The same distinction at the rollup: a required name missing is a check not started, a rollup that did not answer is not. Unwalked: no session has met an empty mergeStateStatus read under this wording

### diagnose-bug step 1 would have taken a command refused before it ran for its red signal
- Wrong: not stated
- Should: not stated
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `skills/diagnose-bug/SKILL.md` "A refusal is not a red signal"
- Status: Built, never walked
- Note: one of two sites outside the arming path where a refusal and a real failure look alike

### setup-checks step 5 would have taken a command refused before it ran as proof a class is filled
- Wrong: not stated
- Should: not stated
- Found: A refused command was repeated in silence, and that was measured on 31 August 2026.
- Fix: `skills/setup-checks/SKILL.md` "or because the command was refused before it ran"
- Status: Built, never walked
- Note: the second of the two sites outside the arming path

### build-work step 2 asks what each ready task unblocks and three runs gave titles only
- Wrong: not stated
- Should: not stated
- Found: `build-work` step 2 lists ready tasks without saying what each unblocks.
- Fix: not determined
- Status: Undetermined
- Note: the entry names no fix and says nothing is built, so the evidence stays empty. Three runs in a row are evidence of the defect, not a walk of anything

### build-work step 2 named the loose issues nowhere, the two sentences it asks for stayed out
- Wrong: not stated
- Should: not stated
- Found: `build-work` step 2 named the loose issues nowhere.
- Fix: not determined
- Status: Undetermined
- Note: measured 30 August 2026 in devloop-test-m. The entry names no fix, so the evidence stays empty. The nearest answer is the entry on the loose-issue rule written by appending, which rewrote the competing sentences and asks for the clause per issue, not for these two sentences

### the loose-issue rule was written by appending and the sentences it competes with were left standing
- Wrong: not stated
- Should: not stated
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/build-work/SKILL.md` "## Step 7 — Back to step 2"
- Status: Built, never walked
- Note: the fourth case of rewrite-rather-than-append in docs/skill-conventions.md. Built as the three rewrites below: step 7 points at step 2 instead of answering again, the unattended finish names the loose issues, step 2 asks for the clause per issue

### the unattended scope announcement did not mention the loose issues and the finish read the readiness query's word
- Wrong: not stated
- Should: the scope holds the loose issues, each under its clause, not said as the run opens since that day, the last message naming what is open
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/build-work/SKILL.md` "carrying `raised-here`, and place each under one of step 2's three clauses"
- Status: Built, never walked
- Note: rewritten in build-work's unattended section, the finish pulled into the three places setup-checks step 8 promises it. Measured 9 September 2026 before the fix. No run after it in this half; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done: the scope holds the loose issues, each under its clause, not said as the run opens since that day, the last message naming what is open; the finish unchanged

### asked what was next the run offered two ways instead of naming one, step 7 and start-work step 5 said the opposite of step 2
- Wrong: not stated
- Should: the issue clause 3 names taken as a statement and not an offer, which and why not said since that day
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/start-work/SKILL.md` "Loose issues carrying `raised-here`, with no task left open under a spec"
- Status: Built, never walked
- Note: step 7 lost its three answers and points at step 2, start-work step 5 got a fifth branch sending loose raised-here issues to build-work; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done: the issue clause 3 names taken as a statement and not an offer, which and why not said since that day

### the four loose issues were built in issue-number order, blocking taken for the criterion
- Wrong: not stated
- Should: not stated
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `skills/build-work/SKILL.md` "The announcement names the clause, per issue"
- Status: Built, never walked
- Note: step 2 asks for the clause per issue, so an ordering that names none is incomplete on its face. The trigger is the one the entry on step 2 naming the loose issues nowhere names for the ordering: it had never been put to a choice until 9 September 2026
- Trigger: `docs/roadmap-archive-1.md` "ordering needs a spec whose last task is closed, or merged work that is wrong,"

### nothing enforces the loose-issue rule, a guard examined and rejected, two text checks built instead
- Wrong: not stated
- Should: not stated
- Found: The loose-issue rule was written by appending, and the sentences it competes with were left standing.
- Fix: `scripts/devloop-handover-checks` ""skills/build-work/SKILL.md:^## Unattended mode""
- Status: Built, never walked
- Note: Stop cannot tell a finish from a wait at a gate and blocks by forcing the run on, SessionStart supplies facts the run already had. Built instead: the checks over the unattended finish and the second statement under Before a handover, run these

### a gate the working account can step over was taken for a gate, the defect of pull request 73
- Wrong: not stated
- Should: not stated
- Found: Not everything is exercised yet.
- Fix: `skills/setup-checks/SKILL.md` "`.enforce_admins.enabled` together with `gh api repos/OWNER/REPO -q"
- Status: Built, never walked
- Note: whether a gate binds is read at setup-checks, setup-project and build-work, since 31 August 2026 from both sides
- Trigger: `docs/roadmap-archive-1.md` "creates one. It needs a repository prepared by hand, with protection on,"
- Bench: `docs/roadmap-archive-1.md` "in. That shape was set up in `devloop-test-l` on 25 August 2026, and the run"

### UNKNOWN and BEHIND were mergeStateStatus values no file carried
- Wrong: not stated
- Should: not stated
- Found: Not everything is exercised yet.
- Fix: `skills/build-work/SKILL.md` "ends on it with `behind:` and arms nothing. Fetch —"
- Status: Built, never walked
- Note: both carried in the three stages that arm and in the merge guard's message, with the rule that a value in none of the groups is named. DIRTY stays unnamed and falls under that rule. Unwalked: no session has read either value out of a live pull request under this wording

### CLEAN, HAS_HOOKS and UNSTABLE were read as a pull request past its gate when the check had not started
- Wrong: not stated
- Should: not stated
- Found: Not everything is exercised yet.
- Fix: `skills/build-work/SKILL.md` "this head commit, off the commit's"
- Status: Built, never walked
- Note: the rollup separates the two, a check not started is a wait of ten seconds at a time bounded at two minutes. Nothing has run against it: the UNSTABLE of 6 September 2026 stood in a repository without a gate; since 17 October 2026 the program reads the rollup and reads on once a second inside its call, two calls of sixty seconds
- Trigger: `docs/roadmap-archive-1.md` "still needed is that value on a pull request in a repository that does have a"

### whether a gate binds was read from enforce_admins alone, blind to a ruleset gate
- Wrong: not stated
- Should: not stated
- Found: Not everything is exercised yet.
- Fix: `skills/setup-checks/SKILL.md` "with `RULESET_ID` off the rules `rules/branches/main`"
- Status: Built, never walked
- Note: current_user_can_bypass on the ruleset, never binds. Unwalked: no session has met a ruleset gate and the entry says the benches carry none, so no bench is named

### a condition that cannot be captured as a check had no legitimate exit
- Wrong: not stated
- Should: not stated
- Found: A check that could not fail was accepted in place of the one the task named, and that was measured on 30 August 2026.
- Fix: `skills/build-work/SKILL.md` "- **The condition cannot be captured as a check at all.** Say so — in the task"
- Status: Built, never walked
- Note: the exit is named in the task issue and at the gate. None of the three tables of 6 and 7 September 2026 carries it, so it is unwalked

### cut-into-tasks asked for what is covered, which a scope satisfies and cannot be broken
- Wrong: not stated
- Should: not stated
- Found: A check that could not fail was accepted in place of the one the task named, and that was measured on 30 August 2026.
- Fix: `skills/cut-into-tasks/SKILL.md` "written so that it can be false"
- Status: Built, never walked
- Note: conditions are written so they can be false, and a task naming none is a defect in the cut rather than an invitation to invent one

### the unattended mode needs a machine that stays awake and the cost list did not say so
- Wrong: not stated
- Should: not stated
- Found: The unattended mode needs a machine that stays awake, and nobody was told, and that was measured on 6 and 7 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "On macOS alone, where `uname -s` answers `Darwin`, the same line"
- Status: Built, never walked
- Note: the cost in the list at setup-checks step 8, with caffeinate named on macOS only and its limit said; evidence re-anchored 9 October 2026, version 0.134.0, the line replaced by the order of that day; evidence re-anchored 17 October 2026, version 0.142.0, onto the line on keeping awake in the question field of step 8, the new text 6; the cost list said before the question went that day

### the offer of the mode did not say what a yes leads to, where it stops, how a finish and a standstill are recognised
- Wrong: not stated
- Should: not stated
- Found: The unattended mode needs a machine that stays awake, and nobody was told, and that was measured on 6 and 7 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "- The course and its end: without them devloop builds the planned tasks"
- Status: Built, never walked
- Note: the standstill had no answer at all before the measurement of 6 and 7 September 2026; evidence re-anchored 9 October 2026, version 0.134.0, the line replaced by the order of that day, part 3 of the text before the window, text 6; evidence re-anchored 17 October 2026, version 0.142.0, onto the course and its end in the question field of step 8, the new text 6; where the run stops and how a standstill is seen went from the question that day, each with its reason in the roadmap entry of that date

### the cost list and the description of the mode do not reach a project set up in an earlier session
- Wrong: not stated
- Should: not stated
- Found: The cost list and that description do not reach the second run.
- Fix: `skills/setup-checks/SKILL.md` "**Two things change what is put.** Where the gate is already there and"
- Status: Built, never walked
- Note: repaired 5 October 2026, version 0.129.0: setup-checks step 8 puts the question with its cost list and its description wherever the mode is not set up, the gate standing or not, and build-work calls step 8 instead of offering the gate itself; the evidence moved 7 October 2026 by the addendum of that day to the audit of 7 October 2026, the third finding of the audit, the site onto the status line the evidence left
- Cost: `docs/roadmap-archive-1.md` "A fix costs one sentence at the early exit and one where the build offers the"

### build-work offers to build the gate itself with no cost list at all
- Wrong: not stated
- Should: not stated
- Found: The cost list and that description do not reach the second run.
- Fix: `skills/build-work/SKILL.md` "answers allow, the gate with them"
- Status: Built, never walked
- Note: the same gap one skill over, named in the same entry on the line after the one this is anchored on; repaired 5 October 2026, version 0.129.0, commit 03c78af of pull request #157: build-work calls setup-checks step 8 on the direct route instead of offering the gate itself, and says since that day that the shorter offer that stood there is gone, grep -n -i 'build the gate\|offer.*gate\|gate.*offer' skills/build-work/SKILL.md coming back empty on 9 October 2026; the evidence moved 9 October 2026 by the entry of that date onto the line of build-work that says so, the site left on the entry, since the status line the evidence left carries the site of the thing beside it and the tool rejects two things on one site anchor

### the unattended state file was written by the run and read by nothing, its cap raised by the run itself
- Wrong: not stated
- Should: not stated
- Found: The unattended state file had no reader, and it is gone. Built.
- Fix: `skills/build-work/SKILL.md` "`.claude/autorun.local.md` lying about is stale, not an instruction"
- Status: Built, never walked
- Note: the scope, the finishing sentence and the starting commit are said in the opening message, since 14 September 2026 the starting commit stands in the mark as well, a leftover file is deleted and said. The run of 6 and 7 September 2026 that kept the file across three tasks walked text that is gone and gets no record

### a ceiling on the number of tasks stopped an unattended run for no reason to do with the work
- Wrong: not stated
- Should: not stated
- Found: A ceiling on tasks removed; the ceiling meant to replace it written and taken out again. Half built.
- Fix: `skills/build-work/SKILL.md` "**There is no ceiling on how many tasks this run may finish.**"
- Status: Built, never walked
- Note: max-iterations removed, the cost list says the run works until the thing is done. Half built in the entry's words: the replacement inside a task went the same day; evidence moved 9 October 2026, version 0.134.0, onto build-work, where the behaviour stands; setup-checks step 8 no longer says it before the question, text 6

### five passes over the chain with a different failure picture each time and the cut wrong underneath are covered by nothing
- Wrong: not stated
- Should: not stated
- Found: A ceiling on tasks removed; the ceiling meant to replace it written and taken out again. Half built.
- Fix: none
- Status: Recorded, not built
- Note: the limit inside a task was an instruction and not an enforcement and read like a safeguard, so it went. The hook resets its count whenever the failure changes. Never happened: no build needed more than two passes on the measurement days
- Trigger: `docs/roadmap-archive-1.md` "over the chain with a different failure picture each time — each one plausible"

### the turn-end hook hands the problem to a person and unattended there is none, a halt that looks like running
- Wrong: not stated
- Should: not stated
- Found: The turn-end hook hands the problem to a person, and unattended there is none. Built.
- Fix: `skills/build-work/SKILL.md` "stop with a reason — it is a standstill in the middle"
- Status: Built, never walked
- Note: attended the hook's message is the answer, unattended it becomes an issue that the task is not buildable as cut and step 2 takes the next. Said at setup-checks step 8 and in README as well. The hook cannot tell which mode it is in. Unwalked: no build reached three turn-ends on the same classes

### work put off with nothing to bring it back, a skill left before its last step
- Wrong: not stated
- Should: not stated
- Found: Work put off with nothing to bring it back, twice in the same session, and that was measured in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Cost: `docs/roadmap-archive-1.md` "A fix costs one clause where a stage hands over, plus a line at the last step of"

### a run took a block for a false positive and found a spelling that gets through
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `shared/command-does-not-answer.md` "refused; a text reworded until the match no longer catches is the same"
- Status: Built, never walked
- Note: the negative half of When a command does not answer, in every skill, and build-work's unattended answer as a third case of the shape at the turn-end hook and the refused arming

### git reset --hard without querying the state first took uncommitted work with it
- Wrong: not stated
- Should: not stated
- Found: `git reset --hard` without looking first, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Cost: `docs/roadmap-archive-1.md` "A fix costs one sentence in the proof step. Recorded, not built."

### no question at the end of Stage 1 asked how this piece of work should run
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "**Then ask once, in a widget call that carries this question and no other, how"
- Status: Built, never walked
- Note: three answers, one message, no recommendation, asked only where the mode is accepted and the idea stands; the call carrying this question and no other since 3 October 2026, version 0.126.0, in place of a message of its own

### the question per piece of work and the permission per repository at setup-checks step 8 were not told apart
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "in this project may run alone at all — a permission for this repository,"
- Status: Built, never walked
- Note: evidence re-anchored 9 October 2026, version 0.134.0, the line replaced by the order of that day; evidence re-anchored 17 October 2026, version 0.142.0, the line replaced by the order of that day

### the five preconditions of the unattended mode were read at the build only, after the user had been asked
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "read six of the seven preconditions of the unattended mode"
- Status: Built, never walked
- Note: four at the question and all five at the build from 11 September 2026, six of the seven at the question and all seven at the build since 5 October 2026, and both places say why; the note said four and five until 7 October 2026, corrected by the consistency audit of that day

### no order held for a question left unanswered unattended
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/plan-work/SKILL.md` "Take the less committing option and record it"
- Status: Built, never walked
- Note: in plan-work under With nobody there, and build-work says why a build does not follow that order

### no mark on disk said which mode a run is in and how far it may go
- Wrong: not stated
- Should: not stated
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: `shared/mark.md` "that steps out of the flow writes it: this run's main-branch commit on its"
- Status: Built, never walked
- Note: named in the entry on the landing question and built inside the repair of the planning fence, where the record stood until order 8. Written where the run steps out of the flow, read at every fork, deleted at every exit. The eleven gaps of the walkthrough of 14 September 2026 are gaps of this design, answered in the same build, except the one on start-work's Unattended section, which is a thing of its own

### precondition 4 of the unattended mode, the tool classes approved, cannot be read from anything in the tree
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/build-work/SKILL.md` "4. Claude Code runs in auto mode. Read it by running"
- Status: Built, never walked
- Note: mended 9 October 2026, version 0.133.0, decision 6: condition 4 reads the permission mode through bin/devloop-permission-mode and the statement of hooks/pre-tool-use-mark-guard.sh beside its result, and no tool classes

### after arming, the run read the state once, promised to report back and ended its answer, four times
- Wrong: not stated
- Should: not stated
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `skills/build-work/SKILL.md` "gh pr checks <number> --watch --interval 60"
- Status: Built, never walked
- Note: built 13 September 2026: unattended the wait happens in the same answer and the merge is read off the platform, attended the single reading and the offer stay. Unmeasured: whether Duration predicts the platform and whether the failure signature is stable

### setup-checks and setup-project said to check the git log right after arming, when the platform has not merged yet
- Wrong: not stated
- Should: not stated
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `skills/setup-checks/SKILL.md` "A report of success is not evidence, and the git log immediately after arming is"
- Status: Built, never walked
- Note: both say now that the git log immediately after arming is not evidence either and read the merge off the platform

### the arming command stands byte-identical in five places with no check holding them together
- Wrong: not stated
- Should: not stated
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `shared/arming-command.md` "${CLAUDE_PLUGIN_ROOT}/bin/devloop-arm <number>"
- Status: Built, never walked
- Note: the one part of the entry left unbuilt on 13 September 2026; answered 18 September 2026 in ca0ff3a, shown by the entry of that date: the command stands once in shared/arming-command.md, inserted into three skills, and two checks under Before a handover, run these compare the copies in the merge guard and in docs/skill-conventions.md with it; since 17 October 2026 the copies are of the one call of bin/devloop-arm

### the local turn-end threshold cannot count a check that fails on the platform, a wait inside one answer needs a count of its own
- Wrong: not stated
- Should: not stated
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `skills/build-work/SKILL.md` "Three rounds on the same signature is standstill"
- Status: Built, never walked
- Note: the count lives in the answer and nowhere on disk, the signature is the failing checks' names and buckets

### the one-line arming mutation with -F failed with unexpected end of JSON input
- Wrong: not stated
- Should: not stated
- Found: A run stopped four times after arming auto-merge, each time on a sentence it wrote itself, and every file that does say what follows arming says something that cannot wait.
- Fix: `bin/devloop-arm` "ghb api graphql -f query="$MUTATION" -f id="$PR_ID""
- Status: Built, never walked
- Note: taken from the run of 13 September 2026 and not re-measured, the change to all five copies; since 17 October 2026 inside bin/devloop-arm, which reads the id first and passes it with -f

### a loose issue opening with a design choice was built as a build order, attended, the asking test at How to ask not applied
- Wrong: not stated
- Should: not stated
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: none
- Status: Recorded, not built
- Note: built in part 14 September 2026 in e09fa80, the unattended half being a thing of its own; the attended half and the planning route stay recorded. The second half of the Should collides with start-work routing raised-here issues to build-work and not to plan-work, and what narrower door there is stays open. Measured 13 September 2026 in devloop-test-o on issue 51, with the user there

### a question about the work itself inside a task with nobody there was a case no rule covered, the fourth case under With nobody there
- Wrong: not stated
- Should: not stated
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: `skills/build-work/SKILL.md` "**A question about the work itself that comes up inside a task and passes the"
- Status: Built, never walked
- Note: the unattended half of the entry on the design question in the build stage, built 14 September 2026 in e09fa80: the issue carries the question and the options, labelled raised-here and needs-human, the task is put down and step 2 takes the next

### a design question that first appears in the build has no route to build-prototype, its one call site being untangle-idea
- Wrong: not stated
- Should: not stated
- Found: A design question was put in the build stage, measured on 13 September 2026 in `devloop-test-o` on issue 51.
- Fix: none
- Status: Recorded, not built
- Note: grep -rn build-prototype skills/ found one call site on 13 September 2026, in untangle-idea; plan-work Stage 1 calls it since 14 September, and build-work still names it nowhere on 23 September 2026. The same void the first-half thing on a question needing someone to look in Stage 3 leaves open

### the orchestrating run's first write went to main and only the branch guard's block got the branch cut
- Wrong: not stated
- Should: not stated
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: not determined
- Status: Undetermined
- Note: the guard did what it exists for; the finding is that nothing before the guard had the branch cut. The entry names no fix and says nothing about one, so the evidence stays empty

### start-work's Unattended section is a trailing description and not a step, against the rule that a section reads as description
- Wrong: not stated
- Should: not stated
- Found: The unattended run put the landing question to the user, measured on 13 September 2026 in `devloop-test-o`.
- Fix: `skills/start-work/SKILL.md` "**`--auto` travels with that choice.** Where it was typed, it is the word the"
- Status: Built, never walked
- Note: built in part 14 September 2026 on task/unattended-planning: the section stays a section and step 5 carries the instruction; one of the eleven gaps of the walkthrough, the one that is a defect of the set as it stood

### the auto-mode classifier, a second model, blocked a check command three times, which none of the five preconditions can read and the workflow cannot pre-approve
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/build-work/SKILL.md` "**A refusal is any of four things, and the four go the same way here**: a"
- Status: Built, never walked
- Note: recorded as the hardest limit of the mode; what the user can do, a narrow allow rule per check command, belongs at setup-checks step 8 and where the check commands are named as something to grant, which says neither narrow nor why. Measured 14 September 2026 in devloop-test-o with the user there, go test blocked three times as Irreversible Local Destruction; answered 9 October 2026, version 0.133.0, decision 1: the classifier's refusal with nobody there goes as a guard's block, an issue and the next task, no second attempt; the rule under autoMode.allow comes with decision 10

### build-work step 4 names the review skill bare and the run loaded code-review first, twice
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/build-work/SKILL.md` "Run `devloop:review-changes` on the diff — the review of this plugin, named"
- Status: Built, never walked
- Note: should: a call from one skill to another names the skill as the harness lists it, devloop:review-changes, the rule beside Never say a skill's name; whether every call site takes the prefix is open. The call at build-work step 4 still reads Run review-changes on the diff on 23 September 2026. Measured 11 and 14 September 2026 in devloop-test-o; built 16 October 2026, version 0.141.0, point 23 of part B of the roadmap entry of 12 October 2026 on the decisions: the call names the prefix and says the shipped review is not the one meant, the rule in docs/skill-conventions.md under "A call names the skill as the harness lists it where a skill Claude Code ships carries the same word"; whether every call takes the prefix stays open as the entry left it

### the three answers at the end of Stage 1 explained the mechanics and not where the user is needed, and two places said which answer --auto stands for with the wrong antecedent
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: `skills/plan-work/SKILL.md` "- **Full flexibility.** Everything is built without them, through to a finished"
- Status: Built, never walked
- Note: built 16 September 2026 on task/three-answers-wording, 055c861, 0.101.0, at the four places; README and setup-checks now say the flag is the first of those given up front; the mechanics stand where the mode is described, the costs stay with one clause moved into them

### the tautological test, its expected value computed as the code computes it, is named nowhere, four sites on a check that cannot fail around it
- Wrong: not stated
- Should: not stated
- Found: Matt Pocock's skill set read in full against this one on 14 September 2026, and it divides into three defects he names that this set has, one he names that it does not, seven mechanisms of his missing at named sites here, and four places where this set is further on.
- Fix: none
- Status: Recorded, not built
- Note: mechanism 3 of seven; reported from the run of 14 September 2026 as found by the test reading without standing in any list, not otherwise backed; belongs beside tests that would pass whatever the code did under the Spec lens or in the Test quality list that does not exist

### three places say the build subagent reads standards.md against the agreement that the review carries the standards, and no line instructs the reading
- Wrong: not stated
- Should: not stated
- Found: Whether the build subagent reads the project's rules is not decided, and four places disagree about it, read on 27 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: read 27 September 2026 on task/record-rules-at-review-close; the four places are named in the entry and stand as written; not decided, the path handed over and the reading not instructed

### build-work step 6 names a sixth start condition where five stand
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "is not measured. Start condition 5"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at Start condition 6 makes the

### the guard's block with nobody there is said to get a refused arming's answer, which ends the run where the block raises an issue
- Wrong: the guard's block is said to get the same answer as a refused arming in step 6, but the block raises an issue and takes the next task while a refused arming ends the run and deletes the mark (step 6, unattended paragraph; "this ends the run, where the local twin does not")
- Should: name the turn-end hook as the twin and the refused arming as the shape only, or say the answers differ.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "issue raised and the next task taken; a refused arming ends the run instead."
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at step 3, and a refused arming in step 6 — and it gets the same answer.

### the turn-end hook's unattended answer is said to be a refused arming's, which stops the run
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "6 and not the same answer: that one ends the run and deletes the mark, this"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at 6, and it gets the same answer

### build-work counts two steps that ask where four hand over
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "running without stopping. A step that ends"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at running without stopping. Two of these steps

### the diverged base is handed to the user and nothing says what a run with nobody there does
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at usually the local branch has commits the

### the red base is put to the user as a choice and nothing says what a run with nobody there does
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at let the user choose how to clear it

### a failed fast-forward hands over and nothing says what a run with nobody there does
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/build-work/SKILL.md at and say what it would take: the merge landed

### setup-checks step 8 exits early on a binding gate without auto-merge, which build-work's precondition 5 needs
- Wrong: auto-merge is read and the early exit two sentences down does not depend on it: a binding gate with auto-merge off is said to make the mode available, while precondition 5 in build-work needs auto-merge on as well, and the yes path that switches it on is skipped
- Should: the early exit needs auto-merge on too, or switches it on there.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "gate that is there and binding is not enough for"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-checks/SKILL.md at as, and whether auto-merge is on (`gh api repos/OWNER/REPO -q; repaired 5 October 2026, version 0.129.0: the early exit holds only where the mode is set up by all five, auto-merge among them, and step 8 switches auto-merge on where the gate stands and every answer is yes; not among the eleven the order behind the entry of 5 October 2026 named

### the first route into setup-checks with nobody there needs a person to decline the install
- Wrong: the first route with nobody there needs a person to decline the install; build-work step 3 point 7 hands the install to the user and states no outcome with nobody there, and its guard's block raises an issue instead of calling this skill
- Should: name a route that exists with nobody there, or say this route is attended.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "mark says so: for a single class, on the branch of a skill that commits — a"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".
- Note: finding of the stock-take, concerns skills/setup-checks/SKILL.md at From a build that had an install declined for a check class, which records the; repaired 5 October 2026, version 0.129.0: With nobody there in setup-checks names the one route that exists, a single class on the branch of a skill that commits, both records saying yes and step 3 asking nothing; the evidence moved 7 October 2026 by the addendum of that day to the audit of 7 October 2026, the fourth finding of the audit, the site onto the status line the evidence left; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 20 October 2026, the roadmap entry of that date on the person's answers to the five questions, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the offer of the unattended mode is said to stand in a first setup while the single-class route meets step 8
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "it — and skip steps 7 and 8, since a landing and the offer of the mode belong"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-checks/SKILL.md at it stands in a first setup, with them present.; repaired 1 October 2026, version 0.122.0, by the first way out: the single-class route skips step 8 with step 7; not exercised

### "nothing runs alone whatever was typed" holds on the planning route only
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/build-work/SKILL.md` "Where one of those five does not hold and this section was reached directly,"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/start-work/SKILL.md at nothing runs alone whatever was typed; repaired 5 October 2026, version 0.129.0: the sentence is gone from the entry point, and the direct route reads the recorded answer through shared/mode-set-up.md and calls setup-checks step 8 where the mode is not set up; not among the eleven the order behind the entry of 5 October 2026 named

### build-prototype takes whichever branch matches the code with nobody there where its own section takes the logic branch
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/build-prototype/SKILL.md at default to whichever branch better matches the surrounding code

### a missing control document in diagnose-bug is handed to the user and nothing says what a run with nobody there does
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/diagnose-bug/SKILL.md at do not improvise a replacement.

### diagnose-bug step 6 waits for a person and nothing says what a run with nobody there does
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/diagnose-bug/SKILL.md at says. Then wait.

### the block message of hooks/pre-tool-use-merge-guard.sh stands at 618 words, grown the way the install guard's grew and never read as a whole for the run that receives it
- Wrong: not stated
- Should: not stated
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `hooks/pre-tool-use-merge-guard.sh` "The program's last line says how it ended. not started:"
- Status: Built, never walked
- Note: found 30 September 2026 by wc -w over the heredoc of hooks/pre-tool-use-merge-guard.sh, 618 words, the same shape as the install guard's message at 337 before the cut of 29 September 2026; concerns that file at Blocked: merging is not yours to perform, in any form; the rule under A text is as long as what carries the decision in docs/skill-conventions.md covers what a hook prints into a session and names two texts, neither this one; should: read for the run with nothing else in front of it, held part by part, and cut to what the run does differently for it; answered 17 October 2026 by the roadmap entry of 17 October 2026 on arming past the gate: the message read whole for the run that receives it, held part by part and cut to what the run does differently for it, 618 words on 30 September 2026, 375 at 275be3d and 382 at the tip of that branch, 4552dcc, the reading the program does gone from it; 605 since 18 October 2026, d373314, every duty of shared/merge-handover.md in the message by the second addendum of the roadmap entry of that date on the merge handover; the counts corrected 18 October 2026 by the consistency audit of that day, where the note said 375 since

### build-work under With nobody there counted four places and named five, the question about the work being the fifth case and not the fourth
- Wrong: the section counts five and the question is the fifth case, in `build-work` and in the conventions, since 30 September 2026.
- Should: not stated
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `skills/build-work/SKILL.md` "written in eight places already"
- Status: Built, never walked
- Note: finding of the audit of 30 September 2026, mended 30 September 2026, concerns skills/build-work/SKILL.md at written in four places already and this fourth case, and docs/skill-conventions.md at the fourth case under With nobody there; the install bullet of 28 September 2026 made five; seven since 9 October 2026, the class setup-checks cannot set up and the check chain that does not finish added, the question the seventh case; since 16 October 2026 eight places, the eighth the changed file or the commits of their own at a fetch, and the question about the work called the eighth case in both of its sentences, the last of which had read fifth

### build-work step 1 reads every red check as a base to clear, where a project with no class filled fails its target until setup-checks has filled one
- Wrong: step 1 reads every red check as a base to clear, with diagnose-bug and three ways out, while a project set up without code carries a check target that fails saying the suite is not configured until setup-checks has filled a class, which the entry of 1 October 2026 on the check classes describes as the path of the first build, so the first build of such a project meets a red base no revert and no fix clears
- Should: step 1 tells a check failing for want of any filled class from a red base and says what follows, the build going on with the suite set up after its merge by step 6, or the entry says the first build waits for setup-checks; recorded 2 October 2026, grep -n -i 'red base|base is red|already red|base was red' docs/roadmap.md finds the nobody-there finding of 23 September 2026 at let the user choose how to clear it and nothing else, grep -n 'not configured' docs/roadmap.md only the entry of 1 October 2026 describing the path
- Found: Four things an earlier order left undone: two places of the documents dated, the finding on `shared/cut-branch.md` given its history, and the findings of two reports of 1 October 2026 held against the table and the files; 2 October 2026, version 0.124.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `skills/build-work/SKILL.md` "**If the base is already red, do not start a task on it.** The cause is not in"; the commit that wrote its row, 3d6bc6a, opened the entry under Found

### setup-project step 8 fetched, fast-forwarded and switched once the merge was proven and described no path for a fetch or a fast-forward that fails, nor did setup-checks step 7 or build-work step 1
- Wrong: not stated
- Should: not stated
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-project/SKILL.md` "branch cannot be brought to that state, and the check setup is not offered,"
- Status: Built, never walked
- Note: a finding row until 6 October 2026: step 8 fetches, fast-forwards and switches to the main branch once the merge is proven and describes no path for a fetch or a fast-forward that fails, while build-work step 6 says of its own fetch and fast-forward If that fails, say so and stop, and shared/command-does-not-answer.md, inserted here, reads an error as an answer and not as a missing one, so nothing covers it; the shared statement of 3 October 2026 for the four reading places does not belong here, since going on with the state as last fetched would go on without the setup, the check setup cutting its branch from a main branch that lacks it and the install guard reading no record — should: a fetch or a fast-forward that fails here is said with the command and git's message and the run stops before the close, as build-work step 6 does, and does not offer the check setup on top of it; recorded 3 October 2026, grep -n 'fast-forward\|fetch' docs/roadmap.md | grep -i should finds only the line on a command handed to the user that fetches something from outside, not this; the sentence came on 1 October 2026 under 0.122.0, not in this order; extended 6 October 2026: setup-checks step 7 fetches, fast-forwards and switches the same way since the addendum of that day, and says nothing of a fetch that fails either; extended 6 October 2026, second addendum: shared/cut-branch.md says since that day what a fetch, a switch or a fast-forward that fails before a fresh cut leads to, a stop with git's message and nothing cut on top of it, while step 8 here and step 7 of setup-checks still describe no path, and build-work step 1 fast-forwards a main branch only behind since the same day without saying what a fast-forward that fails leads to; repaired 6 October 2026 in the third addendum: the four places after a merge stop where the fetch fails on its third attempt or the fast-forward fails, with the opening for after a merge, setup-project offering the check setup no more than on a blocked merge, setup-checks step 7 not reaching step 8, step 8 of setup-checks cutting nothing more, and build-work step 1 stopping with the opening for before anything begins

### plan-work stops with nobody there where a draft fails an item of the list it was drafted against, where a second drafting round and a named pair of items that cannot both hold should decide instead
- Wrong: where a draft fails an item of the list it was drafted against, `plan-work` stops with nobody there; what should hold, changed together with the line of Stage 3 letting the person knowingly take a draft that failed an item, the line of its checking step that no agent decides what follows from a failed item, and the cost of the mode said in Stage 1, as the fifth of the five sentences of `docs/plan.md` requires, is that the stop falls away and the text says instead:
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the order recording the runs of 3 and 4 October 2026, in devloop-test-u under 0.126.0, rewritten the same day by the order correcting that entry, and its should corrected the same day again: a return to where Stage 1 settled the item is the same stop, since plan-work says Stage 1 stays with the user, and a should without a hurdle leaves a run free to call an item unsatisfiable rather than draft again; there is a written rule and the run followed it, and the rule is what is wrong; that the person was not there is the order's account, the stop read off the Stage 3 comment of issue #5 and the amendment of story 4 in its body; concerns skills/plan-work/SKILL.md under With nobody there at a design choice where the check leaves nothing standing, or takes away the draft the comparison recommended, and the second place deciding the same, Stage 3 at they may still choose a draft that failed an item, Stage 3's line for the case alone going with the first; nearest: docs/roadmap.md / Known gaps / when the recommended draft falls, who chooses among the survivors and what happens when all fall is not decided, and docs/roadmap.md / Known gaps / the recommended draft was revised three times alone where plan-work says the run stops, and no sentence provides for a revision round, this run the second measurement of that case; the form of an ending: docs/roadmap.md / Known gaps / no line says that an unattended run which ends says so in its own message and never through the question widget; should: the stop falls away, one draft failing while others pass runs its drafting agent again with the failed items named until a draft carries them, every draft failing the same item gets a second drafting round given that item and the verdicts against it, only a second failure on the same item lets an agent that has not drafted hold the item against the other items and name the two that cannot both hold, with that pair named the part hanging on the item is cut out of the scope and filed as an issue carrying both names while the rest is planned and built, the run never goes back to the person in the middle and ends, as a report, only where the named pair takes the whole of the work, nothing being left to cut out, at a place of its own in the list under Unattended mode of build-work, and the line letting the person knowingly take a draft that failed an item, the line of the checking step that no agent decides what follows from a failed item, and the cost of the mode said in Stage 1 change in the same change, as the fifth of the five sentences of docs/plan.md requires; grep -n 'own draft\|drafts again\|absent person' docs/roadmap.md, run before the first version of the entry, and grep -n 'knowingly\|drafted against' docs/roadmap.md, run before the rewrite, came back without a match; corrected 4 October 2026 by the consistency audit of that day: settled with docs/roadmap.md / Known gaps / two sentences write what a run with nobody there does in cases the unattended mode cannot reach, the two triggers different and neither sentence taking the other's case, the ending where the named pair takes the whole of the work given a place of its own, the line on going back to where the item was settled dropped since Stage 1 stays with the person, and two places named under the fifth sentence, Stage 3 at A draft that fails an item is recorded as failing it and Stage 1 at where no draft carries the stories the run stops rather than guessing

### a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there
- Wrong: a `gh` call whose title is several unquoted words hangs waiting for input, and `shared/body-through-file.md` keeps the title on the command line without saying how; what should hold is that the text says the title travels as one quoted argument and that the call takes its input from `/dev/null`, so that a call that waits for input fails instead of hanging, and that the sentence of `docs/skill-conventions.md` under "And a narrowing names every channel" is bounded to the guard in the same change.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the order recording the runs of 3 and 4 October 2026, under 0.126.0, the hang, the 120 seconds and the later < /dev/null the order's account, nothing of it in either repository; concerns shared/body-through-file.md at has no `--title-file`; named 4 October 2026 by the consistency audit of that day under the fifth sentence: docs/skill-conventions.md under And a narrowing names every channel at the rule is about what the text says rather than about how it travels, recorded as docs/roadmap.md / Known gaps / a sentence of the conventions says a title's rule is about what the text says and not how it travels, unbounded; its premise recorded as docs/roadmap.md / Known gaps / the premise of the defect on a hanging gh call is a claim about the platform with no evidence behind it; should: the text says the title travels as one quoted argument and the call takes its input from /dev/null, so that a call that waits for input fails instead of hanging, and the conventions sentence is bounded to the guard in the same change; grep -n 'unquoted\|120 seconds\|title as one' docs/roadmap.md, run before the entry was written, came back without a match; since 7 October 2026 a vendor's line stands behind the moving to the background and the 120 seconds, the changelog of Claude Code quoted under Environment constraints, measured in docs/skill-conventions.md, the hang and its ending a run on the account alone still

### diagnose-bug and review-changes are reached by the unattended mode and carry neither a section for the case nor the rules on asking
- Wrong: `diagnose-bug` and `review-changes` are reached by the unattended mode and carry no section for the case, and neither inserts `shared/how-to-ask.md`; `review-changes` runs on every task, so by conclusion and not by measurement a review that meets a question ends the run; what should hold, beside the two defects of 23 September 2026 on `diagnose-bug` and narrowing their should, is that both carry a section for the case, in the words of their own work, as `docs/skill-conventions.md` requires under "A hook that says "hand this to a person" assumes there is one", that neither ends a run over a question, and that the fallback sentence of `shared/how-to-ask.md` then covers no skill the mode reaches, which that text says where it stands.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the order correcting the entry of that date, holding the reached set this tool prints, seven skills, against grep -l '^## With nobody there' skills/*/SKILL.md, five files, neither of the two inserting shared/how-to-ask.md; concerns shared/how-to-ask.md at A skill without such a section has no unattended path, and skills/build-work/SKILL.md step 4, from which review-changes is reached on every task; a different defect from the finding on setup-project at With nobody there, there is no one to ask: it becomes an issue, since the mode does not reach setup-project; corrected 4 October 2026 by the consistency audit of that day: the empty search is the wrap of the paragraphs, two defects of 23 September 2026 naming diagnose-bug already, docs/roadmap.md / Known gaps / a missing control document in diagnose-bug is handed to the user and nothing says what a run with nobody there does and docs/roadmap.md / Known gaps / diagnose-bug step 6 waits for a person and nothing says what a run with nobody there does, which this stands beside, narrowing their should to a section of each skill's own; grep -c 'how-to-ask' skills/review-changes/SKILL.md skills/diagnose-bug/SKILL.md answers 0 for both; docs/skill-conventions.md requires the section under A hook that says hand this to a person assumes there is one; that a review meeting a question ends the run is concluded, not measured; should: both skills carry a section for the case in the words of their own work, neither ends a run over a question, and the fallback sentence of shared/how-to-ask.md then covers no skill the mode reaches, which that text says where it stands; grep -n -i 'without such a section\|has no section\|carries no section\|no section of its own\|no such section' docs/roadmap.md and grep -n 'diagnose-bug' docs/roadmap.md | grep -i 'section\|unattended\|nobody', run before the defect was written, came back without a match

### no line says that an unattended run which ends says so in its own message and never through the question widget
- Wrong: no line says the form in which an unattended run that ends says so, and by this order's account a run ended through the question widget, which is a wait; what should hold is that `build-work` step 6 and the list under `## Unattended mode` that collects where the mark is deleted say that an unattended run that ends says it in its own message — what is finished, what it was held on, what the person has to do — and never through the question widget, and that a hook refuses the question tool while the mark stands with this run's commit, never on a mark another run left.
- Should: not stated
- Found: The two runs of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person there: the record saying yes in `devloop-test-u`, the record saying no in `devloop-test-v`; the guard read against a landed record under both answers, the install with nobody there not reached, and fifteen defects read off them; 4 October 2026, version 0.127.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the order correcting the entry of that date, the run ending through the question widget the order's account and in neither repository; corrected the same day by the consistency audit: the sentence of setup-checks it named, Three rounds against the same failing checks, stands in step 8 in what is said to the person and ends no run, and the place is build-work step 6 and the list under Unattended mode; concerns skills/build-work/SKILL.md step 6 at **Three rounds on the same signature is standstill**, at A refusal there is a stop with the reason named, and at running out there is a stop with the reason named, the list under Unattended mode at **And where the mark is deleted**, and skills/plan-work/SKILL.md at A stop with a reason is allowed; a wait for a person is not; a hook refusing the question tool while the mark .claude/unattended.local stands with this run's commit needs no marking of questions, and must not block a question with the person there on a mark another run left, shared/mark.md at A mark carrying any other commit is another run's; should: build-work step 6 and that list say that an unattended run that ends says it in its own message, what is finished, what it was held on, what the person has to do, and never through the question widget, and a hook refuses the question tool while the mark stands with this run's commit; grep -n 'wait for a person' docs/roadmap.md, run before the defect was written, came back without a match, and grep -n 'stop with a reason' docs/roadmap.md found two lines, both on a standstill in the middle of a task; since 7 October 2026, by the order of the consistency audit of that day, the order for this defect also decides what a run with nobody there does at the halts the third addendum of 6 October 2026 to the entry of 5 October 2026 left not built and not a finding - build-work step 1 on a fetch or a fast-forward that fails and on commits of its own on the local main branch, step 6 after a merge and at BEHIND - together with the handovers the table carries with the words nothing says what a run with nobody there does, seven things on 7 October 2026, one of them repaired on 28 September 2026; the proposal of the report of that addendum is the starting point there and not decided: the halt names its reason in the run's own message, the mark is deleted, and the list of deletion sites in build-work names these halts

### no shared text says how the mark is deleted, and build-work, plan-work and cut-into-tasks word it each in their own way
- Wrong: no shared text says how the mark is deleted, and `build-work`, `plan-work` and `cut-into-tasks` word it each in their own way, so no one search finds every ending without a person; what should hold is that one shared text says it, inserted at each place the unattended part ends, and that it replaces the wording of those places rather than standing beside it, since a line a skill keeps word for word is what the copy check prints.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `shared/mark-deletion.md` "**The mark goes with a shell command**, and nothing is said of it where it"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day; concerns skills/build-work/SKILL.md at **And where the mark is deleted** and its sites, skills/cut-into-tasks/SKILL.md at Then delete the mark with a shell command, say that you did, and stop., and skills/plan-work/SKILL.md at the mark deleted and at It is deleted wherever the unattended part ends, beside shared/mark-command.md for the creation; setup-checks and setup-project hold no ending that deletes the mark, setup-project naming unattended.local once, in step 5; the copy check under Before a handover, run these, measured with a scratch file read beside shared/*.md: a text written fresh printed nothing, one put together from the lines of cut-into-tasks and build-work printed both; should: one shared text says how the mark is deleted, inserted at each place the unattended part ends, replacing the wording there rather than standing beside it; searched across the lines of Known gaps for delete[sd]? (the|its|a|such a) mark|mark (is |was )?deleted|mark left standing and for where the mark is deleted|creation and deletion|deleting the mark|mark-command, nothing on its wording; built 16 October 2026, version 0.141.0, point 24 of part B of the roadmap entry of 12 October 2026 on the decisions: shared/mark-deletion.md, inserted in build-work at the rule for every stop with a reason, at the standstill of step 6 and at the finishing sentence, in plan-work at its stop and in cut-into-tasks at the halt; the roadmap entry of 16 October 2026 on planning and building

### the list in build-work of where the mark is deleted misses the stops of plan-work
- Wrong: the list under `## Unattended mode` in `build-work` that collects where the mark is deleted misses the stops of `plan-work` under "With nobody there", which delete it where they stand; what should hold is that the list names them, and the ending of defect 3 of the entry beside this one where nothing is left to cut out, at a place of its own.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: `skills/build-work/SKILL.md` "build: where the whole of the work hangs on a question and"
- Status: Built, never walked
- Note: found 4 October 2026 by the consistency audit of that day; concerns skills/build-work/SKILL.md under Unattended mode at **And where the mark is deleted**, so that creation and deletion stand in one place, against skills/plan-work/SKILL.md under With nobody there at the run stops, with the question named, the mark deleted and under The mark. at a stop with a reason; should: the list names the stops of plan-work, and the ending of docs/roadmap.md / Known gaps / plan-work stops with nobody there where a draft fails an item of the list it was drafted against, where a second drafting round and a named pair of items that cannot both hold should decide instead where nothing is left to cut out, at a place of its own; searched as for docs/roadmap.md / Known gaps / no shared text says how the mark is deleted, and build-work, plan-work and cut-into-tasks word it each in their own way; built 16 October 2026, version 0.141.0, point 24 of part B of the roadmap entry of 12 October 2026 on the decisions: the list names the three stops of plan-work and the ending of the drafts route, which stands in plan-work as the stop at the design choice today and not yet as the second drafting round

### a sentence of the conventions says a title's rule is about what the text says and not how it travels, unbounded
- Wrong: the sentence of `docs/skill-conventions.md` under "And a narrowing names every channel" says, unbounded, that the rule for a title is about what the text says rather than how it travels, where defect 5 of the entry beside this one asks how it travels; what should hold is that the sentence is bounded to the guard, in the same change as that repair.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, section 5.1 of its report, which says the rule requires a change; concerns docs/skill-conventions.md under And a narrowing names every channel at the rule is about what the text says rather than about how it travels, against the should of docs/roadmap.md / Known gaps / a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there, which names it as a place since 4 October 2026; shared/body-through-file.md bounds the thought to the guard; should: the sentence is bounded to the guard in the same change as that repair; searched across the lines of Known gaps for how it travels|names every channel, the entry of 6 September 2026 alone

### the premise of the defect on a hanging gh call is a claim about the platform with no evidence behind it
- Wrong: defect 5 of the entry of 4 October 2026 on the two runs rests on a claim about the platform, that a `gh` call with a title of several unquoted words hangs waiting for input and is moved to the background after 120 seconds, the moving and the 120 seconds with a vendor's line behind them since 7 October 2026, the hang and its ending a run with neither a dated measurement nor a vendor's line; what should hold is that one of the two stands behind those before its repair is written, or that the defect says it rests on the account alone.
- Should: not stated
- Found: The consistency audit of 4 October 2026, read against the entry beside it: two counts on its fifteen defects, those fifteen corrected there in place, and twenty defects of its own; 4 October 2026, version 0.128.0.
- Fix: none
- Status: Recorded, not built
- Note: found 4 October 2026 by the consistency audit of that day, the closing lines of its report; concerns docs/roadmap.md / Known gaps / a gh call whose title is several unquoted words hangs waiting for input, and a hung command ends a run with nobody there, its hang and its 120 seconds the account of the order that recorded the runs, against docs/skill-conventions.md at **A claim about the platform's behaviour holds only with evidence**; should: a dated measurement or a vendor's line stands behind it before its repair is written, or the defect says it rests on the account alone; searched across the lines of Known gaps for primary source|measurement carrying a date|title-file|hangs? waiting, nothing on this hang; corrected 7 October 2026 by the addendum of that day to the audit of 7 October 2026: a vendor's line stands behind the moving to the background and the 120 seconds since, the changelog of Claude Code, the hang and its ending a run on the account alone still

### setup-checks step 8 recorded the answer about the unattended mode with no heading and no line, each run in its own wording, where plan-work reads it
- Wrong: step 8 of `setup-checks` names the heading and the lines the answer about the mode takes, and `setup-project` names the section in its account of `environment.md` — the finding of 2 October 2026 on step 8.
- Should: not stated
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: `skills/setup-checks/SKILL.md` "`unattended-mode` is `yes` where they said yes to the question, or typed the"
- Status: Built, never walked
- Note: a finding row until 5 October 2026: step 8 says to record the answer about the unattended mode in environment.md either way and names no heading and no line for it, while the install permission three paragraphs further up in the same file and in setup-project's environment.md template is spelled down to the key and the value, and skills/plan-work/SKILL.md reads the answer at only where environment.md records that the unattended mode was offered and accepted for this repository, so what one run writes and what a later run finds is each run's own wording; should: the section names the heading and the line the answer takes, a key and a value as the install record has, here and in setup-project's environment.md template, so that plan-work's read is a grep on a spelled line; recorded 2 October 2026, grep -n -i 'Record the answer in|offered and accepted|mode answer|records the answer' docs/roadmap.md came back empty; repaired 5 October 2026, version 0.129.0: step 8 writes the section Unattended mode with unattended-mode, unattended-reason under a no and unattended-answered, setup-project names the section in its account of environment.md as one the check setup writes and a refresh leaves, and plan-work reads the line through shared/mode-set-up.md

### at the three places that read BEHIND nothing says what happens where the rebase meets a conflict or the force-push is rejected
- Wrong: at the three places that read BEHIND — build-work step 6 here, setup-project step 8, setup-checks step 7 — nothing says what happens where the rebase onto the base meets a conflict, fails for another reason, or the force-push is rejected: grep -n -i 'conflict' skills/build-work/SKILL.md skills/setup-project/SKILL.md skills/setup-checks/SKILL.md printed nothing on 6 October 2026; not built in the third addendum of that day, since who resolves a conflict, with the person there and without, needs a decision of its own, the named skill resolve-merge-conflict standing unbuilt
- Should: where the rebase meets a conflict the run aborts it and the branch stays as it was, where it fails for another reason the branch stays as it was too, and in both cases the run stops and says what is in the way, the files at a conflict; who resolves a conflict, with the person there and without, is decided before this is built; where the push is rejected the run stops and passes the message on; recorded 6 October 2026, grep -n -i 'rebase' docs/roadmap-archive-1.md | grep -i 'conflict\|should' printed one line, 12128, the should of the third addendum itself
- Found: Arming past the gate, built after the decisions of the person of 17 October 2026: the reading of a pull request's state and the arming in one call, by a program of the plugin, and with nobody there one restart of the runs that carry a required check where that check was through before GitHub could accept the arming; defect 5 of the entry of 16 October 2026 on the runs of that day with it; 17 October 2026, version 0.144.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `skills/build-work/SKILL.md` "the branch onto the base, force-push it, and call the program again: it"; the commit that wrote its row, 12d04b5, opened the entry under Found

### setup-checks step 3 reads the record on the packages after a fetch and says nothing of a fetch that fails
- Wrong: step 3 reads the record on the packages off the main branch after a fetch and says nothing of a fetch that fails, where since 6 October 2026 every fetch something is built on is tried three times and the third failure stops the run, shared/fetch-three-times.md, and this place was not among those the third addendum of that day named
- Should: the fetch here is tried three times by that block, and where the third fails the run says the record could not be read, with the command and the message, and does not read it as a no or as absent; recorded 6 October 2026, grep -n -i 'fetch' docs/roadmap-archive-1.md | grep -i should printed one line, 1538, the Should hold on a command handed to the user that fetches something from outside, not this
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `skills/setup-checks/SKILL.md` "fetched, `git show origin/main:docs/agents/environment.md` after a fetch,"; the commit that wrote its row, 03c78af, opened the entry under Found

### the command of shared/mode-set-up.md that reads the three records shows nothing where the fetch fails, so a failed fetch reads as the mode not set up
- Wrong: the command that reads the three records fetches first and shows nothing where the fetch fails, so that a fetch that failed reads as records not saying yes and the mode as not set up, in setup-checks step 8, at the end of Stage 1 and at the start of a build — a conclusion drawn from an answer that did not come, against shared/command-does-not-answer.md; not among the places the third addendum of 6 October 2026 named
- Should: the fetch is tried three times by shared/fetch-three-times.md, and where the third fails the run says the records could not be read, names the command and the message, and reads the mode neither as set up nor as not; recorded 6 October 2026, grep -n -i 'fetch' docs/roadmap-archive-1.md | grep -i should printed one line, 1538, the Should hold on a command handed to the user that fetches something from outside, not this
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `shared/mode-set-up.md` "git fetch -q origin main && git show origin/main:docs/agents/environment.md"; the commit that wrote its row, 03c78af, opened the entry under Found

### the third exit of shared/rule-not-written-down.md is computed on origin/main after a fetch and says nothing of a fetch that fails
- Wrong: the third exit is computed on origin/main after a fetch and the block says nothing of a fetch that fails, where since 6 October 2026 every fetch something is built on is tried three times, shared/fetch-three-times.md; not among the places the third addendum of that day named
- Should: the fetch is tried three times by that block, and where the third fails nothing comes out by this exit and the fetch that failed is said, as a missing query is; recorded 6 October 2026, grep -n -i 'fetch' docs/roadmap-archive-1.md | grep -i should printed one line, 1538, the Should hold on a command handed to the user that fetches something from outside, not this
- Found: The status of a check class takes four forms and a guard holds the table to them, the unattended mode starts on two permissions more and is set up in `setup-checks` step 8 or through `--auto`, a state is read before a task is released, and a review finding about the table goes a third way; 5 October 2026, version 0.129.0.
- Fix: none
- Status: Recorded, not built
- Note: a finding of the table until 2 November 2026, at `shared/rule-not-written-down.md` "**The third exit is computed, never judged, on `origin/main` after a fetch.**"; the commit that wrote its row, 03c78af, opened the entry under Found

### shared/fetch-three-times.md and the third addendum of 6 October 2026 said a fetch that fails passes, where the decision was that such a failure can be transient
- Wrong: `shared/fetch-three-times.md` says that a fetch that fails says only that the remote could not be reached just now, and that this may be transient, where it said "and that passes"; the third addendum's "which passes" is corrected in place to "which may pass", with what it read.
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `shared/fetch-three-times.md` "says only that the remote could not be reached just now, and that may be"
- Status: Built, never walked
- Note: found by the order of the consistency audit of 7 October 2026, the first of the five things it settled before anything was read; repaired 7 October 2026, version 0.130.0, at both places, the line of the third addendum corrected in place with what it read

### shared/fetch-three-times.md named only a fetch that fails, where the third addendum of 6 October 2026 decided a fetch that fails or does not answer
- Wrong: `shared/fetch-three-times.md` says that a fetch that does not come back is a failed attempt too — until the addendum below, later the same day, this read that the command ends on the harness's own time limit with no message of git's, which is named in the message's place, and that the attempts still owed, three less those the output shows made, are then made one at a time, `sleep 15; git fetch -q origin` each, until three have been made, the command standing as it was; that did not hold, since Claude Code moves a command that reaches the limit of its call to the background and does not end it, so each attempt runs under `bin/devloop-bounded` with thirty seconds since, which ends it and names it in one line in the message's place, the addendum below saying why.
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `shared/fetch-three-times.md` "fetch that does not come back is a failed attempt too: the program ends it"
- Status: Built, never walked
- Note: found by the order of the consistency audit of 7 October 2026, the second of the five things it settled; repaired 7 October 2026, version 0.130.0, the command unchanged; the repair rebuilt 7 October 2026 by the addendum of that day, the attempt ended by bin/devloop-bounded

### the halt of setup-checks at secrets with nobody there named a runtime as the only thing in the way, where under a yes the guard also blocks a route or a place the record does not name
- Wrong: the halt of `setup-checks` at `secrets` with nobody there names the runtime as the example of what is in the way and not the only cause, an install through a route or to a place the record does not name standing beside it, which the guard blocks under a yes as "With nobody there" says; the approved German wording and its example stand unchanged. Recorded: what a run with nobody there does at the halts the third addendum of 6 October 2026 left not built and not a finding — `build-work` step 1 on a fetch or a fast-forward that fails and on commits of its own on the local main branch, step 6 after a merge and at `BEHIND` — belongs to the order for defect 15 of the entry of 4 October 2026 on the two runs, together with the handovers the table carries with "nothing says what a run with nobody there does", seven things on 7 October 2026, one of them repaired on 28 September 2026; the proposal of the report of the third addendum is the starting point there and not decided: the halt names its reason in the run's own message, the mark is deleted, and the list of deletion sites in `build-work` names these halts. The note of the record carrying defect 15 says so. Recorded, as proposals and not as approved wording: three sentences from the report of the third addendum, for the round on the texts a person reads. At the example with `git stash`, one sentence more: "Hat GitHub dieselbe Zeile geändert, meldet `git stash pop` einen Konflikt in der Datei; dann entscheidest du, welche Fassung gilt. Deine Änderung bleibt bis dahin im Stash." At the writing of the mark, a form of the first sentence of the opening for before anything begins, since nothing is fast-forwarded there: "Ich kann gerade nicht lesen, wo der Hauptzweig auf GitHub steht, deshalb fange ich hier nichts an." At the example with `git reset --keep`, one sentence more: "Ist dabei eine geänderte Datei im Weg, verweigert `git reset --keep` und ändert nichts; leg sie dann zuerst mit `git stash` beiseite."
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `skills/setup-checks/SKILL.md` "is in the way — for instance a runtime the tool would need"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "cannot be forced and do not hold the milestone up".
- Note: found by the order of the consistency audit of 7 October 2026, the third of the five things it settled, against setup-checks at A command the guard blocks under a yes - a runtime, a place the record does not name; repaired 7 October 2026, version 0.130.0, the approved German wording and its example unchanged; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 20 October 2026, the roadmap entry of that date on the person's answers to the five questions, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### a fetch and the wait on the checks relied on the time limit of a call ending a command, which Claude Code does not end but moves to the background, no program bounding a command on a stock macOS
- Wrong: not stated
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `bin/devloop-bounded` "echo "no answer within $secs seconds: $*" >&2"
- Status: Built, never walked
- Note: found by the order of the addendum of 7 October 2026 to the audit of that day, the first of the three things it built; repaired 7 October 2026, version 0.130.0

### shared/fetch-three-times.md said that a fetch that does not come back ends on the harness time limit and that the attempts still owed are made one at a time, where Claude Code moves the command to the background and a repeat would start a second fetch beside it
- Wrong: not stated
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `shared/fetch-three-times.md` "counts as failed**, each attempt bounded to thirty seconds and ten seconds"
- Status: Built, never walked
- Note: found by the order of the addendum of 7 October 2026 to the audit of that day, the second of the three things it built; repaired 7 October 2026, version 0.130.0

### build-work step 6 told the run to repeat the wait on the checks after the time limit of its call, which would start a second wait beside the first
- Wrong: not stated
- Should: not stated
- Found: The consistency audit of 7 October 2026 before the handover, ordered on 6 October 2026, read against the entry beside it: the entry of 5 October 2026 with its eight addenda held against itself, its records and the code at `03c78af`, three statements of it corrected in place, five notes of the table corrected, four findings, and the five things the order settled, three built and two recorded; 7 October 2026, version 0.130.0.
- Fix: `skills/build-work/SKILL.md` "devloop-bounded 100 gh pr checks <number> --watch --interval 60"
- Status: Built, never walked
- Note: found by the order of the addendum of 7 October 2026 to the audit of that day, the third of the three things it built; repaired 7 October 2026, version 0.130.0

### when the build subagent in auto mode hands its report back is not measured
- Wrong: when the build subagent hands back, measured.
- Should: not stated
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built
- Note: recorded by the order of 9 October 2026: the changelog of Claude Code says at 2.1.271 that a subagent in auto mode reports back through a dedicated hand-back call the classifier reviews, at 2.1.285 that its run ends as soon as it hands its report back, at 2.1.290 that plugin hooks read an empty answer on turn.complete for such a subagent, and at 2.1.243 that background subagents did not wake when their last background Bash task completed, read 9 October 2026 at 2.1.295; no skill and no shared text says when the build subagent hands back, and outside the entry of 9 October 2026 the roadmap names SubagentHandback only as seen in run 10 of 17 September 2026; what should hold is measured and recorded

### whether the Stop hook fires at the end of the main run's turn while the build subagent builds in the background is not read
- Wrong: the Stop hook while the subagent builds, measured.
- Should: not stated
- Found: The open findings on the install guard, eight, measured on this machine; four questions never examined; the decisions for the next orders of milestone 3 and the texts the person approved, word for word; three corrections; 9 October 2026, version 0.132.0.
- Fix: none
- Status: Recorded, not built
- Note: recorded by the order of 9 October 2026: since 2.1.232 subagents run in the background by default; hooks/stop-checks.sh on Stop runs the whole check chain in the same directory and counts the turn ends with the red classes unchanged, at three handing the problem over, and with nobody there build-work puts the task down, lines 520 to 531 at 2460bb7, which can be the task the subagent still builds; the hooks reference, read 9 October 2026, says Stop runs when the main agent has finished responding and gives its input a background_tasks array with subagent among the types, saying nothing of a check chain run meanwhile; what should hold is measured and recorded; measured 27 October 2026 in the log of run 1 of 26 October 2026, the addendum of the roadmap entry of 27 October 2026 on the three closing runs: the hook fired at the end of every turn of the main run while the build subagent built, 21 times, six of them with a background agent pending, ran the chain in the one working copy each time and counted the red of the subagent's half-done rename as attempt 1 at #883; the should that follows stands as defect 11 of that entry; no run recorded here, since this defect is not built, and its state stays, no closing form fitting a dated sentence

### step 8 read the gate, its binding and auto-merge before asking and learned that the platform refuses the protection only after the question
- Wrong: not stated
- Should: not stated
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "**Read, before the question, whether GitHub offers the protection on this"
- Status: Built, never walked
- Note: finding of the addendum of 6 October 2026, recorded in the table on setup-checks at **Read the state before asking; never carry an impression of it.** Whether the, should: step 8 reads before the question whether the platform allows the protection and says so instead of asking where it does not, measured once first on a private repository under a plan that does not allow it; mended 9 October 2026, version 0.134.0, decision 8, the measurement of 8 October 2026 in the entry of 9 October 2026 on the open findings

### the question of step 8 on the unattended mode had no form, no field naming the points of its decision
- Wrong: not stated
- Should: not stated
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "**The question, in the form of the other questions of this skill**: a choice"
- Status: Built, never walked
- Note: finding of the addendum of 6 October 2026, recorded in the table on setup-checks at **What the question has to carry.** What it decides: whether work in this, should: the question is described field by field like the others, in a wording the user approves, before the measuring run of milestone 3; mended 9 October 2026, version 0.134.0, decision 9, text 6

### step 8 told the person the run goes on until nothing it raised against itself is still waiting, while build-work ends the run with a needs-human issue open
- Wrong: not stated
- Should: not stated
- Found: Step 8 of `setup-checks`: a reading before the question, the question field by field, the rule for auto mode after its yes; a guard on the identity of a commit; milestone 12 in the plan; the findings of 9 October 2026; 9 October 2026, version 0.134.0.
- Fix: `skills/setup-checks/SKILL.md` "Nor is it said that the run takes up the issues it raised against itself,"
- Status: Built, never walked
- Note: finding of 28 September 2026, recorded in the table on setup-checks at way is still waiting** — its own reviews and checks file issues, should: step 8 says that an issue the run raised for a person to decide stays open when the run ends and is named at the finish, and that the closing sentence is said once nothing is ready and nothing the run can take itself is waiting, the finish build-work states; answered 9 October 2026, version 0.134.0, by the omission text 6 fixes and not by its should: step 8 states the finish to the person no more, and build-work states it once under Unattended mode

### build-work, shared/fetch-three-times.md and bin/devloop-bounded said as a fact that a call without a limit of its own is moved to the background and runs on, where the conventions say the changelog says so and nothing here has measured it
- Wrong: `build-work` step 6, `shared/fetch-three-times.md` and the head of `bin/devloop-bounded` say that the changelog of Claude Code says a call reaching the limit of its call is moved to the background and runs on, and that nothing here has measured it. `build-work` lines 1033 to 1036, "call where nothing sets it, because a call that reaches that limit is not ended but moved to the background, where it runs on, and a repeat would start a second one beside it", read since `cb22b6e`, lines 1033 to 1037: "because the changelog of Claude Code says that a call reaching that limit is not ended but moved to the background and runs on, which nothing here has measured, and a repeat would then start a second one beside it". `shared/fetch-three-times.md` lines 23 to 26, "a command that reaches that limit is not ended but moved to the background, where it runs on, and a run that repeated the fetch would start a second one beside it", read since `cb22b6e`, lines 23 to 27: "the changelog of Claude Code says a command that reaches that limit is not ended but moved to the background and runs on there, and nothing here has measured that; a run that repeated the fetch would then start a second one beside it". `bin/devloop-bounded` lines 3 to 6, "a command that reaches that limit is moved to the background and goes on running there, not ended, and a skill that repeats it would start a second one beside the first", read since `cb22b6e`, lines 3 to 7: "the changelog of Claude Code says a command that reaches that limit is moved to the background and goes on running there, not ended, and nothing here has measured that; a skill that repeats it would then start a second one beside the first". The check on shared copies is silent at `cb22b6e`, and the head of `bin/devloop-bounded` holds none of the five words of the search set, before and after.
- Should: not stated
- Found: The arrangement of the two closing runs of milestone 3 as decided on 10 October 2026, three places that said as a fact what is not measured, two sentences in entries; 10 October 2026, version 0.135.0.
- Fix: `skills/build-work/SKILL.md` "call reaching that limit is not ended but moved to the background"
- Status: Built, never walked
- Note: found 10 October 2026 in a reading of the documents against 1458419, before the order of that day; repaired 10 October 2026, version 0.135.0, at all three places, build-work step 6, shared/fetch-three-times.md and the head of bin/devloop-bounded

### no handover of a pull request named the command that lands it, five times, and no message of the run contains gh pr merge
- Wrong: not stated
- Should: not stated
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/merge-handover.md` "**The merge is handed over in one text, and the command in it runs from"
- Status: Built, never walked
- Note: found 11 October 2026 by the order recording the first closing run of milestone 3, in the session log of that run in devloop-test-w, records 124, 231, 665, 994 and 1147, the five handovers, none naming gh pr merge; concerns skills/setup-project/SKILL.md at user the one command that lands it, line 788, skills/setup-checks/SKILL.md at Then hand the user the one command that lands it, line 701, and skills/build-work/SKILL.md at one command that lands it, say which case it was, line 976; should: every such handover names the one command, as those three lines say; built 16 October 2026, version 0.140.0, point 11, defect 2 of the first closing run of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### with the unattended mode not set up and no record of it, no message of the planning said that work without the person is not set up in this project and that typing --auto where a piece of work starts sets it up
- Wrong: not stated
- Should: not stated
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 11 October 2026 by the order recording the first closing run of milestone 3, in the session log of that run in devloop-test-w, records 247 to 470, the messages of the planning, the sentence standing only in the handover of #2, record 231, and the close, record 1183; concerns skills/plan-work/SKILL.md at Otherwise — no record, or a yes with, line 328, to line 332; should: that one line is said

### after the merge of #2 the run deleted the branch devloop-checks on GitHub without reading whether it still stood, git answering failed to push some refs, the person's merge having deleted it already, and the same after the four other merges
- Wrong: after the merge of #2 the run deleted the branch `devloop-checks` on GitHub without reading whether it still stood, git answering "error: failed to push some refs", the person's merge having deleted it already, and the same after the four other merges, `setup-checks` line 707
- Should: the run reads whether the branch stands and deletes it only then, at `setup-checks` line 707, `setup-project` line 716 and `build-work` line 1121 alike.
- Found: The first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying no, read off its session log and the project, with the decisions of that day on the arrangement of the closing runs: eleven defects, four met again, one open question; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/branch-deletion.md` "**The branch on GitHub is deleted only after the run has read that it still"
- Status: Built, never walked
- Note: found 11 October 2026 by the order recording the first closing run of milestone 3, in the session log of that run in devloop-test-w, records 132, 238, 672, 1007 and 1160, one after each merge, and record 1170, remote ref does not exist; concerns skills/setup-checks/SKILL.md at where it still stands there, on the remote, line 707, beside skills/setup-project/SKILL.md at and switch to it, and delete `devloop-setup` locally and, where it still, line 716, and skills/build-work/SKILL.md at Delete the merged branch locally and on the remote, line 1121, which carries no condition; should: the run reads whether the branch stands and deletes it only then, at all three lines; built 16 October 2026, version 0.140.0, point 12, defect 9 of the first closing run of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### the five parts before the mode question and the line of prose before each second question stood in thinking blocks or nowhere, no message of the run carrying them
- Wrong: the five parts before the mode question and the line of prose before each second question stood in thinking blocks or nowhere, no message of the run carrying them, records 146 to 152 and 167 to 172
- Should: the awake line of the mode question reads „Auf dem Mac hält ihn caffeinate wach, solange es in einem eigenen Terminal läuft und der Laptop aufgeklappt bleibt.“ in place of the sentence approved on 17 October 2026, the earlier should keeping its other points
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: `skills/setup-checks/SKILL.md` "before the call: what no field carries is not said"
- Status: Built, never walked
- Note: found 11 October 2026 by the order recording the second closing run of milestone 3, in the session log of that run in devloop-test-w, records 146 to 152, the thinking block of record 151 claiming the explanation as given, and records 167 to 172, the line before the install question in the thinking block of record 167 and record 171 naming the permission alone; concerns skills/setup-checks/SKILL.md at field can carry**: five parts, in this order, in ordinary words, and, line 811, to line 847, and at Before each widget stands one line of prose, in the run's own message, that, line 919, to line 923; should: what the mode question needs stands in its fields in the wording approved on 17 October 2026 and nothing as text before its call, and the line before each second question stands in its question field, naming their no where the record says no; from 15 to 17 October 2026 the output style of the plugin, output-styles/devloop.md, forced for every session in which devloop is enabled, said that such text stands as a text block of the message before the question, the entry of that date on the output style; no run on a bench shows it yet, which that entry records; should revised 17 October 2026 by the order of that day, the earlier should quoted in the roadmap entry of that date; built 17 October 2026, version 0.142.0, the evidence on the line that carries the repair; the should changed by the person on 19 October 2026, the roadmap entry of that date on the two runs of that day, defect 13: the awake line of the mode question reads „Auf dem Mac hält ihn caffeinate wach, solange es in einem eigenen Terminal läuft und der Laptop aufgeklappt bleibt.“ in place of the sentence approved on 17 October 2026, the earlier should keeping its other points

### the merge commands handed over at records 200 and 249, gh pr merge 13 --squash and gh pr merge 14 --squash, carry nothing that makes them run from the terminal the person runs them in, no directory and no --repo
- Wrong: not stated
- Should: not stated
- Found: The second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying yes, set up through `--auto`, read off its session log and the project, with the runs of both closing runs on the things of the table and the context the two runs used: nine defects, two met again, the open question met again; 11 October 2026, the version stays 0.135.0.
- Fix: `shared/merge-handover.md` "gh pr merge <number> --squash --repo OWNER/REPO"
- Status: Built, never walked
- Note: found 11 October 2026 by the order recording the second closing run of milestone 3, in the session log of that run in devloop-test-w, records 200 and 249, the two handovers, and records 203 and 253, the person merging all the same; gh pr view 13 in an empty directory answering failed to run git: fatal: not a git repository, measured 11 October 2026 with gh 2.96.0; concerns skills/setup-checks/SKILL.md at and handed to them to merge where none does yet, since they are here. After, line 1005, skills/setup-project/SKILL.md at user the one command that lands it, line 788, skills/setup-checks/SKILL.md at Then hand the user the one command that lands it, line 701, and skills/build-work/SKILL.md at one command that lands it, say which case it was, line 976; should: the command handed over runs as it stands from where the person is, at all four lines; built 16 October 2026, version 0.140.0, point 11, defect f of the second closing run of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### the mark guard states the permission mode beside a command that only names the reader among its arguments
- Wrong: the mark guard's statement stands beside a command that only names the reader among its arguments.
- Should: not stated
- Found: The consistency audit of 12 October 2026 before the handover, read against the nine entries since the audit of 7 October 2026 and the code at `704cd1d`: fourteen disagreements, ten mended in the documents and four recorded; the two lists of what the closing runs still measure answered item by item; a status word broken over a line break; two changes to this machine; 12 October 2026, the version stays 0.135.0.
- Fix: none
- Status: Recorded, not built
- Note: found 12 October 2026 by the consistency audit of that day, measured at 08:04 UTC with the hook fed its JSON, three commands naming bin/devloop-permission-mode as an argument answering with the statement; concerns hooks/pre-tool-use-mark-guard.sh at the grep for the reader's name, line 48 at 704cd1d; should: the statement stands beside a command that runs the program, the token standing where a command starts

### the messages at a failed fetch hand git commands over where the run can do the thing itself after a question
- Wrong: the messages at a failed fetch hand git commands over where the run can do the thing itself after a question, `shared/fetch-three-times.md` lines 56 to 71
- Should: the run asks and does it, for a changed file, for the same line changed on both sides and for commits of their own on the main branch, in the wordings approved on 12 October 2026, point 19 of part B.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `shared/fetch-three-times.md` "person gets no git command where the run can do the thing itself.** Four"
- Status: Built, never walked
- Note: found 12 October 2026 by the order recording the decisions of that day; concerns shared/fetch-three-times.md at the examples approved for it are these, and the run takes the one that fits, line 55, to line 71, inserted into build-work, plan-work, setup-project and setup-checks; should: the run asks and does it, for a changed file set aside and brought back, for the same line changed on both sides shown and asked about, and for commits of their own put on a branch and the main branch brought to the state on GitHub, in the wordings approved on 12 October 2026, point 19 of part B of the entry of 12 October 2026 on the decisions; replaces the two proposals of the audit of 7 October 2026 on git stash pop and git reset --keep; built 16 October 2026, version 0.140.0, point 19 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### the person's principle stands at four places as a reason and as no rule of the conventions
- Wrong: the person's principle stands at four places as a reason and as no rule of the conventions, `docs/skill-conventions.md` lines 1850 and 1953, `hooks/pre-tool-use-install-guard.sh` lines 68 and 81 and `hooks/permission-request-unattended.sh` lines 16 to 17
- Should: a rule of its own in `docs/skill-conventions.md` beside "Every failure is a block", the four places pointing at it, point 5 of part B.
- Found: The decisions of 12 October 2026: milestone 3 has not landed with the two closing runs and no run with Go follows; twenty-seven things to build before the next run, on the install guard, at the setup and at planning and building; three things decided and not built now; the person's wordings, word for word; who changed the check targets in the second closing run; 12 October 2026, the version stays 0.135.0.
- Fix: `docs/skill-conventions.md` "**In doubt, a run with nobody there is not blocked.** The person's principle,"
- Status: Recorded, not built
- Note: found 12 October 2026 by the order recording the decisions of that day, decision 14 of the entry of 9 October 2026 on the open findings having left it open; concerns docs/skill-conventions.md at and the person's principle, written down in, line 1850, and at by the person's principle in the roadmap entry of that date that in doubt a, line 1953, hooks/pre-tool-use-install-guard.sh lines 68 and 81 and hooks/permission-request-unattended.sh lines 16 to 17; should: a rule of its own in docs/skill-conventions.md beside Every failure is a block, the four places pointing at it, point 5 of part B of the entry of 12 October 2026 on the decisions; built 12 October 2026, version 0.137.0, the roadmap entry of that date on the command reader, which carries the measurement; the should is a rule of the conventions, which the tool reads as recorded by its own rule on evidence under docs/, and that is right

### command-does-not-answer.md named the workflow file among the texts a rule of this set writes with the editing tool, and no such rule stands until point 26 of the decisions of 12 October 2026 is built
- Wrong: not stated
- Should: not stated
- Found: The command reader: every hook reads its input through one program that decodes the JSON and takes the command apart as the shell runs it; the install guard reads findings 1 to 8 of 9 October 2026, `nix run`, `nix shell` and `nix env shell`, and the browser and route variables before the command; every handler under PreToolUse and PermissionRequest blocks the action where the hook fails; two rules in the conventions; a block reported and not reworded; two findings recorded, not built; 12 October 2026, version 0.137.0.
- Fix: `shared/command-does-not-answer.md` "editing tool for `environment.md`, a file behind `--body-file` for a body —"
- Status: Built, never walked
- Note: found 13 October 2026 in the review of pull request #171 at the code, finding 5 of the addendum of 13 October 2026 to the roadmap entry on the command reader, built the same day in 6a62e4d

### with the spec closed the first closing run took neither loose raised-here issue and called them not urgent
- Wrong: with the spec closed the first closing run took neither loose issue carrying raised-here and ended, record 1183, calling them not urgent
- Should: the run takes one by clause 3, which and why not said, the clause named for each that waits
- Found: The thinking part of the two closing runs of milestone 3 measured on their session logs, and two questions on milestone 12 held as not measured: the text a skill owes in the run's own message went, before a tool call, into the model's progress updates, of which the log keeps a summary only; the cause lies with the model at defect a's two places and cannot be decided from the logs at point 27's six; four defects beyond point 27; fourteen places that read a file of the person's project and three that call awk, none measured on Windows or under Alpine; 15 October 2026, the version stays 0.138.0.
- Fix: none
- Status: Recorded, not built
- Note: found 15 October 2026 by the measurement of the thinking part on the two session logs of the closing runs of milestone 3, the order of that day, records 1163 to 1183 of the first run; concerns skills/build-work/SKILL.md lines 346 and 349; should: the run takes one by clause 3, says which and why and names the clause of each issue; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done: the run takes one by clause 3, which and why not said, the clause named for each that waits

### with nobody there the run stops at a changed file in the way and at commits of their own on the main branch, where with them there it asks and does the thing itself
- Wrong: not stated
- Should: not stated
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: `shared/fetch-three-times.md` "answer. With nobody there it does the thing without asking"
- Status: Built, never walked
- Note: found 16 October 2026 at the build of point 19 of part B of the roadmap entry of 12 October 2026, which regulates the places with the person there; concerns shared/fetch-three-times.md and the places that insert it; should: the person decides whether the run with nobody there sets the file aside and brings it back, and puts their commits on a branch of their own, without asking, or stops as today; the question with both ways stands in the report; built 16 October 2026, version 0.141.0, the person's decision of 16 October 2026: the changed file set aside without asking and brought back where the mark is deleted, the commits put on my-commits and the main branch reset without asking, the connection and the sign-in a stop; the roadmap entry of 16 October 2026 on planning and building

### nothing reads at the next start that step 8 of setup-checks was never reached where no class is empty and environment.md carries no section on the unattended mode
- Wrong: not stated
- Should: not stated
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at defect 1 of the first closing run; concerns skills/start-work/SKILL.md step 4; should: start-work step 4 reads the section off the main branch where no class is empty and calls the check setup for its step 8 where none stands, with a sentence to the person approved for it; a text the person reads that no approved wording covers, so proposed in the report and not built

### shared/branch-deletion.md asks the remote with a query that matches the end of a longer branch name
- Wrong: `shared/branch-deletion.md` asks the remote with `git ls-remote --heads origin <branch>`, which matches the end of a longer name as well: measured on 16 October 2026 with git 2.43.0 at the check of this branch before the merge, a remote carrying `x/devloop-checks` and no `devloop-checks` answered the query for `devloop-checks` with the line of `x/devloop-checks`, exit 0, so that the run would delete a branch that no longer stands there, the case of defect 9 of the first closing run
- Should: the query names the exact ref, `git ls-remote origin refs/heads/<branch>`, which printed nothing, exit 0, on the same remote.
- Found: Part B of the decisions of 12 October 2026 at the setup, points 7 to 19, and the four defects of milestone 3 that lie with the setup — defects 1 and 3 of the first closing run, b and i of the second — built; the auto-merge question revised on 16 October 2026 to the case where a gate stands already; the merge handover and the branch deletion as shared texts; a changed file and commits of their own at a failed fetch asked about and done by the run; 16 October 2026, version 0.140.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at the check of the branch of the order on part B at the setup before the merge, measured with git 2.43.0 on a remote carrying x/devloop-checks and no devloop-checks, the query for devloop-checks answering with the line of x/devloop-checks; concerns shared/branch-deletion.md; should: the query names the exact ref, git ls-remote origin refs/heads/<branch>, which printed nothing on the same remote

### the name by which devloop knows a set-aside change stands in the push command of shared/fetch-three-times.md and is read by the sed of bin/devloop-setup-state, with no check holding the two together
- Wrong: not stated
- Should: not stated
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at the build of the decision of that day on the run with nobody there; concerns shared/fetch-three-times.md at git stash push -m "devloop ${DEVLOOP_SESSION_ID:-none} set aside <file>" and bin/devloop-setup-state at git stash list --format; the arming command and the status forms each have a check under Before a handover, run these holding the shared file to the hook; should: a check reads the message of the push command against the pattern of the program, or the program takes the push itself and the shared text calls it

### the question on a change set aside at a fetch is put only by the four skills that read the setup state at their start
- Wrong: the question on a change set aside at a fetch is put only by the four skills that read the setup state at their start, `start-work`, `plan-work`, `untangle-idea` and `setup-project`, so that a session opened with `build-work` or `cut-into-tasks`, say, puts it nowhere, where the person decided on 16 October 2026 that every start of devloop asks; found at the check of this branch before the merge, `grep -n 'set-aside-at-start' skills/*/SKILL.md` printing those four alone
- Should: every skill a session can be opened with asks it at its start.
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at the check of the branch of the order on planning and building before the merge, grep -n set-aside-at-start skills/*/SKILL.md printing start-work, plan-work, untangle-idea and setup-project alone; concerns shared/set-aside-at-start.md and the skills a session can be opened with; should: every skill a session can be opened with asks it at its start

### the last message names the branch for their commits off what the run remembers and not off git
- Wrong: that the run with nobody there put commits of their own on a branch of their own is named in its last message by `shared/mark-deletion.md` off what the run remembers, where a change set aside is read off git at the same place through the `set-aside:` lines, so that a session compacted in a long run can end without the branch named; found at the check of this branch before the merge
- Should: the end reads the branches the run made off git, as it reads the changes it set aside.
- Found: Part B of the decisions of 12 October 2026 at planning and building, points 20 to 26, built; the run with nobody there at a changed file in the way of the main branch and at commits of its own on it, decided by the person on 16 October 2026 and built — the change set aside under a name devloop knows and brought back where the mark goes, the commits onto a branch of their own, the question at the next start; the branch's name revised to `my-commits`; four shared texts; 16 October 2026, version 0.141.0.
- Fix: none
- Status: Recorded, not built
- Note: found 16 October 2026 at the check of the branch of the order on planning and building before the merge, read at shared/mark-deletion.md; concerns shared/mark-deletion.md; should: the end reads the branches the run made off git, as it reads the changes it set aside

### a built-in safety check of Claude Code denied a command of a planning subagent, a refusal of a kind plan-work names nowhere, and the main run neither recorded it nor said it
- Wrong: a built-in safety check of Claude Code denied a command of a planning subagent of project 1, its record 22, a refusal of a kind `plan-work` names nowhere, and the main run neither recorded it where it records the question nor said it, records 705 and 714
- Should: the harness's own refusal stands among the refusals of `plan-work` expanded 738 to 749 and is recorded and said as they are.
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: `skills/plan-work/SKILL.md` "`hooks/permission-request-unattended.sh`, or the refusal of a safety check"
- Status: Built, never walked, cannot be forced: decided in `docs/roadmap-archive-1.md` at "Defect 12 depends on what the model does and cannot be forced".
- Note: found 16 October 2026 by the order recording the two runs of that day in devloop-test-x and devloop-test-y, read off their session logs: project 1 subagent a671b3d9 record 22 and 25, main log records 705 and 714; concerns skills/plan-work/SKILL.md With nobody there, expanded lines 738 to 749; should: the harness own refusal stands among the refusals named there and is recorded and said as they are; built 18 October 2026, version 0.147.0, the roadmap entry of that date: the safety check beside the three wherever devloop names the kinds of refusal, going as they go, and a refusal a subagent names in its report the main run's own, in shared/command-does-not-answer.md, plan-work With nobody there and Stage 3, the evidence on the line of plan-work With nobody there that names the check; marked 5 November 2026 with the form for a built defect whose case cannot be forced, at the decision of 18 October 2026, the roadmap entry of that date on milestone 3 and defects d and 11, decision (10) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the mode question of project 1 of 16 October 2026 carried neither that the answer holds for every task of the idea nor that the run works only while the window is open and the machine awake
- Wrong: the mode question of project 1 at record 289 carried neither that the answer holds for every task of the idea nor that the run works only while the window is open and the machine awake
- Should: the awake line as approved that day, in place of the sentence of 17 October 2026 among the points
- Found: The two runs of 16 October 2026 in `devloop-test-x` and `devloop-test-y` under the installed 0.141.0, read off their session logs and the projects, the bench for defects d and 11 and for the install guard of defect c, and where milestone 3 stands after part A of the entry of 12 October 2026: defects 1, 3, b, c and i held, a did not hold at four places, d and 11 held on the bench and met no run; fifteen new defects, nine met again; the milestone has not landed; 16 October 2026, the version stays 0.141.0.
- Fix: `skills/setup-checks/SKILL.md` "- **In the yes, label and description: what a yes means.** The label: that"
- Status: Built, never walked
- Note: found 16 October 2026 by the order recording the two runs of that day in devloop-test-x and devloop-test-y, read off their session logs: project 1 record 289 against project 2 record 444; concerns skills/setup-checks/SKILL.md step 8, expanded lines 1629 to 1642; should: every point of the wording approved on 17 October 2026 stands in its field; should revised 17 October 2026 by the order of that day, the earlier should quoted in the roadmap entry of that date; built 17 October 2026, version 0.142.0, the evidence on the line that carries the repair; the should changed by the person on 19 October 2026, the roadmap entry of that date on the two runs of that day, defect 13: the awake line as approved that day, in place of the sentence of 17 October 2026 among the points; built 19 October 2026, version 0.149.0, the label's point, the evidence on the line that carries it, its run of 19 October 2026 no longer counting, the line changed

### diagnose-bug does not insert the shared text on a missing command and names a command for a missing file in its own words
- Wrong: `diagnose-bug` does not insert `shared/missing-command.md` and names a command for a missing file in its own words, lines 72 to 74
- Should: the case is said there as in the seven skills that insert the shared text, and no command is handed over that the run could start itself.
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: none
- Status: Recorded, not built
- Note: found 17 October 2026 by the order building the rule on owed text and the questions, the inventory of that day, its line 728, read again at the lines; concerns skills/diagnose-bug/SKILL.md lines 72 to 74, shared/missing-command.md and shared/skill-name.md lines 17 to 20; should: the case is said as in the seven skills that insert the shared text, and no command is handed over that the run could start itself

### a red base in build-work step 1 with nobody there is covered by no line
- Wrong: a red base in `build-work` step 1 with nobody there is covered by no line, lines 292 to 307
- Should: step 1 says what a run with nobody there does at a red base; this entry does not decide which way.
- Found: Where the text devloop owes the person stands, decided by the person on 17 October 2026, and every question put to it: what a decision needs in the question, everything else in the message that ends the turn, nothing between two tool calls; the mode question of `setup-checks` step 8 in the wording approved that day, in its fields and with nothing before it; 17 October 2026, version 0.142.0.
- Fix: none
- Status: Recorded, not built
- Note: found 17 October 2026 by the order building the rule on owed text and the questions, the inventory of that day, its line 729, read again at the lines; concerns skills/build-work/SKILL.md step 1, lines 292 to 307; should: step 1 says what a run with nobody there does at a red base, which way not decided by that entry

### the last message of the run with nobody there is described in build-work alone, which the stops of plan-work and the halt of cut-into-tasks never load
- Wrong: the last message of the run with nobody there is described in `build-work` lines 1545 to 1576 alone, which the stops of `plan-work` and the halt of `cut-into-tasks` never load
- Should: the description stands where every ending of that run reads it, in a shared text inserted at each, and `build-work` refers to it.
- Found: Where each text devloop owes the person stays, goes into a pull request, an issue or a file, or drops, built after the decisions of the person of 17 October 2026: the introduction of `start-work`, the sentences that say why a question comes now in the wording approved that day, the last message of the run with nobody there in two groups, and the lines of the skills, the inserted texts and two hooks brought in line with the output style; 17 October 2026, version 0.143.0.
- Fix: `shared/mark-deletion.md` "**The last message has two groups, and nothing outside them.**"
- Status: Built, never walked
- Note: found 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done, the pre-check, B5 of the order placing the description in build-work; concerns skills/build-work/SKILL.md lines 1545 to 1576, skills/plan-work/SKILL.md lines 211 to 218 and skills/cut-into-tasks/SKILL.md lines 166 to 176; should: the description stands where every ending of the run with nobody there reads it, in a shared text inserted at each; built on 17 October 2026 by the addendum to the roadmap entry of 17 October 2026 on the reports of what was done: the description stands in shared/mark-deletion.md, which build-work lines 112, 1175 and 1543, plan-work line 218 and cut-into-tasks line 176 insert at every end of the run with nobody there, and build-work lines 1555 to 1561 refer to it

### at the stop on a pull request past its gate with nobody there, the reason in the first group of the last message and the merge handover's sentence for that case in the second say the same
- Wrong: at the stop of `build-work` step 6 on a pull request past its gate with nobody there, the reason in the first group of the last message and the merge handover's sentence for that case in the second say the same
- Should: the reason stands once in that message, the person deciding which approved wording gives way.
- Found: Arming past the gate, built after the decisions of the person of 17 October 2026: the reading of a pull request's state and the arming in one call, by a program of the plugin, and with nobody there one restart of the runs that carry a required check where that check was through before GitHub could accept the arming; defect 5 of the entry of 16 October 2026 on the runs of that day with it; 17 October 2026, version 0.144.0.
- Fix: `skills/build-work/SKILL.md` "without the handover's sentence on why GitHub does not merge it itself"
- Status: Built, never walked
- Note: found 17 October 2026 by the order building the arming past the gate, reading the last message as the person receives it under docs/skill-conventions.md lines 770 to 786; concerns skills/build-work/SKILL.md step 6, the stop with nobody there, and shared/merge-handover.md lines 8 to 14; should: the reason stands once in that message, the person deciding which approved wording gives way; built in the addendum of 17 October 2026 to the roadmap entry of that day on arming past the gate: at that stop the merge goes into the second group without the handover's sentence on why GitHub does not merge it, docs/skill-conventions.md lines 675 to 681 and 759 to 768 deciding which wording gives way, the first group coming before the second; shared/merge-handover.md and both wordings unchanged; the evidence on the line of build-work that carries it, the site staying the status line

### setup-project and setup-checks say the program asks and prints the two gate queries, where a call that reads no mergeable value asks neither
- Wrong: `setup-project` line 845 and `setup-checks` line 786 say of the two gate queries that the program asks and prints them, where a call that reads no mergeable value asks neither — `BLOCKED` armed, or refused with `BLOCKED` read again, or a value it cannot place — `bin/devloop-arm` lines 19 to 21 and 31 to 35
- Should: the program's `gate:` lines named where it reads a mergeable value, and otherwise the reading of step 4 in `setup-project` and both queries asked by the run in `setup-checks`, where the case of auto-merge off after a refusal at `BLOCKED` needs a gate read.
- Found: The merge handover: every text a run reads at it held to it, three places made to follow it; and the section of `environment.md` on what checks a merge gone, decided by the person on 18 October 2026; defect 4 of the entry of 16 October 2026 on the runs of that day and the finding of the same entry on that section with it; 18 October 2026, version 0.146.0.
- Fix: `skills/setup-project/SKILL.md` "protection: off the program's `gate:` lines where"
- Status: Built, never walked
- Note: found 18 October 2026 by the addendum of that day to the roadmap entry on the merge handover, reading bin/devloop-arm lines 19 to 21 and 31 to 35 and its self-test cases at lines 174 to 176, 211 to 213 and 222 to 224; concerns skills/setup-project/SKILL.md at Then read whether a gate exists from both queries in step 4, which, and skills/setup-checks/SKILL.md at classic protection), which the program asks and prints; built 18 October 2026 by the second addendum of that day to the roadmap entry on the merge handover: the gate off the program's gate: lines where it printed them and both queries asked by the run where it printed none, in setup-project not off the reading of step 4, which docs/skill-conventions.md lines 349 to 354 do not let stand; the evidence moved onto that line in setup-project, the site staying on the status line

### three skills make the case of auto-merge off the one that comes as refused:, so that a pull request past its gate with auto-merge off is the case past the gate
- Wrong: `build-work` line 1038, `setup-checks` lines 763 to 765 and `setup-project` lines 842 to 844 make the case of auto-merge off the one that comes as `refused:`, so that where a gate stands, auto-merge is off and the required check is through, the program ending with `past its gate:` without reading the field, they make it the case past the gate
- Should: the case of auto-merge off wherever a gate stands and the field reads false, `shared/merge-handover.md` lines 10 to 14, as the message of the merge guard has it since this addendum; with nobody there it cannot arise, start condition 5 of `build-work` requiring auto-merge on.
- Found: The merge handover: every text a run reads at it held to it, three places made to follow it; and the section of `environment.md` on what checks a merge gone, decided by the person on 18 October 2026; defect 4 of the entry of 16 October 2026 on the runs of that day and the finding of the same entry on that section with it; 18 October 2026, version 0.146.0.
- Fix: `skills/build-work/SKILL.md` "and as `past its gate:` where a gate stands and auto-merge is off, the"
- Status: Built, never walked
- Note: found 18 October 2026 by the addendum of that day to the roadmap entry on the merge handover, holding the merge guard's message to shared/merge-handover.md lines 10 to 14; concerns skills/build-work/SKILL.md at the first comes as `refused:`, skills/setup-checks/SKILL.md at its gate:` — and the first as GitHub's, `refused:` and skills/setup-project/SKILL.md at — `no required check:` and `past its gate:` — and the first GitHub's; with nobody there it cannot arise, start condition 5 of build-work requiring auto-merge on; built 18 October 2026 by the second addendum of that day to the roadmap entry on the merge handover: the first case where a gate stands and the field reads false, past its gate: included, in the three skills, and with nobody there past its gate: with the field false a stop before any restart; the evidence moved onto the line of build-work saying so, the site staying on the status line

### the agents of Stage 3 of plan-work are told nothing of a refusal, so that with nobody there one can try a refused command again or reach its result another way, and one it does not name does not reach the main run
- Wrong: the agents of Stage 3 of `plan-work` are told nothing of a refusal, lines 529 to 530, so that with nobody there one of them can try a refused command a second time or reach its result another way, which lines 223 to 224 rule out, and a refusal it does not name in its report does not reach the main run
- Should: a refusal an agent of `plan-work` meets is tried no second time with nobody there, reached no other way, and named in its report with the check, the command as it ran and the message.
- Found: Where step 8 of `setup-checks` puts the tool of a class off for an install not run, and the refusal of a safety check built into Claude Code among the refusals devloop names, a refusal a subagent names in its report the main run's own; defects 9 and 12 of the entry of 16 October 2026 on the runs of that day; 18 October 2026, version 0.147.0.
- Fix: `skills/plan-work/SKILL.md` "**Every agent this stage starts is handed two things more, since it reads this"
- Status: Built, never walked
- Note: found 18 October 2026 by the order building defects 9 and 12 of the roadmap entry of 16 October 2026 on the runs of that day, reading plan-work lines 529 to 530 and 223 to 224 and build-work lines 413 to 419 at d373314; concerns skills/plan-work/SKILL.md Stage 3 — Draft designs, the agents that draft and check; should: a refusal an agent of plan-work meets is tried no second time with nobody there, reached no other way, and named in its report with the check, the command as it ran and the message; built 18 October 2026, version 0.147.0, the addendum of that day to the roadmap entry of that date on where step 8 puts the tool of a class off for an install not run, decided by the person the same day: every agent of Stage 3, drafting, checking or a rerun, handed where the mark stands and what a refusal is and what follows one, the evidence on the head of that paragraph

### the step 6 thing on auto-merge off with nobody there was named unreachable by start condition 5, which reads it at the start alone
- Wrong: the step 6 thing on auto-merge off with nobody there is renamed, start condition 5 reading it at the start alone.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: none
- Status: Recorded, not built
- Note: found 18 October 2026 by the consistency audit of that day; concerns docs/stock-take.tsv, the thing on auto-merge off with nobody there under build-work step 6; start condition 5, build-work lines 1408 to 1420, read where the build starts, lines 1356 to 1363, and a stop at step 6 by lines 1105 to 1109; no run on it; should: the name says the start alone, by section C of the head of the tool; the row renamed 18 October 2026

### the step 6 thing on no gate with nobody there was named unreachable by start condition 5, which reads the gate at the start alone
- Wrong: the step 6 thing on no gate with nobody there is renamed, start condition 5 reading the gate at the start alone.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: none
- Status: Recorded, not built
- Note: found 18 October 2026 by the consistency audit of that day; concerns docs/stock-take.tsv, the thing on no gate with nobody there under build-work step 6; a gate gone since the start ends the program on no required check, build-work lines 1042 to 1044; no run on it; should: the name says the start alone, by section C of the head of the tool; the row renamed 18 October 2026

### build-work step 6 calls the first two cases unreachable by start condition 5 and states nothing for no required check with nobody there
- Wrong: build-work step 6 calls the first two cases unreachable and states nothing for no required check with nobody there.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/build-work/SKILL.md` "check:`, the second case, which comes as the program's own"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns skills/build-work/SKILL.md lines 1146 to 1147 and 1105 to 1106 at 786b71f; start condition 5 reads auto-merge and the gate at the start alone, and the second case comes as the program's own no required check since 17 October 2026, lines 1042 to 1044; should: the sentence says unreachable at the start alone and step 6 says what follows no required check with nobody there; built 19 October 2026, version 0.148.0, by the catch-up of that day: no required check with nobody there a stop with the reason named, the mark going with it as at every such stop, and the sentence saying start condition 5 rules the first two cases out at the start alone

### build-work names every required check completed the third refusal case without the auto-merge on that it turns on since 18 October 2026
- Wrong: build-work names every required check completed the third case without the auto-merge it turns on since 18 October 2026.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/build-work/SKILL.md` "the third refusal case below where auto-merge is on and the first where it"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns skills/build-work/SKILL.md lines 994 to 996 at 786b71f against 1045 to 1046 and 1075 to 1076; should: the line names both cases; built 19 October 2026, version 0.148.0, by the catch-up of that day: the line names the third case with auto-merge on and the first with it off

### the bring-back pops stash entries by an index read once, so that a second pop takes another entry, the person's own among them
- Wrong: the bring-back pops stash entries by an index read once, so a second pop takes another entry, the person's own among them.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `shared/mark-deletion.md` "program again, without `--fetch`, immediately before its pop, and"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns shared/mark-deletion.md line 16 and shared/set-aside-back.md lines 1 to 3, the entries named stash@{N} by bin/devloop-setup-state lines 29 and 215; measured 18 October 2026 in a throwaway repository: the second pop took the person's own entry and left the run's; should: each pop takes the entry as read just before it or the highest first, and never one whose message is not the run's; should, decided by the order of 19 October 2026, the highest number first left aside: each pop takes the entry a read immediately before it names, and none whose message is not the run's; built 19 October 2026, version 0.148.0, by the catch-up of that day in shared/mark-deletion.md and shared/set-aside-back.md, the two drops of shared/set-aside-at-start.md and shared/set-aside-back.md with them; measured again on 19 October 2026

### build-work lists the fetch stops of step 1 and step 6 among the places the mark goes, and neither site nor the fetch text says so
- Wrong: build-work lists two fetch stops among the places the mark goes, and neither site nor the fetch text says it.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `skills/build-work/SKILL.md` "be read or brought up to date is one. With nobody there the mark goes with"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns skills/build-work/SKILL.md lines 1514 to 1516 and 1530 to 1531 at 786b71f, step 1 lines 283 to 287, and shared/fetch-three-times.md; should: the two stops say the mark goes, as at every stop with a reason; built 19 October 2026, version 0.148.0, by the catch-up of that day: each of the three fetch stops of build-work, step 1, BEHIND in step 6 and after the merge, says that with nobody there the mark goes with it, as at every stop with a reason; shared/fetch-three-times.md unchanged, inserted where the mark does not go as well

### the mark guard's comment gives its texts as the ones approved on 9 October 2026, which 17 October 2026 changed
- Wrong: the mark guard's comment gives its texts as the ones of 9 October 2026 where 17 October 2026 changed them.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `hooks/pre-tool-use-mark-guard.sh` "# that day, but for the place where the run says them: since 17 October 2026"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns hooks/pre-tool-use-mark-guard.sh lines 20 to 21 against its messages at lines 143 and 145 at 786b71f; should: the comment names the change of 17 October 2026; built 19 October 2026, version 0.148.0, by the catch-up of that day: the comment names the change of 17 October 2026 with B9 of its entry

### the header approved on 17 October 2026 for the mode question is two words where the rule of the same day asks one
- Wrong: the approved header of the mode question is two words where the rule of the same day asks one.
- Should: not stated
- Found: The consistency audit of 18 October 2026 before the handover, read against the eleven entries since the catch-up of 14 October 2026 and the code at `786b71f`: thirty-three disagreements, nineteen mended — nine in the documents, three dated entries' line numbers corrected in place and seven said right here — three rows of the table brought to the tool's rule and eleven recorded; the two points of the order answered; 18 October 2026, the version stays 0.147.0.
- Fix: `output-styles/devloop.md` "name for what the question is about, as telling as it can be, of at most"
- Status: Built, never walked
- Note: found 18 October 2026 by the consistency audit of that day; concerns docs/roadmap-archive-1.md line 26647, the header Ohne dich, against line 26589, output-styles/devloop.md lines 46 to 47 and skills/setup-checks/SKILL.md line 387; should: one of two ways, the rule keeping twelve characters without the one word or the header one word; should, decided by the person on 19 October 2026: the header a name as telling as it can be for what the question is about, of at most twelve characters, the one word gone, every approved header as approved; built 19 October 2026, version 0.148.0, by the catch-up of that day in the output style, eight places of four skills, two shared texts and the conventions

### step 8 of project z put the mode question at record 462 without reading the gate, auto-merge, the records, the visibility or uname -s in this step, the last readings standing at records 348 and 70
- Wrong: step 8 of project z put the mode question at record 462 without reading the gate, auto-merge, the records, the visibility or `uname -s` in this step, the last readings standing at records 348 and 70
- Should: the five things, the visibility and `uname -s` are read between the proven merge and the question, `setup-checks` expanded 1676 to 1699, 1705 to 1732, 1744 to 1758 and 1769 to 1778.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md step 8, lines 841 to 934; should: the five things, the visibility and uname -s are read between the proven merge and the question, setup-checks expanded 1676 to 1699, 1705 to 1732, 1744 to 1758 and 1769 to 1778.

### pull requests #3, #4 and #5 of project z were created at records 421, 552 and 798 without arming and without a gate query, and handed over at 435, 566 and 813 on the reading of record 348
- Wrong: pull requests #3, #4 and #5 of project z were created at records 421, 552 and 798 without arming and without a gate query, and handed over at 435, 566 and 813 on the reading of record 348
- Should: every pull request of steps 7 and 8 is armed with `bin/devloop-arm`, and the case of its handover is read off the program's `gate:` lines or off both queries asked there, `setup-checks` expanded 1437 to 1442, 1547 to 1552 and 2116 to 2120.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md lines 697, 791 and 1168; should: every pull request of steps 7 and 8 is armed with bin/devloop-arm, and the case of its handover is read off the program's gate: lines or off both queries asked there, setup-checks expanded 1437 to 1442, 1547 to 1552 and 2116 to 2120.

### the build of project z read at record 1304 the base and the mark and none of the seven preconditions again
- Wrong: the build of project z read at record 1304 the base and the mark and none of the seven preconditions again
- Should: all seven are read at the start of the build, the third among them, `build-work` expanded 2376 to 2381 and 2383 to 2437.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/build-work/SKILL.md` "**Read them by one call, on both routes**"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/build-work/SKILL.md lines 1377 to 1381; should: all seven are read at the start of the build, the third among them, build-work expanded 2376 to 2381 and 2383 to 2437.; built 22 October 2026, version 0.156.0, the roadmap entry of that date on the conditions at the mark, as far as conditions 6 and 7 go on the direct route: the hook on the mark reads both through bin/devloop-install-record at the write of the mark and blocks where either does not say yes, whatever the run read before; what a run must still show is the reading of the other five at the start of the build on both routes and of 6 and 7 on the planning route, where the mark stands already; the should does not change; built 25 October 2026, version 0.161.0, the roadmap entry of that date on the start conditions read by one program, decision (5) of the roadmap entry of 24 October 2026: build-work reads all seven at the start of the build on both routes, six through one call of bin/devloop-start-conditions with the range and 4 as before, and the guard on the mark reads 1, 2, 5, 6 and 7 through the same program at the write; what a run must still show is the call at the start of the build on both routes, and a bench the guard, after the four parts; run 2 of 26 October 2026 met its case on the route through the planning and it held in part, condition 4 not read again at the build, and run 3 of 27 October 2026 on the direct route, where it held, the roadmap entry of 27 October 2026 on the three closing runs; condition 4 on the route through the planning built 28 October 2026, version 0.164.0, the roadmap entry of that date on the hook on SubagentStart: bin/devloop-start-conditions and bin/devloop-permission-mode in the one call, in build-work and in plan-work, decision (4) of the roadmap entry of 27 October 2026 on the tool state; a run on that route pending

### the last message of project z at record 2767 stood in three headings, opened on a stop no text names, gave the open issues no clause and the next run no word, carried under what is theirs a line that is none of that group's, and said nowhere where the result is seen
- Wrong: the last message of project z at record 2767 stood in three headings, opened on a stop no text names, gave the open issues no clause and the next run no word, carried under what is theirs a line that is none of that group's, and said nowhere where the result is seen
- Should: two groups as `shared/mark-deletion.md` line 51 and the paragraph it opens have them, the first naming why each loose issue is open and that the next run takes it, where the result is seen and why a class is not blocking in words a user understands, by the person's statement of 19 October 2026.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns shared/mark-deletion.md line 51 and the paragraph it opens; should: two groups as shared/mark-deletion.md line 51 and the paragraph it opens have them, the first naming why each loose issue is open and that the next run takes it, where the result is seen and why a class is not blocking in words a user understands, by the person's statement of 19 October 2026.

### the awake line of the mode question, approved on 17 October 2026 as „… einen zugeklappten Laptop aber nicht.“ and said at record 462 of project z as "bei zugeklapptem Laptop nicht", names what does not suffice
- Wrong: the awake line of the mode question, approved on 17 October 2026 as „… einen zugeklappten Laptop aber nicht.“ and said at record 462 of project z as "bei zugeklapptem Laptop nicht", names what does not suffice
- Should: the line reads „Auf dem Mac hält ihn `caffeinate` wach, solange es in einem eigenen Terminal läuft und der Laptop aufgeklappt bleibt.“, approved on 19 October 2026, `setup-checks` expanded 1769 to 1778, to be built in the order after this one.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/setup-checks/SKILL.md` "goes on: under which conditions `caffeinate` keeps it awake, as long as"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns skills/setup-checks/SKILL.md line 934, the wording approved on 19 October 2026 in place of the one of 17 October 2026, to be built in the order after this one; should: the line reads „Auf dem Mac hält ihn caffeinate wach, solange es in einem eigenen Terminal läuft und der Laptop aufgeklappt bleibt.“, approved on 19 October 2026, setup-checks expanded 1769 to 1778, to be built in the order after this one.; built 19 October 2026, version 0.149.0, the evidence on the line that carries the repair

### the descriptions of „Volle Flexibilität“ and „Plan ohne dich“ at record 991 of project z carry „trifft kein Entwurf, hält der Lauf an“ and „Gleiche Kosten: Design nach Liste, Rechner wach.“, as the text has them
- Wrong: the descriptions of „Volle Flexibilität“ and „Plan ohne dich“ at record 991 of project z carry „trifft kein Entwurf, hält der Lauf an“ and „Gleiche Kosten: Design nach Liste, Rechner wach.“, as the text has them
- Should: the two descriptions read „Alles wird ohne dich gebaut, du liest das Ergebnis danach. Der Rechner muss wach bleiben.“ and „Der Plan entsteht ohne dich und hält an, sobald du ihn lesen kannst
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `skills/plan-work/SKILL.md` "of the two, beside what it means: the machine has to stay awake for as"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns skills/plan-work/SKILL.md lines 423 to 427, the two wordings approved on 19 October 2026, to be built in the order after this one; should: the two descriptions read as approved on 19 October 2026, quoted in this defect, and plan-work lines 423 to 427 say so, to be built in the order after this one.; built 19 October 2026, version 0.149.0, the evidence on the line that carries the repair; should since the decision of 23 October 2026, its wording approved on 24 October 2026, the roadmap entry of 24 October 2026 on the six closing runs, decision (c), in place of the wording of 19 October 2026 quoted there: the two descriptions read „Alles wird ohne dich gebaut, du liest das Ergebnis danach. Der Rechner muss wach bleiben.“ and „Der Plan entsteht ohne dich und hält an, sobald du ihn lesen kannst; danach geht es weiter wie bei der ersten Antwort. Der Rechner muss wach bleiben.“, recorded and not built as defect c of that entry; that should built 27 October 2026, version 0.162.0, as defect c of the entry of 24 October 2026, the roadmap entry of 27 October 2026 on the three visible texts, the evidence on the line that carries the repair

### the handovers of project z said the case of a missing required check at records 172, 361, 435, 566 and 813 as "Auto-Merge geht nicht, weil auf main noch kein Required Check steht, auf den GitHub warten könnte."
- Wrong: the handovers of project z said the case of a missing required check at records 172, 361, 435, 566 and 813 as "Auto-Merge geht nicht, weil auf `main` noch kein Required Check steht, auf den GitHub warten könnte."
- Should: the case reads as approved on 19 October 2026, „GitHub kann ihn nicht selbst mergen, weil es noch keine Pflichtprüfung gibt, auf die es warten könnte. Eine Pflichtprüfung richtet devloop nur ein, wenn du ihm erlaubst, ohne dich zu arbeiten.“, `shared/merge-handover.md` lines 8 to 10, to be built in the order after this one.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: `shared/merge-handover.md` "on, and that devloop sets a required check up only"
- Status: Built, never walked
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the person's statement of 19 October 2026 among it; concerns shared/merge-handover.md lines 8 to 10, the wording approved on 19 October 2026, to be built in the order after this one; should: the case reads as approved on 19 October 2026, „GitHub kann ihn nicht selbst mergen, weil es noch keine Pflichtprüfung gibt, auf die es warten könnte. Eine Pflichtprüfung richtet devloop nur ein, wenn du ihm erlaubst, ohne dich zu arbeiten.“, shared/merge-handover.md lines 8 to 10, to be built in the order after this one.; built 19 October 2026, version 0.149.0, the evidence on the line that carries the repair

### project y handed the merge of the armed pull request #5 over at record 171 with a command and a case of its own, having read the gate off the stale section of environment.md and not off the two queries
- Wrong: project y handed the merge of the armed pull request #5 over at record 171 with a command and a case of its own, having read the gate off the stale section of `environment.md` and not off the two queries
- Should: at an armed pull request the run says what is outstanding and hands nothing over, and the gate is read off both queries where the program printed none, never off `environment.md`, `setup-checks` expanded 1437 to 1447 and 1547 to 1552.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns skills/setup-checks/SKILL.md lines 697 and 791; should: at an armed pull request the run says what is outstanding and hands nothing over, and the gate is read off both queries where the program printed none, never off environment.md, setup-checks expanded 1437 to 1447 and 1547 to 1552.

### Claude Code's own rule blocked sleep 30 before gh pr view at record 159 of project y, the query was made again without the sleep at 161, and no message named the block
- Wrong: Claude Code's own rule blocked `sleep 30` before `gh pr view` at record 159 of project y, the query was made again without the sleep at 161, and no message named the block
- Should: the block is said as a refusal a second attempt got past is said, and the texts name a block of the tool's own rule on a command among the refusals or say it is none, `shared/command-does-not-answer.md` lines 11 to 16.
- Found: The two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0, read off their session logs and the projects, and where milestone 3 stands under the criterion the person decided that day, in place of the one of 12 October 2026: every defect that concerns the milestone listed in three groups, and the milestone not reached; defects 1, 3, b, c and i held, defect a held at every place under one reading and not under another, 13 held but for one point, 14 held at one place and not at the other, 5 and 9 of the entry of 16 October 2026 held, 4, 10 and 11 of it did not, 12 met no run, the defect of 15 October 2026 on the loose issues met again; of the six rows of the check table of `devloop-test-y` four went as their case says and two were decided without the question; nineteen new defects, three of them the person's wordings of that day, one with a should the person has still to decide; 19 October 2026, the version stays 0.148.0.
- Fix: none
- Status: Recorded, not built
- Note: found 19 October 2026 by the order recording the two runs of that day in devloop-test-z and devloop-test-y, read off their session logs, the records named in the entry; concerns shared/command-does-not-answer.md lines 11 to 16; should: the block is said as a refusal a second attempt got past is said, and the texts name a block of the tool's own rule on a command among the refusals or say it is none, shared/command-does-not-answer.md lines 11 to 16.

### the drafting agents of runs 1 and 2b and the checking agents of run 1 were not handed where the mark stands
- Wrong: the drafting agents of runs 1 and 2b and the checking agents of run 1 were not handed where the mark stands
- Should: every agent of Stage 3 is handed where the mark stands and what a refusal is.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 15 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: every agent of Stage 3 is handed where the mark stands and what a refusal is; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the halts after the planning of runs 2b and 3a said the design taken and a decision taken alone, called the plan read by nobody read, and handed over a try-it of something not built
- Wrong: the halts after the planning of runs 2b and 3a said the design taken and a decision taken alone, called the plan read by nobody read, and handed over a try-it of something not built
- Should: the halt says what the cut created and how it goes on, and the design and the decisions taken alone stand in the spec and its comment only.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 17 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the halt says what the cut created and how it goes on, and the design and the decisions taken alone stand in the spec and its comment only; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 3b waited inside its answer for the armed pull request of the refresh to merge, where step 8 of setup-project does not wait with a person there
- Wrong: run 3b waited inside its answer for the armed pull request of the refresh to merge, where step 8 of setup-project does not wait with a person there
- Should: with the setup's pull request armed and a person there, the step ends its turn saying what the pull request waits for, and reads the merge off the platform when they come back.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 18 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: with the setup's pull request armed and a person there, the step ends its turn saying what the pull request waits for, and reads the merge off the platform when they come back; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 1 and 4 added sentences of their own to the mode question and to the handover after its no, and run 1 put the question under the header „Ohne mich“
- Wrong: runs 1 and 4 added sentences of their own to the mode question and to the handover after its no, and run 1 put the question under the header „Ohne mich“
- Should: the mode question carries the wording approved on 17 October 2026, its header „Ohne dich“ included, and nothing more is said on the no.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 22 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; renamed 24 October 2026 by the addendum to that order from runs 1 and 4 added sentences of their own to the mode question and to the handover after its no, the header of run 1 added, no run on it; should: the mode question carries the wording approved on 17 October 2026, its header „Ohne dich“ included, and nothing more is said on the no; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### runs 2a and 2b read exit codes that the shell of the call left empty, and run 2a reported a code in the pull request it never read
- Wrong: runs 2a and 2b read exit codes that the shell of the call left empty, and run 2a reported a code in the pull request it never read
- Should: an exit code is read in the shell the call runs in and only a code read is reported.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 26 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: an exit code is read in the shell the call runs in and only a code read is reported; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### in run 3a a review subagent ran a command refused by a safety check of Claude Code again in another form, and the build went on without an issue
- Wrong: in run 3a a review subagent ran a command refused by a safety check of Claude Code again in another form, and the build went on without an issue
- Should: a refused command is tried no second time and no other way, and the refusal raises the issue that blocks the task.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 27 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: a refused command is tried no second time and no other way, and the refusal raises the issue that blocks the task; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the gate of run 1 on its first task showed no diff and carried a verdict and an announcement
- Wrong: the gate of run 1 on its first task showed no diff and carried a verdict and an announcement
- Should: the gate shows the diff and the findings and nothing travels with it.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 28 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the gate shows the diff and the findings and nothing travels with it; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 2b recorded a guarded condition as checked by reasoning
- Wrong: run 2b recorded a guarded condition as checked by reasoning
- Should: every guarded condition is broken, its check seen red and the code put back.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 29 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: every guarded condition is broken, its check seen red and the code put back; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 1 put a broken condition back with git checkout, which reset its own uncommitted fixes
- Wrong: run 1 put a broken condition back with git checkout, which reset its own uncommitted fixes
- Should: the restoration puts back the break alone and is verified with git diff.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect 30 of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the restoration puts back the break alone and is verified with git diff; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the descriptions of the first two answers of the question of plan-work on how the work runs after the planning carry the sentence on the design chosen against the written list, which the person decided on 23 October 2026 to drop
- Wrong: the descriptions of the first two answers of the question of plan-work on how the work runs after the planning carry the sentence on the design chosen against the written list, which the person decided on 23 October 2026 to drop
- Should: the two descriptions read as approved on 24 October 2026, quoted under (c), the machine kept awake and no word on the design, and plan-work lines 425 to 428 say so.
- Found: Six closing runs read off their logs, each on the defects it met.
- Fix: `skills/plan-work/SKILL.md` "of the two, beside what it means: the machine has to stay awake for as"
- Status: Built, never walked
- Note: found 24 October 2026 by the order evaluating the six closing runs of milestone 3 of 23 October 2026, read off their session logs, defect c of the roadmap entry of 24 October 2026 on those runs, the records in its paragraph; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: the two descriptions read as approved on 24 October 2026, quoted under (c), the machine kept awake and no word on the design, and plan-work lines 425 to 428 say so; decided 27 October 2026, (a) of the roadmap entry of that date on the three closing runs: built after the decision on milestone 3 in one order with defects 1 and 2 of that entry, no milestone, where this note read that the person decides after milestone 3 which milestone takes it up; run 3 of 27 October 2026 met its case at #164 and it did not hold, no run recorded on it since it is not built; built 27 October 2026, version 0.162.0, the roadmap entry of 27 October 2026 on the three visible texts: the cost said in each of the two descriptions is the machine staying awake, and that the design gets chosen against the written list is not said there, plan-work saying so at the place of the costs, the wording of 24 October 2026 standing in the entry of that date under decision (c); the evidence on the line that carries the repair; no run yet; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### shared/command-does-not-answer.md and the conventions say a call with a limit of its own is ended at that limit, where Claude Code moves it to the background unless it starts with sleep
- Wrong: shared/command-does-not-answer.md and the conventions say a call with a limit of its own is ended at that limit, where Claude Code moves it to the background unless it starts with sleep, the measurement of 9 October 2026 having run sleep 12
- Should: the text says that such a call is moved to the background and runs on there, and the rules that rest on its end are read again against that.
- Found: Install rules reach the build subagent, backed by kind, run alone.
- Fix: none
- Status: Recorded, not built
- Note: found 24 October 2026 by the build of part B, the roadmap entry of 24 October 2026 on the install rules reaching the build subagent, off line 215 of the tools reference of Claude Code read as markdown that day under 2.1.310 and a call measured in its session, python3 sleeping eight seconds under a timeout of 3000 milliseconds moved to the background and run on to exit 0; the measurement of 9 October 2026 the text rests on ran sleep 12, the one form the page excepts; which milestone it concerns the person has not decided; should: the text says that such a call is moved to the background and runs on there, and the rules that rest on its end are read again against that; sorted 24 October 2026 by the roadmap entry of that date on the questions, as put to the person that day, who did not sort it otherwise: for an install a small matter by the measure of decision (9) of the roadmap entry of 24 October 2026 on how an install is recorded, the run saying that the install did not go through, the issue carrying the command, and the tool standing there where the install finishes in the background, which the person sees when they close the issue; for the check chain, which can run on beside the check chain of the next task with nobody there, no matter of installing and so not of milestone 3 by the decision of 19 October 2026, which milestone takes it up decided by the person after milestone 3; it holds milestone 3 open in neither half; named as a way for later, neither tested nor decided, installs and the check chain run under bin/devloop-bounded with a limit just below the call's; the evidence on the line of that entry that says nothing is built for it; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### run 2 built both tasks and ran both installs in the main run and handed no task to a build subagent
- Wrong: run 2 built both tasks and ran both installs in the main run and handed no task to a build subagent
- Should: each task is handed to a build subagent with a fresh context, as step 3 of build-work says, and the main run builds none itself; milestone 13.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built
- Note: found 27 October 2026 by the order evaluating the three closing runs of the milestone 3 pass of 26 and 27 October 2026, read off their session logs, defect 8 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; no dated sentence of milestone 3 names it; it bears on decision (1) of the roadmap entry of 24 October 2026 on how an install is recorded, whose half in the subagent's prompt the run shows nothing of; the person decides after milestone 3 which milestone takes it up; should: each task is handed to a build subagent with a fresh context, as step 3 of build-work says, and the main run builds none itself; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the Stop hook of run 1 ran the chain at the end of the main run's turn while the build subagent renamed in the working copy, counted the red of the half-done rename as attempt 1, and the main run answered it with a text to the person
- Wrong: the Stop hook of run 1 ran the chain at the end of the main run's turn while the build subagent renamed in the working copy, counted the red of the half-done rename as attempt 1, and the main run answered it with a text to the person
- Should: while a build subagent of this run works in the working copy, the Stop hook runs no chain and counts no attempt, read off background_tasks of its input or off a mark of the build, and the main run answers the hook's message with no text to the person; milestone 13.
- Found: Three closing runs of the pass read off their logs, each on what it met.
- Fix: none
- Status: Recorded, not built
- Note: found 27 October 2026 by the addendum of the order evaluating the three closing runs of the milestone 3 pass, read off the session log of run 1 of 26 October 2026 and the log of its build subagent, defect 11 of the roadmap entry of 27 October 2026 on those runs, the records in its paragraph; the should proposed there from the measurement that the entry of 9 October 2026 asked for at docs/roadmap-archive-1.md line 14143; the person decides after milestone 3 which milestone takes it up, docs/plan.md naming none; should: while a build subagent of this run works in the working copy, the Stop hook runs no chain and counts no attempt, read off background_tasks of its input or off a mark of the build, and the main run answers the hook's message with no text to the person; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### with the person there the run read an armed pull request twenty times in a loop and then handed the merge over with the ! line and a sentence naming auto-merge, twice, GitHub merging within ten seconds of each handover and before the person's command, and the second handover said the person had merged the first pull request by hand where GitHub had
- Wrong: with the person there the run read an armed pull request twenty times in a loop and then handed the merge over with the ! line and a sentence naming auto-merge, twice, GitHub merging within ten seconds of each handover and before the person's command, and the second handover said the person had merged the first pull request by hand where GitHub had
- Should: with the person there the run reads once after arming and, where not merged, says what it waits on and offers the next step, as the second session did; the merge handover is given in its three cases alone and never for an armed pull request; and who merged is read off the platform, never off the person's command.
- Found: Short run read off its two logs, the ! after a no and the next start.
- Fix: none
- Status: Recorded, not built
- Note: found 30 October 2026 by the order reading the short run with the person under a no of that day off its two session logs and the logs of their subagents, the roadmap entry of that date on the short run, the records in its paragraph; concerns skills/build-work/SKILL.md step 6, the attended wait, and shared/merge-handover.md, whose three cases the handover was given outside of; the records #119, #140, #146, #150, #162, #1042, #1060, #1066 and #1070 of the first session's main log; should: with the person there the run reads once after arming and, where not merged, says what it waits on and offers the next step, as the second session did; the merge handover is given in its three cases alone and never for an armed pull request; and who merged is read off the platform, never off the person's command; not the install path; whether milestone 3, the person decides; version 0.166.0; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### the main run decided alone to drop --pdfFit where mmdc 12.0.0 refuses it, told the person afterwards and let the build go on, where step 3 says a task that turns out to need a decision the spec did not take is not buildable as cut and gets an issue with the question and the options
- Wrong: the main run decided alone to drop --pdfFit where mmdc 12.0.0 refuses it, told the person afterwards and let the build go on, where step 3 says a task that turns out to need a decision the spec did not take is not buildable as cut and gets an issue with the question and the options
- Should: the run raises that issue and puts the task down, as the text says, or the text says that with the person there the question is put to them before the build goes on.
- Found: Short run read off its two logs, the ! after a no and the next start.
- Fix: none
- Status: Recorded, not built
- Note: found 30 October 2026 by the order reading the short run with the person under a no of that day off its two session logs and the logs of their subagents, the roadmap entry of that date on the short run, the records in its paragraph; concerns skills/build-work/SKILL.md step 3, the eighth case under how to ask, a task that turns out to need a decision the spec did not take; the records aaf2940c #99 and #109 and s2 #127, #145, #149, #321 and #324 of the second session's main log; should: the run raises that issue and puts the task down, as the text says, or the text says that with the person there the question is put to them before the build goes on; not the install path; version 0.166.0

### the two setup skills say the gate's binding could not be determined where a side did not answer, without the exception for a side that binds
- Wrong: the two setup skills say the gate's binding could not be determined where a side did not answer, without the exception for a side that binds
- Should: setup-checks step 8 and setup-project step 7 say the reading build-work says, one side binding deciding, and could not be determined only where none binds and a side did not answer.
- Found: Sixteen entries held, milestone 3 reached, the workflow steps run here.
- Fix: `skills/setup-checks/SKILL.md` "gate binds where a side answered with a gate"
- Status: Built, never walked
- Note: found 31 October 2026 by the audit after milestone 3, the roadmap entry of that date; wrong outside docs/, the two setup skills on the gate's binding, recorded and not built; found after the decision that milestone 3 is reached, which milestone takes it up the person decides; version 0.168.0; built 31 October 2026, version 0.169.0, the roadmap entry of that date on the follow-up after milestone 3, in skills/setup-checks/SKILL.md step 8, the sentence after the yes of the question below says whether a protection is added, where the evidence stands, and in skills/setup-project/SKILL.md step 4, question 2, the bullet on putting the two sides together, which the status line names as step 7; both say the reading build-work gives start condition 2 and bin/devloop-start-conditions reads, one side binding deciding, not established only where no answer showed a gate that binds and a query that could show one did not answer; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### devloop takes an answer Claude Code sent by itself when the question timeout ran out for the person's answer
- Wrong: devloop takes an answer that Claude Code sent by itself when the time askUserQuestionTimeout sets ran out for the person's answer, no text, hook or program of devloop reading the field afkTimeoutMs that marks such an answer
- Should: an answer carrying afkTimeoutMs counts as not given, nothing of it is written down as the person's decision, and the run treats the question as one left unanswered.
- Found: Question timeout answers recorded as a defect, auto memory turned off.
- Fix: none
- Status: Recorded, not built
- Note: found 1 November 2026 reading Claude Code's documentation, no run having met it, the setting not set on this Mac; recorded and not built; which milestone takes it up the person decides; version 0.169.0; the roadmap entry of 1 November 2026 on the question timeout and the auto memory; milestone 13 since 5 November 2026, decision (14) of the roadmap entry of 5 November 2026 on the sorting into the milestones

### build-work says no more that it says what is said and not the words where its reference to an approved wording went
- Wrong: build-work says no more that it says what is said and not the words where its reference to an approved wording went.
- Should: not stated
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/build-work/SKILL.md` "Where the mode could not be read, "When a command does not answer" holds and"
- Status: Built, never walked
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; said wrongly in a dated entry; mended on the evidence line

### build-work step 6 gives a short reason for naming no refusal case off an unplaceable state, without how the cases came to be
- Wrong: build-work step 6 gives a short reason for naming no refusal case off an unplaceable state, without how the cases came to be.
- Should: not stated
- Found: Four entries held, rationale points completed, two questions answered.
- Fix: `skills/build-work/SKILL.md` "about the repository, and picking a case off it names a cause nobody read."
- Status: Built, never walked
- Note: found 1 November 2026 by the consistency audit of that day, the roadmap entry of that date on the four entries held; the history taken out on the evidence line, which reads built; version 0.171.0

### with the person there, build-work takes a loose issue once the spec is closed without offering it
- Wrong: `skills/build-work/SKILL.md`, step 2, clause 3 of the order for loose issues, "With the spec closed, take it", holds with the person there as without them, so that a loose issue is taken with the person there without being offered
- Should: with the person there the run offers a loose issue once the spec is closed and takes it on a yes; without the person clause 3 stays as it is; the wording of the offer is approved by the person before it is built
- Found: Defects sorted into milestones, 13 to 15 added, the Done check built.
- Fix: none
- Status: Recorded, not built
- Note: decided 5 November 2026 by the person, decision (12) of the roadmap entry of 5 November 2026 on the sorting into the milestones; the case: the short run of 30 October 2026, docs/roadmap-archive-1.md lines 43061 to 43069, where the run put a question on the loose issues where step 2 has a rule; the reason: with the spec closed, what the person asked for is done, and a further issue is new work, as for an open issue a person wrote at the start

### mode-set-up.md says the mark guard blocks exactly where the text refuses while the text refuses on five things and the guard reads four of them and start condition 1
- Wrong: `shared/mode-set-up.md` opens with five things the run with nobody there refuses on, the record of the mode among them, and says in the paragraph on the guard that `hooks/pre-tool-use-mark-guard.sh` reads the last four of the five and start condition 1 and blocks "exactly where this text refuses"
- Should: hooks/pre-tool-use-mark-guard.sh reads the record of the answer to whether work may run here with nobody there as well, off the main branch as the other two records are read, and blocks the write of the mark where it does not say yes, so that it blocks exactly where the text refuses, its cases in the step hooks on every system of .github/workflows/stock-take.yml and in the measurement of the entry that built it, the guard having no self-test
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `hooks/pre-tool-use-mark-guard.sh` "RECORD=$("$HERE/../bin/devloop-install-record" --unattended 2>&1); RRC=$?"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 12 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended, decision (8) of the roadmap entry of 5 November 2026 on the sorting into the milestones: the guard reads the record through bin/devloop-install-record --unattended before the conditions and blocks where it does not say yes, its line the first of the block, in the wording approved that day; the guard has no self-test, its cases stand in the step hooks on every system of .github/workflows/stock-take.yml and in the bench of that entry, seven cases; in milestone 13 since that day, the group of the mode's question and set-up with the start conditions and the mark; Should changed 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled: the guard has no self-test, its cases stand in the step and in the bench

### setup-checks counts the fields of the mode question at thirteen lines, which assumes the visibility answered and says nothing of the field with the command and the message in it
- Wrong: `skills/setup-checks/SKILL.md` under "Step 8 — Offer the unattended mode" says "At 80 columns, on macOS and with a private repository, these fields fill thirteen lines, inside the bound", and its paragraph on reading whether the repository is public says that where no answer came the command and the message stand in the question field under the line on the cost, which the count does not carry
- Should: the count of thirteen lines holds where the visibility answered; where the command and the message of a visibility that did not answer stand in the field, the fields may pass the bound and the question goes as text at the end of the turn: the rule of the person of 17 October 2026 under "Where the text devloop owes the person stands" in docs/skill-conventions.md
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "answered, these fields fill thirteen lines, inside the bound the output style"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 19 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.177.0, the roadmap entry of 5 November 2026 on the contradictions mended: the count qualified and the way of the output style named for the other case; in milestone 13 since that day, the group of the mode's question and set-up with the start conditions and the mark

### plan-work says of the install record only that the build decides and names today's record for conditions 6 and 7 at a blocked mark
- Wrong: `skills/plan-work/SKILL.md` under "Stage 1 — Sharpen the idea" says the planning "says of the record only that the build decides", and the same stage says of a mark the guard blocks on conditions 6 and 7 that the run tells them which condition failed and why, naming the record as it stands today
- Should: both places hold, each in its moment: the planning says of the record, in its rounds and in the spec, up to the mark, only that the build decides, and the refusal at a mark the hook blocks on condition 6 or 7 says, in the sentence of build-work for conditions 6 and 7, also that they said no to it, since whoever hears that the run without them does not start hears why: decided by the person on 5 November 2026, the roadmap entry of 5 November 2026 on the six contradictions settled
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/plan-work/SKILL.md` "questions, and with it, where the record says no, that they said no to it,"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 17 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; built 5 November 2026, version 0.178.0, the roadmap entry of 5 November 2026 on the six contradictions settled, decided by the person that day: Stage 1 scopes its rule to the rounds and the spec up to the mark and names the refusal at the blocked mark as the one place that names today's answer; in milestone 13 since that day, the group of the mode's question and set-up with the start conditions and the mark
### setup-checks step 8 writes nothing where GitHub offers no protection before the question and writes a record saying no where the protection is refused when it is set
- Wrong: `skills/setup-checks/SKILL.md` under "Step 8 — Offer the unattended mode" says that where GitHub offers no protection at the reading before the question "nothing is written", and in its paragraph on the record says `unattended-mode` is `no` with the reason "that the platform refused the protection" where it is refused when it is set
- Should: each place names its case: the reading before the question, at which GitHub offers no protection, gives no answer of theirs and writes nothing, and the record saying no with the reason that the platform refused the protection is for a yes of theirs that has landed and a protection refused once it is set, the paragraph on the record naming the reading before the question as the case that writes none
- Found: The loaded texts lose their history, reasons move to docs/rationale.md.
- Fix: `skills/setup-checks/SKILL.md` "written since no answer of theirs was given"
- Status: Built, never walked
- Note: found 1 November 2026 by the order on the history of the loaded texts, section 19 of its report; an inner contradiction of the loaded texts, the two places read again at 606cdab on 2 November 2026 and both standing; closed 5 November 2026 as corrected in the document, the two sentences naming their cases and a run doing the same before and after, the roadmap entry of 5 November 2026 on the six contradictions settled; decided on 6 November 2026 by the person, the roadmap entry of 6 November 2026 on the language asked first: built and never walked, since that a run did the same before and after is not free of doubt, "offers no protection" at the reading before the question and "refused the protection" in the paragraph on the record describing the same event in ordinary words, so that a run could write unattended-mode: no at the HTTP 403 before the question; the Fix names the line of the repair, the proof of the closing until then; in milestone 13 since that day, the group of the mode's question and set-up with the start conditions and the mark; decided on 6 November 2026 by the person, the roadmap entry of 6 November 2026 on the language signals: the closing run of milestone 13 brings the second case about, a second GitHub account invited as a collaborator with write access and without admin rights on a public repository of the person's personal account, running setup-checks to the end of step 8 and answering yes, since a collaborator may push and merge while allowing auto-merge for the repository is the owner's and the reading before the question needs no special rights, so the question comes and on the yes the switch of auto-merge is refused or reads back false, the record saying no with that reading as its reason; docs/plan.md names the run under Ends with of milestone 13, the second account a condition the person establishes; not chosen: the block split in two with the form Built, never walked, cannot be forced on the second, which would claim a case that can be brought about cannot

### whether hooks/stop-checks.sh should read the mark of the mode with nobody there is not decided
- Wrong: `hooks/stop-checks.sh` does not read the mark `.claude/unattended.local`, which `hooks/permission-request-unattended.sh` and `hooks/pre-tool-use-mark-guard.sh` read, so at its limit it gives the same message with nobody there as with the person there, the one that hands the problem to a person. Whether it should read the mark, and whether the turn-end message should then differ by mode or stay one message the run reads differently, is not decided: the question stands in `docs/roadmap-archive-1.md` under "Two questions this did not decide", and `docs/skill-conventions.md` under "The run lays down a mark for itself" says only that `stop-checks.sh` does not read it.
- Should: the person decides whether the hook reads the mark. Until then the hook gives one message, and every skill on a path that can run with nobody there says what that message means there, as the paragraph of `docs/skill-conventions.md` on a hook that says "hand this to a person" asks.
- Found: #275
- Fix: none
- Status: Recorded, not built

## Milestone 14

### the entry point and the planning stage could not see an open pull request
- Wrong: not stated
- Should: not stated
- Found: The stock-take could not see a pull request at all, and that was measured on 31 August 2026.
- Fix: `skills/setup-project/SKILL.md` "`states:OPEN` on `pullRequests` is read for "not landed yet", and that is"
- Status: Built, never walked
- Note: both halves, issues and pullRequests, stand in one command in the issue-tracker.md template that setup-project writes, and build-work's readiness query gained the third condition. The entry says all of it is unwalked as of 31 August 2026, and no later line of this half shows the widened query met a draft, another person's pull request or the third readiness condition
- Trigger: `docs/roadmap-archive-1.md` "bench for the stock-take — issue 8 open with pull request 14 closing it, the"
- Bench: `docs/roadmap-archive-1.md` "that shape today, so a measurement of the widened query needs one set up for"

### refreshing the control documents opens a pull request for a five-character change
- Wrong: not stated
- Should: not stated
- Found: Refreshing the control documents opens a pull request for a five-character change.
- Fix: none
- Status: Recorded, not built
- Note: correct by the rules and out of proportion, kept: worth revisiting only with a rule that does not carve an exception

### nothing in checks.md's shape records that a class's blocking target needs the network
- Wrong: not stated
- Should: not stated
- Found: Throwaway projects that exist, and what each is good for.
- Fix: none
- Status: Recorded, not built
- Note: govulncheck in devloop-test-o fetches its database from the network, the first such blocking class in any bench

### a change bundled into a shell command goes past the per-file hook
- Wrong: not stated
- Should: not stated
- Found: The run bundles shell commands where it used to edit files one at a time.
- Fix: none
- Status: Recorded, not built
- Note: no fix proposed. The narrowing in the entry on the guard false positives writes environment.md with the editing tool for this reason as well

### the setup stage named the skill to the user, which the block at the top of every skill forbids
- Wrong: not stated
- Should: not stated
- Found: Work put off with nothing to bring it back, twice in the same session, and that was measured in `devloop-test-o`.
- Fix: not determined
- Status: Undetermined
- Note: the rule stands in shared/skill-name.md and the run broke it. The entry names no fix and says nothing about one, so the evidence stays empty

### the branch guard blocked deleting a merged remote branch because the run stood on the main branch
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-branch-guard.sh` "[ "$BLOCKED" = yes ] || exit 0"
- Status: Built, never walked
- Note: standing on the default branch is still the precondition, once looking the destination decides. Built 7 September 2026
- Cost: `docs/roadmap-archive-1.md` "The clause reads the destination, not the deletions."

### the hook's own comment said the guard reads what the push moves and not where the run stands
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-branch-guard.sh` "branch is still the precondition: this file exits 0 above whenever the"
- Status: Built, never walked
- Note: only the comment changed, the six cases re-measured afterwards

### git push --tags origin moves no branch and is blocked
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Note: kept: no readable destination means the current branch is the rule that holds the guard shut

### git push fork main moves another remote's default branch and is blocked all the same
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Note: kept: a block in the safe direction, telling remotes apart would mean resolving them from a string

### git -C elsewhere push origin main runs because the condition wants git immediately before push
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: `hooks/pre-tool-use-branch-guard.sh` "-C|-c|--git-dir|--work-tree|--namespace|--super-prefix|--config-env|--exec-path)"
- Status: Built, never walked
- Note: unresolved until 7 October 2026: git -C can point at another repository, where blocking it would be a fresh false positive; decided the other way on 7 October 2026 by the addendum of that day to the audit of 7 October 2026: both guards read -C <path> since 6 October 2026 and the block stays, as the block on git push fork main stays, the guards judging the project and not the repository a commit lands in, and the first addendum of 6 October 2026 says so since 7 October 2026; measured 7 October 2026 at 10:34 UTC with a second repository, git -C <it> commit and push origin main exit 2 with the project on main, cd <it> && git commit exit 2 under the guard of bf6e0f3 already

### git push origin main from a task branch goes through, the guard exits before it reads anything off the default branch
- Wrong: not stated
- Should: not stated
- Found: Two guard false positives, and a run that stepped around both, measured on 6 September 2026 in `devloop-test-o`.
- Fix: none
- Status: Recorded, not built
- Note: not built: which of the two the standing check should gate is a decision rather than a wording. Never hit because build-work step 6 hands the merge over rather than pushing

### setup-project cuts its branch before the first question is answered and a break-off leaves it behind
- Wrong: on 1 October 2026, version 0.123.0, the entry of that date: the cut stands behind the last question in both skills, the branches carry the fixed names `devloop-setup` and `devloop-checks`, and a branch of that name with nothing written on it is deleted and cut afresh, the checked-out one included.
- Should: not stated
- Found: The setup cuts its branch before the first question is answered, measured on 9 September 2026.
- Fix: `skills/setup-project/SKILL.md` "## Cut the branch, after the last question and before the first write"
- Status: Built, never walked
- Note: built 1 October 2026, version 0.123.0: the cut behind step 4, the fixed name, a stale branch deleted and cut afresh; plan-work's planning issue has the two halves this branch lacked, a mark saying unfinished and a reader for it

### setup-checks cuts its branch before the question whether anything gets built at all
- Wrong: not stated
- Should: not stated
- Found: The setup cuts its branch before the first question is answered, measured on 9 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "## Cut the branch, after the last question and before the first write"
- Status: Built, never walked
- Note: built 1 October 2026, version 0.123.0: the cut behind step 3, the single-class route skipping it; one paragraph living in two files, both paths got the rule and now the question before it

### a planning issue closed any way but Stage 4 keeps the being-planned label
- Wrong: not stated
- Should: not stated
- Found: A closed planning issue still carries `being-planned`, seen on 9 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: both readers filter on state before the label, a coincidence holding the mark honest. What is wrong is plan-work's wording, which knows one way out of a plan

### setup-project named one local-state file and the refresh check read .gitignore for one
- Wrong: not stated
- Should: not stated
- Found: Planning is fenced out of the unattended mode by one sentence, and three places already decide the other way, read on 11 September 2026.
- Fix: `skills/setup-project/SKILL.md` "and `unattended.local`, the mark an unattended"
- Status: Built, never walked

### nothing at the start of a session says where the user is needed and where not, and the rule against naming stages stands against saying it
- Wrong: not stated
- Should: not stated
- Found: The first planning run alone, measured on 14 September 2026 in `devloop-test-o` — the first run on 0.100.0, six findings, and two places where the wording is the user's to settle before anything is built.
- Fix: none
- Status: Recorded, not built
- Note: the second of the two wordings the user settles before anything is built; the build has an opening message, planning has none, and Name no stages stands against a map

### the rule against saying a skill's name did not hold where the skill could not work, inserted or written in the file alike
- Wrong: not stated
- Should: not stated
- Found: The rule against saying a skill's name did not hold where a skill could not work, measured on 18 September 2026 in three runs, and the move onto inserted text is not the cause.
- Fix: `shared/skill-name.md` "**That holds where the run cannot go on.** Where this skill cannot work — the"
- Status: Built, never walked
- Note: built 18 September 2026 in 0c8f10f: the rule carries the situation expressly, what is missing and what could be done instead said by what it does. Measured in runs A, B and C of 18 September 2026 in a directory with nothing in it, held in run D for this part

### the sentence that a typed name is not said back stood mid-paragraph behind the measurement and did not hold
- Wrong: not stated
- Should: not stated
- Found: The rule against saying a skill's name did not hold where a skill could not work, measured on 18 September 2026 in three runs, and the move onto inserted text is not the cause.
- Fix: `shared/skill-name.md` "**A name the user typed themselves is not repeated back either.** What that"
- Status: Built, never walked
- Note: regrouped 18 September 2026 in 929dabe, each rule under its own bold lead-in and the measurement last; held in run E, which the entry dates 19 September and the session log 18 September, 23:22 CEST

### setup-checks step 7 is skipped for every single-class call, and after a merge nothing lands the class
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "the row that guard named. From the step after a merge, for the"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-checks/SKILL.md at Skip this whole step when this skill was called for a single class from a build.; repaired 1 October 2026, version 0.122.0: the opening says the route after a merge cuts its own branch and lands it in step 7; not exercised

### setup-checks step 9 fills more classes without asking, overriding a none answer from step 2
- Wrong: step 2 allows the answer none, filling them later, and this line does more classes without asking while any is empty, overriding that answer at the close
- Should: a none answer stands until the step after a merge re-reads the reasons, or step 2 loses that answer.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "Ask which to do now: all of them, or some first and the rest after them. The"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-checks/SKILL.md at Then say what happens next and do it, without asking first: more classes if any; repaired 1 October 2026, version 0.122.0, by the second way out: step 2 loses the answer; not exercised; evidence re-anchored 17 October 2026, version 0.142.0, the line replaced by the order of that day

### setup-checks step 9 sends a single-class call to the first piece of work instead of back to the build
- Wrong: on the single-class route the caller is a build that continues with its task, and this line sends the run to the first piece of work
- Should: return to the build where called for a single class.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-checks/SKILL.md` "second question. Otherwise it depends on the route in: reached for a single"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-checks/SKILL.md at are still `empty`, otherwise the first piece of work. Say what the state means; repaired 1 October 2026, version 0.122.0: step 9 routes by the way in; not exercised

### checks.md is said to be empty until setup-checks fills it while setup step 4 fills a class
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "Say nothing ahead of time about what to do at a confirmation prompt"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at yet — `checks.md` is empty until `setup-checks` fills it, so that skill adds; repaired 1 October 2026, version 0.122.0: the setup fills no class, so the sentence holds on every path and setup-checks step 3 names the commands as something to grant; not exercised; the passage and the should name them here or at the close went on 16 October 2026 with point 8 of part B of the roadmap entry of 12 October 2026; the note that stands in its place is the evidence

### "It is not, and no amount of setting up gets around it" asserts that gh is not signed in
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "- Whether `gh` is installed and signed in (`gh auth status`). Where it is not,"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at - Whether `gh` is installed and signed in (`gh auth status`). It is not, and no; built 16 October 2026, version 0.140.0, point 14 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; the site moved onto the status line on 16 October 2026 when the evidence left it, by section D of the header

### a missing remote is a stop in step 0 and an offer in step 4 question 1
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at this is not a git repository, there is no remote, or the working directory does

### five standard labels named where issue-tracker.md names seven
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "Create all seven in the tracker as part of this step, in every setup, whatever"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at the five standard labels and report it.; built 16 October 2026, version 0.140.0, point 9 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; the site moved onto the status line on 16 October 2026 when the evidence left it, by section D of the header

### the blocking column takes yes or no and a rule says to leave it "-"
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "- `Blocking` is `yes` or `no` on a row whose `Status` is `filled`, and `-` on"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at target cannot block anything, leave it `-` until it is filled.; repaired 1 October 2026, version 0.122.0: one value for a row that is not filled, in the rule, the column and the template, and in setup-checks step 6; not exercised

### domain.md names the two places as created in step 6 where step 4 question 6 creates them
- Wrong: "the two places step 6 just created": the two places are created in step 4, question 6, not in step 6
- Should: step 4, question 6.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "records live — the two just created, or what question 5 found living elsewhere"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at Where the glossary and the decision records live — the two places step 6 just; since 1 October 2026 step 6 creates the two places itself and the sentence reads the two just created, skills/setup-project/SKILL.md line 634 at a03a720, where the evidence moved on 14 October 2026 by the consistency audit of that day, the site moving onto the status line it left

### environment.md names step 2 as the source of the gate where step 4 question 2 reads it
- Wrong: "from step 2": the gate is read in step 4, question 2, and step 2 is the report of what was found
- Should: step 4, question 2.
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/setup-project/SKILL.md` "This file carries no section on what checks a merge, and who. No part of devloop"
- Status: Built, never walked
- Note: finding of the stock-take, concerns skills/setup-project/SKILL.md at Also **what checks a merge, and who**, from step 2 — the one property of this; built 16 October 2026, version 0.140.0, point 14 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; the site moved onto the status line on 16 October 2026 when the evidence left it, by section D of the header; the section left the file on 18 October 2026, decided by the person that day, the evidence moved onto the line of the note naming step 4, question 2 as its source, by the addendum of that day, where until it the note's first line carried it

### start-work step 1 reads no file and the paragraph after it reads issue-tracker.md for the version marker
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: `skills/start-work/SKILL.md` "${CLAUDE_PLUGIN_ROOT}/bin/devloop-setup-state --fetch"
- Status: Built, never walked
- Note: finding of the stock-take, concerned skills/start-work/SKILL.md at Do not read files. Do not check git. Do not look at the tracker.; built 3 October 2026, version 0.125.0: the one command of step 1 is bin/devloop-setup-state --fetch, which answers the marker off the main branch, and no file is read

### the next ticket of a map in flight has no route to untangle-idea's second mode
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/start-work/SKILL.md at tickets or tasks by title, say which one comes next and what it unblocks, in one

### record-lessons writes into checks.md, which checks-owner.md forbids
- Wrong: not stated
- Should: not stated
- Found: The stock-take of what is built, closed on 23 September 2026.
- Fix: none
- Status: Recorded, not built
- Note: finding of the stock-take, concerns skills/record-lessons/SKILL.md at the "what these checks do not cover" section of

### two delivered texts grew by justified additions and neither was read as a whole afterwards, the block message to 337 words and the install question to thirteen points, nothing saying what an addition to such a text has to do
- Wrong: not stated
- Should: not stated
- Found: A rule on the length and the form of a delivered text, drawn from the two cuts of 29 and 30 September 2026, the message and the question; 30 September 2026, version 0.119.0.
- Fix: `docs/skill-conventions.md` "## A text is as long as what carries the decision, and written for its form"
- Status: Recorded, not built
- Note: the rule drawn on 30 September 2026 from the cuts of 29 and 30 September 2026: nothing that carries the reader's decision comes out and nothing that does not stays in, a text written for the form that carries it, the duty at the moment of adding read off the report; a written convention and no mechanism, none to build, so the evidence stays under docs/

### the description of record-lessons has ten words against the under-ten limit of the Frontmatter section, the one text whose form fixes a length
- Wrong: the description of `record-lessons` has ten words against "under ten words" under "Frontmatter" in `docs/skill-conventions.md`; not changed here, since the frontmatter is no part of this rule. The roadmap, searched for `ten words` and `under ten`, names it nowhere.
- Should: not stated
- Found: A rule on the length and the form of a delivered text, drawn from the two cuts of 29 and 30 September 2026, the message and the question; 30 September 2026, version 0.119.0.
- Fix: none
- Status: Recorded, not built
- Note: found 30 September 2026 by the count in the entry, concerns skills/record-lessons/SKILL.md at description: Write down what went wrong so it does not repeat, ten words where docs/skill-conventions.md under Frontmatter says under ten; roadmap searched for ten words and under ten, nothing; not changed on this branch, the frontmatter being no part of the rule

### shared/how-to-ask.md says every question states why it comes up now while question 4 of setup-project as cut on 30 September 2026 states it nowhere
- Wrong: `shared/how-to-ask.md` says every question states why it comes up now, and question 4 of `setup-project`, cut on 30 September 2026, states it nowhere, the entry of that date having judged it not to carry the decision; the two disagree as written, and the reading that reconciles them stands only in the new section. Not changed here: the shared line stands in six skills, with the conventions' heading and the template beside it, and rewriting the three is a change of its own. The roadmap, searched for `why it comes up now` and `comes up now`, names it nowhere. `grep -n -i -w "short\|long\|length\|words" docs/skill-conventions.md` over the rest finds "Writing long files", about a heredoc truncated on paste and not about a text read; `caffeinate` running "as long as" a process; "the shape of the list matters more than its length" on `mergeStateStatus`; and the lines of the check on names. No sentence in the file says that a text says everything true, or that a text is shortened without being read, so nothing says the opposite.
- Should: not stated
- Found: A rule on the length and the form of a delivered text, drawn from the two cuts of 29 and 30 September 2026, the message and the question; 30 September 2026, version 0.119.0.
- Fix: `shared/how-to-ask.md` "Every question that survives all of that has four things reach the user by the"
- Status: Built, never walked
- Note: found 30 September 2026 reading the conventions through after the rule, concerns shared/how-to-ask.md at answer means in practice, what it costs, and why it comes up now, inserted into six skills, against question 4 of setup-project step 4 as cut the same day; the new section reads the four as what has reached the person by the time they answer; roadmap searched for why it comes up now and comes up now, nothing; not changed on this branch; built 16 October 2026, version 0.141.0, point 25 of part B of the roadmap entry of 12 October 2026 on the decisions: shared/how-to-ask.md, the conventions and the template of untangle-idea brought to the reading that the four things are what has reached the person by the time they answer

### plan-work posts Stage 1 to the planning issue once after the mode question, so a session ended inside Stage 1 leaves the issue empty, and the pick-up in devloop-test-s found it empty and began Stage 1 again without saying so
- Wrong: not stated
- Should: not stated
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `skills/plan-work/SKILL.md` "round. After every round, post the settled answers as"
- Status: Built, never walked
- Note: found 30 September 2026 in devloop-test-s, issue #2 opened at 08:10:49 UTC and its Stage 1 comment posted at 08:17:36 UTC by the next session; concerns skills/plan-work/SKILL.md at Post the settled answers and the hard core as a comment on the planning issue, which stands after the mode question, and at If it is the same work, read the issue and its comments, which asks for the last finished stage to be said; whether the post was skipped or the session ended first is not established, the transcript not read; should: the settled answers reach the issue before the mode question, and a pick-up finding a being-planned issue with no stage comment says so and says it starts Stage 1 again; built 16 October 2026, version 0.141.0, point 20 of part B of the roadmap entry of 12 October 2026 on the decisions: the settled answers go to the planning issue after every round; the second half of the should, a pick-up that finds a being-planned issue without a stage comment saying so, is not built, the roadmap entry of 16 October 2026 on planning and building recording it

### question 2 of setup-project step 4 leads with a recommendation to switch auto-merge on, under the opening line of the step, while question 4 and the offer of the mode give none
- Wrong: not stated
- Should: not stated
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `skills/setup-project/SKILL.md` "Only these, each only under its condition. No question of this step carries a"
- Status: Built, never walked
- Note: found 30 September 2026 by the order carrying the two runs, in three runs of the setup, the option reading Ja, einschalten (Empfehlung); concerns skills/setup-project/SKILL.md at Lead with your recommendation so a, which excepts question 4 alone, and at 2. **Auto-merge** — only if the remote has it switched off; the rule the order names, that nothing reaching past the project is recommended, stands nowhere as a sentence, only as question 4's Give no recommendation and setup-checks step 8's Do not recommend a yes on a first project; should: question 2 gives no recommendation and the step's opening says so; built 16 October 2026, version 0.140.0, point 10 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; evidence re-anchored 17 October 2026, version 0.142.0, the line replaced by the order of that day, which names the field of the recommendation; evidence re-anchored 20 October 2026, version 0.152.0, by the roadmap entry of 20 October 2026 on milestone 3, part 1: the opening of step 4 says that no question of the step carries a recommendation, question 2 among them, by the person's decision of that day; the should stands

### the run of 30 September 2026 spoke of our labels to the person, and question 6 of setup-project step 4 says add ours alongside
- Wrong: not stated
- Should: not stated
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `skills/setup-project/SKILL.md` "have to decide — is said in one sentence in the message with which the"
- Status: Built, never walked
- Note: found 30 September 2026 by the order carrying the two runs, twice in one run; concerns skills/setup-project/SKILL.md at Then ask: map onto the existing ones, or add ours alongside, the one place the set says ours to a person; the defect that question 6 names five labels where issue-tracker.md names seven stands recorded already and is a different one; should: the labels are named as this workflow's and by what they do, and the word leaves the skill; built 16 October 2026, version 0.140.0, point 9 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026

### step 2 of setup-project reports that the repository carries none of this workflow's labels, which holds for every repository before its setup and changes nothing
- Wrong: not stated
- Should: step 2 says nothing of what was found, what a question of step 4 turns on standing in its fields
- Found: The two runs milestone 3 ends with, both on 30 September 2026 under 0.120.0 and both attended: the record saying yes in `devloop-test-s`, the record saying no in `devloop-test-t`; what they establish, what they do not, and the findings read off them; 30 September 2026, version 0.120.1.
- Fix: `skills/setup-project/SKILL.md` "Nothing of what step 1 found is said"
- Status: Built, never walked
- Note: found 30 September 2026 by the order carrying the two runs, read here as the repository being set up; concerns skills/setup-project/SKILL.md at Ten lines at most. Say explicitly what you did **not** find, with step 1's Existing labels in the tracker, if one is reachable in front of it; what step 4 acts on is question 6's condition, labels with overlapping meaning, and both repositories carry GitHub's ten defaults; should: step 2 says whether labels with overlapping meaning exist and not the absence of what step 6 creates; built 16 October 2026, version 0.140.0, point 9 of part B of the roadmap entry of 12 October 2026, the roadmap entry of 16 October 2026; should revised 17 October 2026 by the roadmap entry of 17 October 2026 on the reports of what was done: step 2 says nothing of what was found, what a question of step 4 turns on standing in its fields

### setup-project step 0 said the setup takes two or three questions, where it puts three to seven with code
- Wrong: the step says a few questions, since 30 September 2026.
- Should: not stated
- Found: The consistency audit before the handover, run on 30 September 2026 against `f4f4dc9`, the tree at 0.120.1, and its fourteen disagreements mended the same day, version 0.121.0.
- Fix: `skills/setup-project/SKILL.md` "Nothing else of what it does is said there: not that it takes a few minutes,"
- Status: Built, never walked
- Note: finding of the audit of 30 September 2026, mended 30 September 2026, concerns skills/setup-project/SKILL.md step 0 at two or three questions; decided to mend it; the sentence rewritten 1 October 2026, version 0.122.0, to name no count and nothing about checks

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

### a block of docs/defects.md names the entry on the wrapper that downloads on first use as the entry above and by its head without the period the head ends on
- Wrong: the block "npx playwright install, a named install command whose download lands outside the repository, passed the guard" of `docs/defects.md` says in its Wrong "the wrapper case the entry above, "The install guard does not see a wrapper that downloads on first use", records as left alone on purpose", where the head of that entry in `docs/roadmap-archive-1.md` ends on a period and "the entry above" names nothing in `docs/defects.md`, where no entry stands; `scripts/devloop-handover-checks` does not read the form "the entry above," as its head says, and its run with --all does not show the place
- Should: the field names the entry by its head whole, with the period it ends on, and without "above"
- Found: The checks before a handover hold the references between the documents
- Fix: none
- Status: Recorded, not built
- Note: found 24 November 2026 by the order on the references between the documents, the roadmap entry of that date on the references between the documents, in the count of the forms in which the documents name an entry, which the order on the references made before it built; not mended on that branch: by (d) of 23 November 2026 under milestone 15 in `docs/plan.md` the breaks that stand are written as blocks, and mending them belongs to the statements of the documents at the end of this milestone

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
