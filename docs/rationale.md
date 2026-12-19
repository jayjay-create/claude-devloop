# Reasons, cases and approved wordings of the loaded texts, and the approved wordings of the hooks' and the programs' texts to a user

This file holds the reasons for the rules of the texts devloop loads into a
session — every file under `skills/`, `shared/` and `output-styles/` — the cases
those rules stand on, and the wordings the person approved for texts a user
sees, word for word in the language they were approved in. It also holds the
approved wordings of the texts a hook under `hooks/` has the run give a user,
under the hook's file and without the reasons of its code, which stay in its
comments, and the approved wordings of the texts a program under `libexec/` gives a
user itself, under the program's file and without the reasons of its code as
well. It is read by whoever works on devloop and loaded into no session. The
files follow in the order of `.claude-plugin/plugin.json`, each skill's
`SKILL.md` before its other files, then `shared/`, then `output-styles/`, then
the hooks in the order of their file names, then the programs under `libexec/` in
the order of theirs; inside a file the points follow its headings as the file
writes them, and a file with no heading of its own, a hook or a program among
them, has its points directly under its path. What a point of a loaded text
carries and what it leaves out, `docs/skill-conventions.md` says in the
paragraph "The texts devloop loads carry no date and no history"; a point of a
hook says in its bold sentence when the run says the text, hands it over or has
the user type it, a point of a program when the program writes the text, and
each carries every approved wording with the situation it holds for and exactly
one reference, the entry after which the wording reads so, and for a new point
the pull request that brings it.

## `skills/start-work/SKILL.md`

### Step 1 — Look

- **Nothing is said before the refresh of an older setup.** The refresh says
  what changed where it lands, so a sentence before it tells the person nothing
  they decide or do. Entry "Where each text devloop owes the person stays, goes
  into a pull request, an issue or a file, or drops…".
### Step 2 — Orient them, if the status line says this project is not set up and the idea did not come with the command

- **Where nothing shows the language — nothing the user has written, no
  instructions file of theirs in the context, no language recorded for the
  project on the line at the session start, no document of the project counting,
  whoever wrote it —, the language is asked first, whatever the status line
  reads and whether or not the idea came with the command: one question in
  English, asked as text and naming no languages, alone in the message that ends
  the turn, saying that nothing in this folder shows which language they write
  in, which one to use, and that they can simply answer in it; a language the
  answer names holds, and where it names none, the one it is written in; an
  answer that shows neither is asked again, in the same form; the introduction
  and the question what to build, or step 3 where the idea came with the
  command, come in it in the next turn.** On the route of the one command the
  question of `setup-project` step 0 is never reached, since the answer on the
  idea comes before the setup begins, a short answer such as "Webshop" stands so
  in German, English and Dutch, and a setup answered through buttons writes
  nothing the language could show in, so without the question the run would
  guess; an idea that shows no language shows none, and the reason that a run
  with the idea in hand cannot follow a question on what to build meets a
  question on the idea alone. The question is text and names no languages since
  a widget would have to guess which to offer, and a named language holds
  whatever language the word naming it stands in, since a rule to answer in the
  language the user writes in would read "German" as English; why no document
  counts stands at the point on the record of the language under
  `skills/setup-project/SKILL.md`, `environment.md`. Case: where the user typed
  only the command in a project not set up, the text had the run write the
  introduction and ask what to build in a language nothing shows, entry "Six
  contradictions settled, the README says what the mark guard reads.". Approved
  wording of the question: "Nothing in this folder shows which language you
  write in. Which one should I use? You can simply answer in it."
- **The introduction covers where it ends up, one promise, nothing to remember,
  and that asking gets an explanation; in the run's own words, and closing on
  the fixed line.** A model paraphrases a fixed paragraph and covers a list of
  points; the closing line is a signature, which it transcribes. Approved
  wording, entry "The decisions of 12 October 2026: milestone 3 has not landed
  with the two closing runs and no run with Go follows…": „Am Ende steht Code,
  der gebaut, geprüft und gemerged ist. Den Rest führe ich. Merken musst du dir
  nichts, keine Befehle und keine Schritte. Und wenn du irgendwann wissen
  willst, was gerade passiert, frag einfach.“ / „devloop - from idea to built.“;
  without an idea given, the second sentence reads „Du bringst nur eine Idee
  mit, den Rest führe ich“, and at the end stands the question what is to be
  built; with an idea there is no introduction.
- **At `set up in part` without an idea, the question what they would like to
  build is asked without the introduction and ends the turn; the setup of step 4
  follows once the idea stands.** The question hangs on the idea not having come
  with the command, and not on the introduction, which stays only where nobody
  has been here; a run that reaches the setup and the planning with no idea in
  hand has nothing to plan. Case: the text put the question what to build only
  after the introduction, so that a setup in part with no idea reaches step 3
  unasked, entry "Six contradictions settled, the README says what the mark
  guard reads.".
- **When the idea comes with the command there is no introduction, no sentence
  on the idea as understood and no question; that the setup comes first stands
  in the setup's first question.** A run that has the idea cannot follow a line
  asking what to build. Case: the idea came with the command while step 2 said
  to ask what to build after the introduction, and the run wrote no introduction
  at all, entry "The first closing run of milestone 3, made on 11 October 2026
  in `devloop-test-w` under a record saying no…".
- **Before the in-flight query the start goes by the text inserted there, and an
  open issue the query lists that carries the line `install-tool:` is named as
  a loose issue carrying `raised-here` is.** The query is the first thing of the
  start that reads an open issue, so an issue whose tool stands now is closed
  before the step sees it; what closes it stands under
  `shared/install-issues-read.md`. Pull request #304.
- **Nothing of the in-flight report is said where the next turn ends only after
  a build or where the run goes alone, and with a map or spec in flight the next
  piece is started without a word there.** The room to name a different piece
  would reach the person only once that piece is built. Entry "Where each text
  devloop owes the person stays, goes into a pull request, an issue or a file,
  or drops…".
- **The in-flight report does not name a draft, a pull request somebody else
  opened, one that closes no issue, or how many there are past three or four; on
  a no to landing it does not say that the pull request stays open.** None of
  these is work of theirs waiting on a decision, and naming them spends the five
  lines on things they neither decide nor do. Entry "Where each text devloop
  owes the person stays, goes into a pull request, an issue or a file, or
  drops…".
- **The issue devloop files for a conflicted bring-back, labelled `needs-human`
  alone, is not from outside and is not named in the in-flight report.** The
  person meets it in the question on a change still set aside and in the last
  message of the run that filed it; by its missing `raised-here` alone it would
  pass for a suggestion from outside. Entry "The catch-up of 19 October 2026
  after the consistency audit of 18 October 2026…".
- **With nothing of devloop's own in flight, an open issue devloop did not write
  is offered through the widget, in the approved fields; on a yes the planning
  starts from it, on a no the open question what to build follows; an issue an
  app opened and keeps is offered like one a person wrote, at every such
  start.** Whoever writes an issue in the project works along and wants it taken
  up, and the offer leaves the decision with the person; whether devloop wrote
  the issue is all that counts, so Renovate's dashboard, which stays open, comes
  back at every start at which nothing runs, and whoever uses Renovate chose
  that. Case: two lines of the skill disagreed on a stray open issue, entry
  "Where the text devloop owes the person stands, decided by the person on 17
  October 2026…". Approved fields, word for word: "Where: the start, nothing of
  devloop's own in flight, and an open issue devloop did not write: one without
  raised-here, and not the issue devloop files for a change set aside, labelled
  needs-human alone. Header: a name for the subject, at most twelve characters.
  Question field: the issue by its title and who opened it; the question line,
  whether to take it up as the next piece of work. With several: the newest
  three, each by its title and who opened it, the question line which of them.
  Yes, one answer per issue where there are several: label "Take it up"; line:
  the planning starts from this issue. No: label "Something else"; line: the
  issue stays open as it is, and they say what they would like to build. No
  recommendation."
- **An open pull request of theirs waiting to land is offered, and the offer is
  a question and a stop; "something in flight means no question" holds for a map
  or a spec alone.** The merge is theirs to do and to decide. Case: the skill
  said that something in flight means no question and offered to land an open
  pull request, entry "Decided contradictions mended, the mark guard reads the
  mode's record.".
- **A ticket or task of a map or a spec in flight is named and started, with no
  offer to pick it up.** The room to object dropped at the places where the text
  would come only after the work. Case: the skill said not to ask at all with a
  map or a spec in flight and in the same case to rank, recommend and offer,
  entry "Decided contradictions mended, the mark guard reads the mode's
  record.".
### Step 4 — Set up, if it is not set up

- **Nothing is said before `setup-checks` is called; why the check setup comes
  now opens the message of that skill's step 2.** The reason belongs with the
  question it explains. Entry "Where each text devloop owes the person stays,
  goes into a pull request, an issue or a file, or drops…". The approved wording
  is quoted under `skills/setup-checks/SKILL.md`, at the point on the choice of
  the classes.
- **This step reads the state, not the way it was reached: any row `empty` while
  there is code calls the check setup, whatever other rows the table holds.**
  Every way to here gets the same answer, so neither a way nobody named nor a
  table with filled rows beside the empty ones is left waiting. Entry "The
  status of a check class takes four forms and a guard holds the table to
  them…".
### Step 5 — Build it

- **Loose `raised-here` issues go to `build-work`, not to `plan-work`.** An
  issue that already says what is wrong needs no spec around it, and planning
  would stand a fresh candidate beside it as an equal choice; an open issue
  devloop did not write that they said to take up at the offer of step 2 goes to
  `plan-work`, which starts from it as the planning issue. Case: on a bench with
  four loose `raised-here` issues the run put planning a fresh candidate to the
  user as an equal alternative, entry "The loose-issue rule was written by
  appending, and the sentences it competes with were left standing.".
- **That the run goes on alone under `--auto` is not said.** They typed the
  flag, and saying their own choice back tells them nothing. Entry "Where each
  text devloop owes the person stays, goes into a pull request, an issue or a
  file, or drops…".

## `skills/setup-project/SKILL.md`

### Refreshing an existing setup

- **A refresh cuts its branch after its last question and before its first
  write.** The steps a refresh skips are where the cut is written. Case: the
  first refresh did not cut and ran into the main-branch guard, commit "The
  refresh runs on a branch too (#18)", `60a7cec`.
- **A refresh writes the record of the language where none stands on the main
  branch, from the language it runs in, and puts the question on the language
  first where nothing shows it, in the form step 0 puts it; where the record
  stands it asks nothing and writes nothing over it.** The language belongs to
  the person who set the project up and does not change from session to session,
  and a project set up before the record existed meets the refresh at its next
  start, so the record comes in there, once; a question whose answer is stored
  is put where the answer is needed, wherever the stored answer is missing; the
  person's language changes with what they write, never with the record. Case: the setup of a project has recorded
  no language, so that a later session without an instructions file takes it
  from devloop's English documents, entry "The language asked first where
  nothing shows it, a named one holds.".
- **A record of the language whose value is no name of a language stands:
  nothing is asked, nothing is written over it, and the refresh says that the
  record cannot be read, with the program's cause, where nothing changed too.** A record that stands is
  never overwritten, and the program refuses such a value so that it does not
  reach the context of every session on the hook's line; the line then reads
  none, and `start-work` asks the language where nothing shows it, so the person
  meets the question until the record is mended. Case: the record's reader took
  any non-empty value as the language, so a record's value landed verbatim in
  the context line of every session, entry "No document counts for the language,
  the record's value a name of one.".
- **A refresh takes a section `## Install permission` or `## Dependency
  permission` out of `environment.md` and names it under what changed; a section
  `## Installed outside the project` stays.** Nothing reads either section, and
  a run that met one would take it for holding. Pull request #304.
- **A refresh reached from the entry point with nothing changed says nothing.**
  There is nothing for the person to decide or do. Entry "Where each text
  devloop owes the person stays, goes into a pull request, an issue or a file,
  or drops…".
### Step 0 — Get on with it, and put what is about to happen into the first question

- **Nothing is said before the setup's first question; what is about to happen
  stands in it, in one sentence by how the setup began, and nothing else of what
  it does.** Text before a tool call can land in a collapsed note, and why the
  questions come now is part of what the first question needs. Entry "Where each
  text devloop owes the person stays, goes into a pull request, an issue or a
  file, or drops…". Approved wordings: at a first setup that begins with an idea
  in hand „Bevor ich mit deiner Idee anfange, richte ich das Projekt ein.“;
  where the person typed the setup themselves „Ich richte dieses Projekt ein.“
- **Nothing is said ahead of time about what to do at a confirmation prompt.**
  Before any can come nothing can be decided, and by the time one comes what was
  said is forgotten; the decision falls in Claude Code's own prompt, and in auto
  mode no prompt comes at all. Entry "The decisions of 12 October 2026:
  milestone 3 has not landed with the two closing runs and no run with Go
  follows…".
- **The user's language is taken from what is in front of the run where they
  typed nothing but the command, and asked only where their instructions file
  does not show it, no document of the project counting, whoever wrote it:
  first, as one question in English, asked as text and naming no languages,
  before anything of the setup begins, saying that nothing in this folder shows
  which language they write in, which one to use, and that they can simply
  answer in it; a language the answer names holds, and where it names none, the
  one it is written in; an answer that shows neither is asked again, in the same
  form; step 6 writes the language the setup ran in into `environment.md`.** A
  slash command is no language signal, at a first setup no record of the
  language stands, and a first setup that runs in the wrong language is the
  first thing a new user meets; step 4 asks about neither language nor tone, the
  one question on the language being step 0's. Why the question has this form,
  and its approved wording, stand at the point on the language asked first under
  `skills/start-work/SKILL.md`, Step 2, and why no document counts at the point
  on the record of the language under `environment.md`. Case: step 0 asked the
  language first in English where step 4 said never to ask about the user's
  language, entry "Six contradictions settled, the README says what the mark
  guard reads.".
### Step 1 — Explore, change nothing

- **`gh` not signed in: the run says how they sign in, step by step, the sign-in
  in the terminal form B names for the situation, a second terminal window under
  `terminal` alone.** The sign-in asks, and its questions go only to the
  terminal it runs in; which terminal the first step names follows the
  situation, as the point on form B under `shared/skill-name.md` has it. Case:
  the step named `gh auth login` and stopped, entry "Handovers say where the
  command is typed, sign-in and identity in steps.". Approved wording, its first
  step as it reads under `terminal`: „Für die Arbeit mit GitHub braucht devloop
  dein GitHub-Konto, und auf diesem Rechner ist es noch nicht angemeldet. Hast
  du noch kein Konto, legst du es zuerst auf github.com an. So meldest du dich
  an:“, then „1. Öffne ein zweites Terminalfenster, nicht das, in dem Claude
  Code läuft. Die Anmeldung stellt dir Fragen, und die gehen nur dort.“ — „2.
  Gib dort ein: `gh auth login --web --git-protocol https`“ — „3. Folge den
  Anweisungen im Terminal und im Browser.“ — „4. Sag mir hier Bescheid, sobald
  das erledigt ist. Dann richte ich das Projekt ein.“
- **`gh` not installed: the run reads GitHub's guide for the system and hands
  the command over as it stands there, in the form and at the place the
  situation has, backed, the backing said in the skill's own words.** A command
  the run does not know for certain is read at the maker, not guessed and not
  left out. The forms, their places and
  their signs are those of the points on form A and on form B under
  `shared/skill-name.md`. Case: the step referred the person to `cli.github.com`
  instead of reading the command there, entry "Handovers say where the command
  is typed, sign-in and identity in steps.". Approved wordings: on a Mac with
  Homebrew, where the command asks nothing, form A, which holds under `terminal`
  and under `desktop`, „Für die Arbeit mit GitHub braucht devloop das Programm
  `gh` von GitHub, und auf diesem Rechner ist es noch nicht installiert. Gib den
  Befehl dafür hier in Claude Code ein, mit `!` davor:“ — „`! brew install gh`“
  — „Geprüft mit `brew info gh`: Homebrew bietet gh 2.96.0 an, es landet in
  `/opt/homebrew/bin`.“ — „Sobald er durchgelaufen ist, prüfe ich, dass `gh` da
  ist, und sage dir, wie du dich bei GitHub anmeldest.“, under `terminal` with
  „Gib gleich nach dem Befehl „fertig“ ein.“ directly before that last sentence,
  and under `panel` and `unknown` the same command in form B, typed in the
  terminal the rule names, without the `!`; under Debian or Ubuntu, form B, the
  place as it reads under `terminal`, „Für die Arbeit mit GitHub braucht devloop
  das Programm `gh` von GitHub, und auf diesem Rechner ist es noch nicht
  installiert. Der Befehl dafür fragt nach deinem Passwort, darum gib ihn in
  einem zweiten Terminalfenster ein, nicht in dem, in dem Claude Code läuft:“ —
  the block of the page — „Geprüft an cli.github.com: Das ist die Anleitung von
  GitHub für Debian und Ubuntu.“ — „Sag mir hier Bescheid, sobald er
  durchgelaufen ist. Dann prüfe ich, dass `gh` da ist, und sage dir, wie du dich
  bei GitHub anmeldest.“; where the page gives nothing: „Für die Arbeit mit
  GitHub braucht devloop das Programm `gh` von GitHub, und auf diesem Rechner
  ist es noch nicht installiert. Installiere es, wie cli.github.com es für dein
  System beschreibt, und sag mir hier Bescheid, sobald das erledigt ist. Dann
  sage ich dir, wie du dich bei GitHub anmeldest.“ Under `windows` the command
  goes in form B in Git Bash whatever it asks.
- **After the signal the run reads whether `gh` is there, with `command -v gh`
  and `gh --version`, and hands over again where it is not; the command is the
  person's, and a command with `sudo` always.** At that point no plan and no
  proposal carries a yes that would cover an install. Pull request #304.
- **The setup does not read the tracker's labels.** This workflow creates its
  seven in every setup and reads only its own. Entry "The decisions of 12
  October 2026: milestone 3 has not landed with the two closing runs and no run
  with Go follows…".
### Step 2 — Nothing of what you found is said

- **Nothing of what step 1 found is said.** It decides nothing and is no result.
  Entry "Where each text devloop owes the person stays, goes into a pull
  request, an issue or a file, or drops…".
### Step 4 — Questions

- **No question of the setup's step 4 carries a recommendation; what the run
  read for question 3 stands before it as what was found.** None decides about
  the product being built. Entry "Milestone 3, part 1, the install question,
  built as the person decided on 20 October 2026…".
- **What carries the decision stands in the widget's fields within the output
  style's bound, and nothing stands in the message before the widget.** What
  does not fit arrives cut, a paragraph above the options does not get read, and
  text before the call can land in a collapsed note. Case: at the first asking
  of the install question its points arrived cut to their field, entry "The
  install question put through the harness's choice widget on its first
  asking…".
- **A ruleset's binding is read off `current_user_can_bypass`, never
  `bypass_actors`, and the value is named nowhere; neither ruleset reading needs
  admin.** `bypass_actors` can read `null` and would be taken for nobody; a
  protection written down goes stale. Case: on a ruleset that answered
  everything else `bypass_actors` read `null`, entry "Not everything is
  exercised yet.".
- **A gate binds where a side answered with a gate that binds, whatever the
  other did; a binding that could not be determined is neither said nor written
  into `environment.md`.** A ruleset that binds with the classic query
  unanswered, as for an account without admin rights, is a binding gate. Entry
  "Binding side decides in the setup skills, run-workflow tested on GitHub.".
- **The auto-merge question is put only where a gate stands already.** Without a
  gate GitHub accepts no auto-merge, so every merge goes to the person whatever
  they answered. Entry "Part B of the decisions of 12 October 2026 at the setup,
  points 7 to 19…". Approved wording: the question „Auto-Merge ist
  ausgeschaltet. Soll ich es einschalten?“; the first answer „Ja, einschalten“
  with the line „GitHub mergt dann selbst, sobald alle Pflichtprüfungen grün
  sind.“; the second answer „Nein, aus lassen“ with the line „Jeden Merge machst
  du von Hand.“; where the protection requires a review by another person
  instead of a check, the yes line names that review.
- **Auto-merge is switched on with `-F` and read back.** The answer of the PATCH
  is not the state; `-F` sends a typed value where `-f` sends a string. Case: a
  PATCH sent to switch auto-merge on in a private repository of an organization
  on the plan Free answered `false` with exit 0, entry "The open findings on the
  install guard, eight, measured on this machine…".
- **Of the gate only the one case sentence of the merge handover is said, and
  none of it goes into a file.** What the person needs in each case the handover
  tells them. Entry "The merge handover: every text a run reads at it held to
  it, three places made to follow it…".
### Step 5 — The task runner and its fixed targets

- **The hook on permission prompts holds the mark's third line against the
  prompt's session.** A mark a broken-off session left standing touches no later
  session with a person in it. Entry "The behaviour with nobody there: a
  refusal, a command that does not finish inside its call…".
### Step 6 — The five files under `docs/agents/`

- **The version marker is written at a first setup and at a refresh alike.** A
  project set up without it reads `none` at its next start and is refreshed for
  it. Case: no place ordered a first setup to write the marker: the paragraph on
  it stood under "Refreshing an existing setup", and steps 5 to 9 named it
  nowhere, entry "A program answers how far the setup of a project has got,
  `bin/devloop-setup-state`…".
### `issue-tracker.md`

- **That seven labels were created, with `needs-human` named as the example, is
  said in one sentence in the message that ends the setup's turn, before the
  merge handover.** Something created that the person did not initiate is said,
  at the end of the turn. Case: the sentence was said in neither of two runs,
  entry "The two runs of 16 October 2026 in `devloop-test-x` and
  `devloop-test-y` under the installed 0.141.0…". Approved wording: „Im Tracker
  habe ich sieben Labels angelegt, mit denen der Stand der Arbeit markiert wird,
  zum Beispiel `needs-human`, wenn du entscheiden musst.“
- **The issue of a conflicted bring-back carries no `raised-here` and is not
  from outside.** It is labelled `needs-human` alone so that no build takes it
  up as work; the skill does not name the text on the mark's deletion for it,
  which it does not insert. Case: an audit found the issue of a conflicted
  bring-back read as from outside, entry "The consistency audit of 18 October
  2026 before the handover…".
- **What the in-flight query's fields return and what each is read for, written
  into the project's `docs/agents/issue-tracker.md`.** The query asks issues and
  pull requests apart, and each field answers one thing the start reads: whether
  a pull request is a draft, whether the account opened it, what it closes. The
  issue half carries `author{login}`, the `by:` column, so that the start can
  name who opened an issue devloop did not write where it offers it; it does not
  tell devloop's issues from others, since devloop writes as the account this
  runs as, and what tells them apart is what each is: a finding by
  `raised-here`, a map by `untangle:map`, a spec by its children, the tickets
  and tasks under them by their parent, an unfinished planning by
  `being-planned`, the issue of a change set aside by `needs-human` alone. Case:
  read over the REST endpoint, pull requests came back among the open issues,
  entry "The stock-take could not see a pull request at all, and that was
  measured on 31 August 2026.".
### `environment.md`

- **The language the setup ran in with the person stands in `environment.md` as
  a section of its own, `## Language`, one key and one value per line, the
  English name of the language under `language:` and the date under
  `language-recorded:`, written in step 6 at a first setup and by the refresh
  where none stands on the main branch; every later session takes it from there
  where nothing the person has written and no instructions file of theirs shows
  the language, through the line the session-start hook gives the run, read by
  `libexec/devloop-record --language` off the main branch as last fetched;
  the value is the English name in ASCII letters, spaces and hyphens, a letter
  first, at most 40 characters, and the program refuses any other value with a
  cause of its own, the line then reading none with that cause.** Every file
  devloop writes in the project is English, `shared/project-language.md`,
  decision records, notes, tests and configuration files among them, and it
  marks none of them but the five under `docs/agents/`, so a run cannot tell its
  documents from the person's and no document of the project is a sign of the
  person's language; the language belongs to the person who set the project up
  and does not change from session to session, so a question in every session
  would be the error the question on the language prevents, in another form. The
  record is read through the one program and
  the hook, so that the run has the language before its first word and no skill
  reads a file for it, and it is no permission, so no guard reads it; the value
  is held to a name since the line lands in the context of every session, where
  any other value would reach every session as the language, to ASCII since a
  script reads the start of each line, and to 40 characters since that holds
  every multi-word English name of a language and bounds the line, and the cause
  does not quote the value, since the hook's line would carry it into the
  context otherwise. Case: the language the setup ran in is recorded nowhere, so
  that a later session without an instructions file takes it from devloop's
  English documents, entry "The language asked first where nothing shows it, a
  named one holds.".
- **`environment.md` carries no section on what checks a merge, and who.** No
  part of devloop read it, and a protection written down goes stale at its next
  change; every place that needs it reads it off the platform. Case: the section
  was written from question 2 of step 4 and read by no part of devloop, entry
  "The merge handover: every text a run reads at it held to it, three places
  made to follow it…".
### Step 8 — Land the setup on the main branch

- **Once the merge is proven, fetch, fast-forward and switch before anything
  follows.** The check setup that follows cuts its branch from there, and a
  branch a squash merge left standing keeps a commit of its own, so that a cut
  under its name would switch back to it. Entry "The check classes get one
  owner: `setup-project` fills none and calls `setup-checks` in every project
  with code…".
- **`allow_auto_merge` answers only whether auto-merge is switched off, and that
  is the refusal case only where a gate stands.** It reads true with a required
  check and without one alike. Case: in a repository with a required check and
  in one without, the field read true alike, entry "Not everything is exercised
  yet.".
- **The program arms in the pass that reads `BLOCKED`.** A reading in one call
  and the arming in the next leave room for the state to move. Case: the state
  was read in one call and armed in the next, and GitHub refused it as past its
  gate, entry "The two runs of 16 October 2026 in `devloop-test-x` and
  `devloop-test-y` under the installed 0.141.0…".
- **The head commit's `statusCheckRollup` tells a check not yet started from one
  completed; `UNKNOWN` is read once more and `BEHIND` answered by a rebase.** A
  mergeable state right after a push means that every check ran or that none has
  started, and the state cannot say which; `UNKNOWN` is a computation not yet
  done, and `BEHIND` a branch that trails its base. Case: on a pull request
  seven days old the first reading was `UNKNOWN` and the second `BEHIND`, entry
  "Not everything is exercised yet.".
- **With a gate and auto-merge off, `past its gate:` is the first case too; the
  gate is read off the program's `gate:` lines or asked here, not off step 4's
  reading.** Step 4's reading can be a turn old. Entry "The merge handover:
  every text a run reads at it held to it, three places made to follow it…".

## `skills/setup-checks/SKILL.md`

### Build out the check suite

- **A class filled without the proposal of step 2, on the route for a single
  class, gets the tool it needs as the rule on installs says, without a
  question.** No proposal is put on that route that a yes could cover, and the
  opening has the run ask before anything that reaches beyond the repository;
  why the run installs all the same stands at the first point under
  `shared/install-tool.md`. Pull request #304.

### With nobody there

- **With nobody there, a `secrets` check that cannot be set up ends the task and
  not the run.** In doubt a run with nobody there is not to be blocked: security
  matters, but not endangering the production run matters a little more, the
  person's principle. Entry "The open findings on the install guard, eight,
  measured on this machine…". Approved wording, its first sentences: „Die
  Prüfung, ob versehentlich Zugangsdaten committet wurden, lässt sich ohne dich
  nicht einrichten. <in einfachen Worten, was im Weg ist> Diese Prüfung schalte
  ich nie von mir aus ab, deshalb schreibe ich ein Issue mit dem Grund und mache
  mit den anderen Aufgaben weiter.“; its end
  follows the situation, as the points on form A and on form B under
  `shared/skill-name.md` have it, and carries neither the sentence on „fertig“
  nor the request to say here, nobody being there; under form A: „So
  installierst du das Werkzeug selbst, hier in Claude Code:“ — „1. `! brew
  install gitleaks`“ — „2. `/devloop:start-work`“ — „Dann schließe ich das
  Issue, richte die Prüfung ein und mache mit der Aufgabe weiter. Der Befehl
  steht auch im Issue.“; under form B, the first step as it reads under
  `terminal`, elsewhere with the place form B names for the situation and with
  the reason only where the command asks: „So installierst du das Werkzeug
  selbst:“ — „1. Öffne ein zweites Terminalfenster, nicht das, in dem Claude
  Code läuft, denn der Befehl fragt nach deinem Passwort.“ — „2. Gib dort ein:
  `sudo apt install gitleaks`“ — „3. Gib hier in Claude Code
  `/devloop:start-work` ein.“ — „Dann schließe ich das Issue, richte die Prüfung
  ein und mache mit der Aufgabe weiter. Der Befehl steht auch im Issue.“ In
  doubt whether the command asks, the reason reads as the point on form B under
  `shared/skill-name.md` has it.
- **A refusal of anything else here goes as a refusal in a build goes: it ends
  the task where something is missing without the call, the red proof of a
  class counting as such, and where nothing is the work goes on and the pull
  request names it.** The skill is reached with nobody there on a task's branch
  alone, and a class whose red nobody has seen is not proven. The reason for
  the question stands at the point on the first question after a refusal under
  `skills/build-work/SKILL.md`. Pull request #305.
### Step 1 — Read the current state

- **A row in none of the four status forms is decided again, its old text read
  as a hint, and a row whose text does not say whose decision it was is put to
  the person.** One shape, `skipped: <reason>`, for both kinds of skip let a run
  rewrite a reason and take away what the later reading looked for. Case: a run
  rewrote the `dependencies` reason from a state with its expiry to a permanent
  one naming an issue, entry "The two runs of milestone 3 on 3 and 4 October
  2026 under 0.126.0, both with the person there…". Approved wording of the
  question to the person: header "Prüfung"; question "Die Prüfung <Prüfung in
  Worten> ist abgeschaltet. In der Tabelle steht als Grund: ‚<alter Text>'. Hast
  du das so entschieden?", as in "Die Prüfung, ob mehrere Teile richtig
  zusammenarbeiten, ist abgeschaltet. In der Tabelle steht als Grund: ‚not
  needed for now'. Hast du das so entschieden?"; first answer, label "Ja, meine
  Entscheidung", line "Sie bleibt aus, bis du es änderst."; second answer, label
  "Nein, nicht von mir", line "Dann richte ich sie ein, außer es gibt in diesem
  Projekt nichts für sie zu prüfen."
### Step 2 — Propose, in plain words

- **The choice of the classes is put as text, with the proposal before it in the
  same message; called whole for classes still `empty`, the message opens with
  why it comes now.** A text a decision needs that does not fit the widget is
  not cut to fit, and why a question comes now stands where it is put. Entry
  "Where each text devloop owes the person stays, goes into a pull request, an
  issue or a file, or drops…". Approved wordings: at a start, „Das Projekt ist
  eingerichtet, aber noch nicht alle Prüfungen sind entschieden. Das kommt
  zuerst.“; after a merge, „Die Arbeit ist gemergt, aber noch nicht alle
  Prüfungen sind entschieden. Das kommt zuerst.“ That the caller says nothing
  before calling is the callers' rule, under `skills/start-work/SKILL.md` and
  `skills/build-work/SKILL.md`.
- **A row left `empty` is asked about again at the start of a session; a
  `skipped (user)` row is read before a task's release and never after a
  merge.** The start catches a session that ended after a merge before the table
  was read; a reading after a merge ran with nobody there and reached a step
  that presupposes a person. Entry "The status of a check class takes four forms
  and a guard holds the table to them…".
- **The proposal names for each check its tool and where it lands: the project's
  packages, or, where it is missing on the machine, the command that installs it
  and what that install brings along of runtimes; where the rule on installs
  leaves the command to them, that they get it and why; their yes to a check is
  their yes to its tool, and where they want the check and not the tool the run
  proposes another, the class going `skipped (user)` where none is left.** What
  reaches beyond the repository is named before their yes, so that the yes
  covers it, and nothing is promised that the rule then hands back to them; why
  the run then installs without a question stands at the first point under
  `shared/install-tool.md`. Pull request #304. Approved wordings: „Ich schlage
  für dein Projekt diese Prüfungen vor:“ — „**Formatierung:** `prettier` sorgt
  dafür, dass der Code überall gleich aussieht. Ich nehme es in die Pakete
  deines Projekts auf.“ — „**Zugangsdaten:** `gitleaks` durchsucht den Code und
  die Git-Historie nach Passwörtern und Schlüsseln, die versehentlich
  eingecheckt wurden. Es fehlt auf deinem Rechner, deshalb würde ich es mit
  `brew install gitleaks` installieren.“ — „**Codeanalyse:** `pmd` findet
  typische Programmierfehler. Beim ersten Mal wird es in deinem Code vermutlich
  viel finden, deshalb dauert das Einrichten länger. Es fehlt noch auf deinem
  Rechner. Wenn ich es mit `brew install pmd` installiere, kommt Java mit.“ —
  „Soll ich alle einrichten oder erst einmal nur einige?“; where the command
  needs their password: „**Zugangsdaten:** `gitleaks` durchsucht den Code und
  die Git-Historie nach Passwörtern und Schlüsseln, die versehentlich
  eingecheckt wurden. Es fehlt auf deinem Rechner, und die Installation braucht
  dein Passwort. Deshalb gebe ich dir dafür den Befehl: `sudo apt install
  gitleaks`.“
- **How long a check takes to set up is said only where it can change their
  answer: where much code stands already in which it will presumably find
  much.** A word on the effort at every check says neither whose effort it is
  nor what follows from it, the work being devloop's. Pull request #304.
- **Everything a class adds stands in the pull request that switches it on,
  beside its red proof: a tool in the project's packages, a tool on the machine,
  a test case, a target.** Pull request #304.
### Step 3 — Prefer tools that live inside the project

- **The check commands are not named to the person as something to grant.** At
  the moment they read it they could decide nothing, and later it was forgotten;
  the decision falls in Claude Code's own prompt, and in auto mode no prompt
  comes. Entry "The decisions of 12 October 2026: milestone 3 has not landed
  with the two closing runs and no run with Go follows…".
- **Step 3 decides per class, for the proposal of step 2, which tool and where
  it lands, and writes and installs nothing; the answer to the proposal is the
  last before the cut of `devloop-checks`, not the last of the skill: step 8
  asks again, on a branch of its own.** Step 8 puts the question on the mode and
  cuts `devloop-unattended` for what it writes. Case: the skill called the
  questions of step 3 the last questions of the skill where step 8 asks more,
  entry "Decided contradictions mended, the mark guard reads the mode's
  record.".

### Step 4 — Put each class in place: its tool, its target, its findings in stages

- **What a class needs stands first: a tool inside the project goes into its
  manifest, a tool outside it is installed as the rule on installs says, and the
  class counts as `filled` only once the tool answers.** The reasons stand at
  the points under `shared/install-tool.md`. Pull request #304.
- **With nobody there, a target run that does not finish inside its ten minutes
  ends the task, not the run.** A run that does not finish inside its call is
  not answered, and nobody is there to decide on it, so the task gets an issue
  and the run takes the next. Entry "The behaviour with nobody there: a refusal,
  a command that does not finish inside its call…".
### Step 5 — Every target renders a verdict and changes nothing

- **The break of the secrets class stays out of the index, read afterwards with
  `git status --short` and `git ls-files --stage`.** A value that looks like a
  real key, once in the index, is one commit away from the history. Case: a `git
  reset` failed without saying so and left the file in the index as
  intent-to-add, entry "The two runs of milestone 3 on 3 and 4 October 2026
  under 0.126.0, both with the person there…".
### Step 6 — Record it

- **"What these checks do not cover" is rewritten from the table just written,
  not added to.** Lines from an earlier pass describe an earlier table. Case: a
  repository that had no code still said so after four classes had been filled,
  commit "Hold one voice, and say where this ends up (#86)", `206a501`.
### Step 7 — Land the check suite on the main branch

- **Step 7 is skipped for a single class from any of the three callers the
  opening names, the caller's branch being the caller's to land.** The caller
  commits on its own branch after the call, `shared/checks-owner.md`, and a rule
  holds only on the path it is written on. Case: the skill skipped step 7 for
  the four single-class callers at its opening and for a single class from a
  build alone at step 7, entry "Decided contradictions mended, the mark guard
  reads the mode's record.".
- **The check suite lands on the main branch before anything else happens.**
  Everything after it reads `checks.md` from the main branch, the next task cuts
  its branch from there, and a suite left unmerged would rest on a run
  improvising the merge on its own. Case: runs improvised the merge, and the
  offer of the unattended mode wanted the workflow file green on the main branch
  while the targets it would run stood on the unmerged branch, commit "Land the
  check suite before offering the unattended mode (#77)", `8f2f09f`.
- **The arming program reads the state and arms in one call, in the pass that
  reads `BLOCKED`; a required check not yet started is read off the rollup;
  `UNKNOWN` is read once more and `BEHIND` answered by a rebase.** The state
  moves within seconds of a push, and a reading in one call with the arming in
  the next leaves room for it to move. Case: the state was read in one call and
  armed in the next, 25 seconds later, and GitHub refused it as past its gate,
  entry "The two runs of 16 October 2026 in `devloop-test-x` and
  `devloop-test-y` under the installed 0.141.0…".
- **`allow_auto_merge` cannot tell "no gate" from "past the gate"; without a
  gate the case is the second whatever the field reads; with a gate and
  auto-merge off, `past its gate:` is the first case; where the program printed
  no `gate:` line, the run asks both queries.** The field reads true with a
  required check and without one alike, and at a first setup it reads false,
  since the setup asks about auto-merge only where a gate stands. Case: in a
  repository with a required check and in one without, the field read true
  alike, entry "Not everything is exercised yet.".
- **Step 8 follows the proven merge of step 7, whatever the handover said.** The
  proven merge is what step 8 waited for, and nothing else decides it;
  auto-merge being off, a main branch without a gate and a record that does not
  say yes are what step 8 itself reads. Case: a run went from the proven merge
  of step 7 to planning, its handover having said before the merge that the mode
  stays off and that `--auto` sets it up later, entry "The first closing run of
  milestone 3, made on 11 October 2026 in `devloop-test-w` under a record saying
  no…".
### Step 8 — Offer the unattended mode

- **Protection the account can step over counts as missing and is not mentioned;
  the binding is read as start condition 2 of `build-work` and
  `libexec/devloop-start-conditions` read it; a gate that binds does not skip the
  question while a record does not say yes or auto-merge is off.** The yes of
  the question says whether a protection is added; one reading keeps step 8 from
  finding the mode not set up where the program finds condition 2 holding; the
  mode needs all three things. Case: with a gate standing and binding the step
  said the mode is available and skipped the rest, the question with it, entry
  "The status of a check class takes four forms and a guard holds the table to
  them…".
- **Where GitHub offers no protection, the run says so instead of asking, names
  the two ways out and goes on with them; that is read off the answer of
  `rules/branches/<main branch>`, not off its status alone, and it is the one
  exception to the question being put where the three things do not all hold.** A
  403 also comes from a GitHub CLI locked out of an organization, so the status
  alone does not say it. At this reading no answer of theirs is given and
  nothing is written; the record that says no with the platform's refusal as its
  reason is written only for a yes of theirs that has landed and a protection
  refused once it is set. Case: on a private repository of an organization on
  the plan Free the query answered with HTTP 403 and GitHub's message that the
  feature needs an upgrade or a public repository, entry "The open findings on
  the install guard, eight, measured on this machine…". Approved wording: „Der
  Lauf ohne dich geht in diesem Projekt nicht, weil GitHub für dieses Repository
  keinen Schutz des Hauptzweigs anbietet. Du hast zwei Möglichkeiten: Du machst
  das Repository öffentlich, oder es bleibt privat und du nimmst <GitHub Pro /
  GitHub Team>. Mit dir zusammen läuft alles weiter wie bisher.“, the plan read
  off `gh api repos/OWNER/REPO -q .owner.type`.
- **Nothing stands before the call of the mode question; what no field carries
  is not said.** Text before the call can land in a collapsed note. Case: in two
  runs the five parts before the question stood in progress updates, and the
  person saw "· summary", entry "The two runs of 16 October 2026 in
  `devloop-test-x` and `devloop-test-y` under the installed 0.141.0…".
- **The mode question, field by field, and what it leaves out.** The cost line
  stands only where the repository is not public or its visibility could not be
  read, since on a public repository the check runs on GitHub's standard
  machines free of charge and on a private one it counts against the account's
  free minutes; the awake line names the conditions under which `caffeinate`
  keeps a Mac awake, and not what does not suffice, no command being backed yet
  on other systems; and the labels carry what a yes and a no mean. The fields
  fit the widget where the visibility answered, thirteen lines at 80 columns on
  macOS with a private repository; where the command and the message of a
  visibility that did not answer stand in the field as well, they may pass the
  bound of fourteen, and the question then goes as text. Left out are the steps
  of a task, the issue for a task that does not go green, a failed merge ending
  the run, that the run does not start again by itself, that the review costs
  more without them, that the run stands still until they write, how
  `caffeinate` is ended, that the run takes up its own issues, that there is no
  ceiling on tasks, that the result reads as the diff from the starting commit,
  how the run ends and how a standstill is seen, and a word against a yes on a
  first project. Case: a run wrote a bare yes and no as the labels, entry "The
  two runs of 19 October 2026 in `devloop-test-z` and `devloop-test-y` under the
  installed 0.148.0…". Approved wording: header „Ohne dich“; „Ohne dich baut
  devloop die geplanten Aufgaben nacheinander; GitHub mergt jede, sobald die
  Prüfungen grün sind. Das Ergebnis siehst du erst am Ende.“ — „Die Prüfungen
  verbrauchen Minuten aus deinem Kontingent auf GitHub.“ — „Solange devloop
  arbeitet, muss der Rechner wach bleiben.“; the question line „Darf devloop in
  diesem Projekt ohne dich arbeiten?“; yes, label „Ja, ohne mich erlauben“,
  description „devloop richtet auf GitHub eine Prüfung ein und schützt den
  Hauptzweig, auch gegen deine eigenen direkten Pushes. Ein Lauf arbeitet dann,
  solange dieses Fenster offen ist.“, the first sentence gone where the
  protection stands and binds; no, label „Nein, alles mit mir“. The macOS line:
  „Auf dem Mac hält ihn `caffeinate` wach, solange es in einem eigenen Terminal
  läuft und der Laptop aufgeklappt bleibt.“ The no's description: „Alles bleibt
  wie jetzt. Mit `/devloop:start-work --auto` kannst du es später einrichten.“
- **On a yes the record and, where the gate is missing, the workflow file land
  together in one pull request, and the gate follows; the mode section and the
  workflow file are written with the editing tool.** One merge is owed and not
  two, and a file whose content is text about commands is written with the
  editing tool, as the point under `shared/editing-tool.md` has it. Case: a run
  landed the workflow file in a pull request of its own and wrote
  `environment.md` from the shell twice in this step, entry "The second closing
  run of milestone 3, made on 11 October 2026 in `devloop-test-w` under a record
  saying yes…".
- **An answer about the mode that still stands as a sentence goes with the first
  writing of the section; a fresh cut fetches, switches and fast-forwards
  first.** A later run reads the start of a line, not a sentence every run words
  differently. Entry "The status of a check class takes four forms and a guard
  holds the table to them…".
- **After a red from the code on the platform the run says what failed and that
  `/devloop:start-work --auto` sets the mode up once the checks pass; auto-merge
  is read back after it is switched on.** The answer of the PATCH is not the
  state. Case: a PATCH sent to switch auto-merge on in a private repository of
  an organization on the plan Free answered `false` with exit 0, entry "The open
  findings on the install guard, eight, measured on this machine…". Approved
  wording: „Sobald die Prüfungen auf GitHub durchlaufen, kannst du den Lauf ohne
  dich mit `/devloop:start-work --auto` einrichten.“

## `skills/untangle-idea/SKILL.md`

### The Map

- **Where the project is not set up, `setup-project` runs with nothing said
  before it; why its questions come now stands in its first question.** Text
  before a tool call can land in a collapsed note, and why the questions come is
  part of what the first question needs. Entry "Where each text devloop owes the
  person stays, goes into a pull request, an issue or a file, or drops…". The
  approved first sentence stands at the point under "Step 0 — Get on with it,
  and put what is about to happen into the first question" of
  `skills/setup-project/SKILL.md`.
### The interview

- **Why a question comes up now reaches the person with the round — the tree,
  the frontier and how many rounds — and is not said again in each question;
  where it has not reached them, it is said with the question.** What has
  reached the person by the time they answer is not said again. Case: a cut took
  "why it comes up now" out of question 4 of `setup-project` as not carrying the
  decision, while `shared/how-to-ask.md` and this skill's template still asked
  it of every question, entry "A rule on the length and the form of a delivered
  text…".
### Chart the map

- **Research subagents charting at the same time do not change branches; each
  writes only its own file and commits only that path.** They share one working
  directory and its git state, so a checkout by one lands under the other's
  feet. Case: two research subagents fired at once collided, and a checkout by
  one left the other's file committed on the wrong branch, commit "Parallel
  research shares one working directory, and a detour is not the answer (#40)",
  `034e09e`.
- **A stray file on another research branch is left there and not mentioned, and
  history is not rewritten to tidy it.** The ticket's context pointer names the
  branch its findings stand on, so saying it changes nothing the person acts on,
  and reshaping branches costs the ability to trust what they say. Entry "Where
  each text devloop owes the person stays, goes into a pull request, an issue or
  a file, or drops…".
### When the map is done

- **When the map is done the run carries straight on into planning and building
  and offers no room to say stop.** That room would reach the person only once
  the planning has begun. Entry "Where the text devloop owes the person stands,
  decided by the person on 17 October 2026…".

## `skills/research/SKILL.md`

The rules of this file carry their own reasons.

## `skills/build-prototype/SKILL.md`

### With nobody there

- **A refusal with nobody there is tried no second time, reached no other way,
  and goes back to the caller's order with the call and the message.** Nobody
  is there to answer it; sent back to the order that records a question, it is
  neither a run blocked in doubt nor a clean-looking run over an act nobody
  agreed to. Case: a safety check built into Claude Code denied a planning
  subagent's `rm -rf * .git*`, and the refusal reached neither the record nor
  the person, entry "The two runs of 16 October 2026 in `devloop-test-x` and
  `devloop-test-y`…".
### Hand it over so it gets looked at

- **The prototype is handed over as one action: a single HTML file opened by one
  line, typed in Claude Code with `!` in front, form A, under `terminal` and
  under `desktop`, under `terminal` with the sentence on „fertig“, and typed in
  the terminal the rule names for the situation, form B, without the `!`, under
  `panel`, `windows` and `unknown`; a process started in the terminal form B has
  for the situation, with the address and how they end it.** A command that asks
  nothing and ends by itself runs under form A where that form holds, and its
  output reaches the run; one that does not end by itself would hold Claude Code
  under A. The two forms and the place by the situation stand at the points on
  form A and on form B under `shared/skill-name.md`. Entry "Handover by surface
  decided, its wordings and blocks recorded".

## `skills/build-prototype/LOGIC.md`

### 4. Hand it over

- **A logic demo is handed over as the skill says under "Hand it over so it gets
  looked at": one action, the command that opens the file, in the form and at
  the place that section gives for the surface and the system — typed with `!`
  in front, form A, in a terminal and in the desktop app under macOS or Linux,
  and typed in a terminal, form B, in the graphical panel of VS Code, under
  Windows and where the surface or the system is unknown.** A handover names
  where the command is typed and gives the line; the two forms stand at the
  points on form A and on form B under `shared/skill-name.md`. Case: this file
  said "Send them the file, or open it for them" where `SKILL.md` gives one
  action, the exact command that opens it, entry "Decided contradictions mended,
  the mark guard reads the mode's record.".

## `skills/build-prototype/UI.md`

The rules of this file carry their own reasons.

## `skills/plan-work/SKILL.md`

### Plan a piece of work

- **Where the project is not set up, `setup-project` runs with nothing said
  before it; why its questions come now stands in its first question.** Text
  before a tool call can land in a collapsed note. Entry "Where each text
  devloop owes the person stays, goes into a pull request, an issue or a file,
  or drops…". The approved first sentence stands at the point under "Step 0 —
  Get on with it, and put what is about to happen into the first question" of
  `skills/setup-project/SKILL.md`.
### Before anything: what is already built

- **The whole in-flight query, both halves, runs before planning.** An open pull
  request is work already built and not landed, and a plan written on top of it
  duplicates it. Case: twice in a row in a test project a session asked only for
  open issues, reported nothing open and opened a second planning issue for work
  whose finished pull request sat open against that very issue, entry "The
  stock-take could not see a pull request at all, and that was measured on 31
  August 2026.".
- **Nothing is said where nothing changes for the person — the empty in-flight
  answer, someone else's pull request.** A text stays in the conversation only
  where the person has to decide or do something, something failed or is blocked
  and that changes what they get, the run decided for them and leaves room to
  object, something was created, changed or deleted they did not initiate, or it
  is the result; otherwise it goes into the pull request, the issue or the file
  at that place, or drops. Entry "Where each text devloop owes the person stays,
  goes into a pull request, an issue or a file, or drops…".
### Picking up an interrupted plan

- **What the pick-up deleted is said in the question field, as part of why the
  question comes now.** Why a question comes now stands in its question field
  and not in an announcement before it. Entry "Where the text devloop owes the
  person stands, decided by the person on 17 October 2026…".
- **Which stage a pick-up continues at is not said.** Its reason and its entry
  stand under "Before anything: what is already built" above.
- **A mark found at a pick-up belongs to a run that broke off and is deleted,
  since the part without them ends on the mark's deletion at every end it has
  and nothing else writes one there.** The reason holds where the planning goes
  over sessions, which the opening and this heading allow: the mark goes at a
  stop of this stage with nobody there, at the halt ahead of the build and at
  the end of the build, so one that stands was left by a run that ended
  otherwise. Case: the skill said in its opening "Run them in one session where
  you can" and gave as the reason under this heading that planning is one
  session, entry "Six contradictions settled, the README says what the mark
  guard reads.".
### With nobody there

- **A refusal before the build goes through the order for a question nobody can
  answer where the plan rests on what the refused call would have settled, a
  refusal a subagent names among them; where the plan rests on nothing of it,
  no step applies, the planning goes on, and a comment on the planning issue
  names the call and the message.** So that a run with nobody there is not
  blocked in doubt, and so that the spec carries no decision nobody took: the
  first step of the order records the less committing option in the spec as a
  decision taken without an answer, for a call that settled nothing as well.
  Case: a
  safety check built into Claude Code denied a checking subagent of Stage 3 `rm
  -rf * .git*`; the subagent said so in its report, and the main run neither
  recorded nor said it, entry "The two runs of 16 October 2026 in
  `devloop-test-x` and `devloop-test-y`…".
- **The stop before the mark opens with that the main branch cannot be read and
  that nothing is begun.** Nothing is fast-forwarded here, so only the fetch can
  fail. Entry "The decisions of 12 October 2026: milestone 3 has not landed with
  the two closing runs…". Approved wording: „Ich kann gerade nicht lesen, wo der
  Hauptzweig auf GitHub steht, deshalb fange ich hier nichts an.“
- **The mark is deleted by one shared text at every place the unattended part
  ends.** Worded by each skill in its own way, no one search finds every ending.
  Case: an audit found no shared text on the deletion and a list in `build-work`
  that missed the stops of `plan-work`, entry "The consistency audit of 4
  October 2026, read against the entry beside it…".
### Stage 1 — Sharpen the idea

- **The settled answers go to the planning issue after every round.** A session
  that ends inside Stage 1 then leaves the issue with what was settled and not
  empty. Case: a pick-up in `devloop-test-s` found the issue empty and began
  Stage 1 again, entry "The two runs milestone 3 ends with, both on 30 September
  2026…".
- **Stage 1 ends on the empty frontier, and the idea stands only on the user's
  confirmation.** The empty frontier is a state of the tree anybody holding it
  can check, not the run's own reading; the cap of three questions changes the
  number of rounds and not the end. Entry "The decisions of 12 October 2026:
  milestone 3 has not landed with the two closing runs…".
- **What the work needs of tools outside the project is read on this machine,
  never assumed, before anything is said of it, and a tool that shows only in a
  draft or in the spec is said where they next read.** A planning that takes a
  tool for present carries the claim into the build, and a line in a comment
  alone reaches nobody. Case: a run read a script calling `yq`, named no tool in
  its round and read the machine only after it, entry "Run under a no read off
  its log, the ! after the no taken up at once.".
- **What is missing stands in the assumptions of the round, with the command
  that installs it at the build, what that install brings along of runtimes and
  that their yes to the plan allows the install, at the latest before the
  question whether the idea is understood; what cannot be read yet the plan
  names with its command all the same; a command that needs `sudo` or a password
  is said to be theirs, with the reason.** The yes to the plan is the yes to the
  install, so the plan names the tool, its command and what comes with it before
  that yes, and promises no install the build cannot make: a runtime nobody
  named and a command that asks for a password stop a run without them. Approved
  wording, for a tool that is missing: „Für die Arbeit fehlt auf deinem Rechner
  `yq`. Wenn du dem Plan zustimmst, installiere ich es mit `brew install yq`.“;
  where the install brings a runtime along: „Für die Arbeit fehlt auf deinem
  Rechner `pmd`. Wenn du dem Plan zustimmst, installiere ich es mit `brew
  install pmd`. Dabei kommt Java mit.“; where the command needs their password,
  as at the checks: „Für die Arbeit fehlt auf deinem Rechner `yq`, und die
  Installation braucht dein Passwort. Deshalb gebe ich dir dafür den Befehl:
  `sudo apt install yq`.“, pull request #304.
- **A programming language that stands on the machine in a version the project
  does not carry is a question to them with two answers: they update it
  themselves, or the plan goes by the version that is there.** A runtime that
  stands on the machine is never updated or replaced by a run, the rule under
  `shared/install-tool.md`. Approved wording: „Das Projekt braucht Go 1.27, auf
  deinem Rechner ist 1.24. Ich ändere daran nichts. Willst du Go selbst
  aktualisieren, oder soll ich für 1.24 planen?“, pull request #304.
- **The hard core stands in the question field of the confirmation, or before it
  as text where the two do not fit the widget.** What a decision needs stands in
  the question. Case: the hard core stood in no message, and the confirmation
  was asked over a list the person could not see, entry "The two runs of 16
  October 2026 in `devloop-test-x` and `devloop-test-y`…".
- **Whether the idea is understood is asked alone in its call, the hard core
  shown, no recommendation, and only the yes lets the idea stand.** On the no
  the frontier is not empty, and what is missing opens the next round. Entry
  "Part B of the decisions of 12 October 2026 at planning and building…".
  Approved wording: the question „Habe ich deine Idee so richtig verstanden?“;
  „Ja, so stimmt es“ with the line „Dann plane ich auf dieser Grundlage
  weiter.“; „Nein, da fehlt noch etwas“ with the line „Dann frage ich weiter,
  bis es stimmt.“
- **Without the mode, at the end of Stage 1: nothing for their no or a class
  `empty` or where no record stands, one line for a yes fallen away, in the
  message right after the read of the conditions, giving no reason, naming the
  input as typed.** A line where no record stands would speak of an option they
  never took up; a line in a comment alone reaches nobody, and the flag alone is
  nothing they can type. Case: a run said it at the design question, four turns
  after the read, and gave the install record's no as the reason, entry "Run
  under a no read off its log, the ! after the no taken up at once.". Approved
  wording: „Der Lauf ohne dich ist in diesem Projekt nicht eingerichtet. Mit
  `/devloop:start-work --auto` kannst du ihn einrichten.“
- **With `--auto` and the idea standing, where the mode is not set up,
  `setup-checks` step 8 alone puts what has to be asked and sets up what the
  answers allow.**
  The person who typed the flag is here to answer. Entry "The open findings on
  the install guard, eight, measured on this machine…".
- **The cost of the first two answers stands in their descriptions — the machine
  stays awake while the run works — and the descriptions say nothing of how the
  design is chosen or that the run stops where no draft carries the stories.**
  What they need for the decision stands in the question; the stop foretells a
  failure nobody knows will come. Case: the costs stood neither before the
  widget nor in its lines, entry "The two runs of 16 October 2026 in
  `devloop-test-x` and `devloop-test-y`…". Approved wording: for „Volle
  Flexibilität“ „Alles wird ohne dich gebaut, du liest das Ergebnis danach. Der
  Rechner muss wach bleiben.“, for „Plan ohne dich“ „Der Plan entsteht ohne dich
  und hält an, sobald du ihn lesen kannst; danach geht es weiter wie bei der
  ersten Antwort. Der Rechner muss wach bleiben.“
- **The three conditions and the permission mode are read by one call,
  `libexec/devloop-start-conditions` with `libexec/devloop-permission-mode` behind it.**
  One call makes the build's call before its first task the same one with the
  range. Case: read by text, the conditions were read whole in none of the
  closing runs that met them, entry "Install lines by one program, written where
  the install stood alone.".
- **Where auto mode is not on, the question is not asked and `--auto` does not
  send the run alone.** The run without them begins in auto mode alone. Entry
  "The behaviour with nobody there: a refusal, a command that does not finish
  inside its call…". Approved wording: „Der Lauf ohne dich startet nicht. Dafür
  muss Claude Code im Auto-Modus laufen, gerade ist „<Modus, wie Claude Code ihn
  anzeigt>“ eingestellt. Stell den Auto-Modus ein, im Terminal mit Umschalt+Tab,
  und gib dann `/devloop:start-work --auto` ein. Ohne `--auto` plane ich mit dir
  weiter.“
- **The hook on the mark blocks the write unless the record of the mode says yes
  and conditions 1, 2 and 5 hold.** A run that does not read the
  conditions again could go alone where they have fallen since the question, and
  a block is stronger than a rule the run itself keeps; the hook reads the same
  state as the text and refuses only where the text refuses, and why the hook
  may ask for the record stands at the point on the hook under "Unattended mode"
  of `skills/build-work/SKILL.md`. Entry "Defects sorted into milestones, 13 to
  15 added, the Done check built.".
- **The mark written is not said.** Its reason and its entry stand under "Before
  anything: what is already built" above.
### Stage 2 — Read the code

- **A skipped Stage 2 and Stage 2's report are not said; each stands in the
  comment the stage posts on the planning issue.** Their reason and their entry
  stand under "Before anything: what is already built" above.
### Stage 3 — Draft designs

- **Every agent of Stage 3 is handed where the mark stands, what a refusal is
  and what follows one, and a refusal a checking agent names is said beside the
  verdict on its draft, with the call as it was made and the message.** It
  reads this skill nowhere, so with nobody there it
  could try a refused command again, and a refusal it does not name never
  reaches the main run. Which check refused is named only where the message
  names it, the point on what a refusal is under
  `shared/command-does-not-answer.md`. Entry "Where step 8 of `setup-checks`
  puts the tool of a
  class off for an install not run…".
- **The design question stands last in the message that ends the turn, as text,
  with what it needs before it and nothing beside or after it.** It is the
  largest decision in the plan, and anything beside it gets waved through with
  it. Entry "Where the text devloop owes the person stands, decided by the
  person on 17 October 2026…".
- **The Stage 3 comment carries the drafts not chosen, with every verdict.** A
  comment holding only the winner leaves the verdicts pointing at nothing. Case:
  the Stage 3 comments of two specs held the chosen design alone, one under a
  spec body saying the rejected alternatives were recorded there, entry
  "Planning is fenced out of the unattended mode by one sentence…".
- **The list of Stage 3 while the drafting runs, a rerun that returned, the
  seams and the draft taken alone are not said.** Their reason and their entry
  stand under "Before anything: what is already built" above.
### Stage 4 — Write the spec

- **The spec names every tool outside the project under Implementation
  decisions with the command that installs it, a programming language as one
  and a tool missing on this machine as missing.** The build reads there what
  the plan named, and the halt of the `plan` route what is missing. Pull request
  #304.

### Close

- **The call of the cut is not said before it; what the cut created reaches them
  where it is said.** Its reason and its entry stand under "Before anything:
  what is already built" above.
- **The spec is reported by its title, its number riding inside the name.** A
  bare number is illegible and a name reads at a glance. Case: the line of this
  skill on the spec's issue number disagreed with `shared/refer-by-name.md`,
  entry "Where the text devloop owes the person stands, decided by the person on
  17 October 2026…".

## `skills/cut-into-tasks/SKILL.md`

### With nobody there

- **The cut uses the order of `plan-work` for an unanswered question for one
  thing only: a refusal goes as that skill says of one before the build, is
  tried no second time and is reached
  no other way.** A refused command retried or routed around gets past the check
  that refused it. Entry "The behaviour with nobody there: a refusal, a command
  that does not finish inside its call…".
### Before you create anything

- **The split is said as what was created, not before, and no room to stop it is
  offered; the number of tasks and which one is ready first stand in that same
  message, not at the moment of creating.** Text owed at a moment inside the
  turn waits for the message that ends the turn, and that message comes only
  once the issues exist and, with the person there, once the first task is
  built, when re-cutting costs real effort. Case: "After creating" read as a
  moment of its own, the skill saying there to state the number of tasks and
  which one is ready first, entry "Decided contradictions mended, the mark guard
  reads the mode's record.".
### After creating

- **After the cut the build starts with nothing said about it, with the person
  there or alone.** With them, they see the result at the gate before anything
  is merged. Entry "Where each text devloop owes the person stays, goes into a
  pull request, an issue or a file, or drops…".
- **At the halt of the `plan` route, every tool the spec names as missing is
  named with its command and what its install brings along of runtimes, and that
  the build installs it, or that the command is theirs where it needs a
  password.** This halt is where they next read on that route. Case: the round
  of a run named no tool where the work needed `yq`, missing on the machine.
  Pull request #304. Approved wording: „Für die Arbeit fehlt auf deinem Rechner
  `yq`. Beim Bauen installiere ich es mit `brew install yq`.“; where the install
  brings a runtime along: „Für die Arbeit fehlt auf deinem Rechner `pmd`. Beim
  Bauen installiere ich es mit `brew install pmd`. Dabei kommt Java mit.“
- **How it goes on names the input as the person types it in Claude Code,
  `/devloop:start-work --auto` or `/devloop:start-work`, never the flag alone.**
  The flag alone is nothing they can type and have work. Case: the last message
  of a run said the work goes on with them or alone with `--auto`, entry "Three
  closing runs of the pass read off their logs, each on what it met.".

## `skills/build-work/SKILL.md`

### A guard's block, with nobody there

- **After a refusal the first question is whether anything is missing without
  the call, from the change, its tests, its review or its merge, with the user
  there and with nobody there, in the main run and in every subagent of the
  build and of the review. Where nothing is missing the work goes on; where
  something is, the task gets its issue and the next is taken with nobody
  there, and with the user there the block is handed over.** A refusal that
  takes nothing from the work is no reason to put the work down. Case: a
  finished task with green checks was put down with an issue because a subagent
  of the review was refused the deletion of its own temporary folder.
  Pull request #305.
- **The message of the hook on permission prompts says itself that nothing of
  the call ran and that the rest may run once, in one new call without the part
  that is the reason, and a subagent of the review tries no refused call again,
  where build-work had it try nothing again.** At a refusal the message is the
  text in front of the run, and a subagent has nothing of build-work beside it:
  "Do not try what was refused again" stood there with no word on the rest of
  the call, and read as the whole of it. Case: in a run with nobody there the
  hook turned down one call each of three subagents of the review, in each of
  them a deletion alone the reason; each could have run the rest once, by the
  rule on a call turned down whole in `shared/command-does-not-answer.md`, none
  did, and for two of them every experiment fell away. Pull request #306. The
  hook's message, as it reads with this rule: "Refused by devloop: in this run
  with nobody there (.claude/unattended.local stands) no one answers a
  permission prompt. Nothing of the call ran. Where one part is the reason, the
  rest may run once, in one new call without that part, unless it builds on what
  the part does; name the part with the refusal. Try nothing refused again and
  reach its result no other way. Then ask whether anything is missing without
  what did not run: from the change, its tests, review or merge, or before the
  build from the plan. If nothing is, go on and name the call and this refusal:
  a subagent in its report, the main run in the task's pull request, before the
  build on the planning issue. If something is, a review or planning subagent
  says so in its report and raises no issue; in the build, the main run or the
  build subagent raises an issue carrying both, labels it raised-here and
  needs-human, records it as a blocker of the task, puts the task down and takes
  the next; before the build, the main run goes on as plan-work says for a
  question nobody is there to answer. In the build with no task in hand, ask
  instead whether anything afterwards builds on it: if so, stop with the reason
  named; if not, go on and name both in the last message."
- **No refusal is the run's to overturn: with nobody there the call is tried no
  second time and its result reached no other way, and with the user there only
  their word lifts it. Doing what a guard's message asks is neither and comes
  first.** A second attempt or another way gets past the check that refused,
  and a guard's message names the way the guard wants taken, a branch cut
  before the edit or a commit with the identity git config gives. Case: a
  safety check built into Claude Code denied a planning subagent's `rm -rf` in a
  test project, the subagent went on without that test run, and no issue and no
  comment recorded the refusal, entry "The two runs of 16 October 2026 in
  `devloop-test-x` and `devloop-test-y`…".
- **A refusal the work went on past stands with nobody there in the pull
  request of the task, or in the issue that puts the task down where it gets
  none, and with the user there in one sentence of the next message that ends a
  turn; an issue raised is named in the last message.** A text stays in the
  conversation only where the person has to decide or do something, or where
  something failed or is blocked and that changes what they get. Entry "Where
  each text devloop owes the person stays, goes into a pull request, an issue or
  a file, or drops…".
- **Where raising the issue or recording it as the blocker is itself refused,
  the run stops with the reason named and the mark goes.** Without the issue,
  or with one that blocks nothing, the task carries no blocker, and the
  readiness query of step 2 hands the same task out again. The case is read off
  the text, which had the task put down with the block in the last message
  alone. Pull request #305.
- **A subagent of the build goes on where nothing is missing and names the
  refusal in its report; where something is missing it stops with the task,
  raises the issue itself with nobody there, and with the user there raises none
  and reports the whole call, the message and what is missing, so that the main
  run asks. A subagent of the review raises no issue and tries no refused call
  again in either mode, and the main run decides once where several met one
  refusal. A check chain that does not finish ends the task whatever would be
  missing.** A subagent never reads build-work and cannot ask: it knows the rule
  only from what step 3 or `review-changes` hands it. Entry "The behaviour with
  nobody there: a refusal, a command that does not finish inside its call…".
- **Where no task is in hand, the run stops only where something it does
  afterwards builds on the refused call; otherwise it goes on and names the
  call and the message in the last message.** A stop over a call nothing rests
  on ends a run that could have built the next task: a merged branch that stays
  is read by no later step, a task issue left open over its merge is handed out
  again by step 2. The case is read off the text, which stopped the run at
  every refusal with no task in hand. Pull request #305.
### With nobody there

- **With nobody there, a class `setup-checks` cannot set up ends its task, not
  the run.** In doubt, a run with nobody there is not to be blocked, the
  person's principle. Entry "The open findings on the install guard, eight,
  measured on this machine…".
- **A check chain that does not finish inside its call ends the task where one
  is in hand, and stops the run in step 1.** Every run of the chain is called
  with ten minutes of its own and is ended at that limit, so nothing of it runs
  on beside the next task. In step 1 the state of the base is not known without
  the answer. Entry "The behaviour with nobody there: a refusal, a command that
  does not finish inside its call…".
- **With nobody there, a changed file in the way is set aside and brought back
  where the mark goes, and commits of their own go onto `my-commits` with the
  main branch brought to GitHub's state.** In doubt a run with nobody there is
  not blocked, and git keeps a change set aside until it is brought back. The
  protection on the main branch also holds against the person's own pushes, so
  their commits reach GitHub only through a branch and a pull request anyway.
  Entry "Part B of the decisions of 12 October 2026 at planning and building…".
- **A question about the work that comes up inside a task and passes the test
  makes the task not buildable as cut: an issue, the task put down, the next
  task taken.** A decision the spec did not take is the spec's gap, not the
  build's to fill. Case: a run with the user there laid out two ways to build a
  task and waited, though both were cheap to redo and so, under the test, no
  question at all, entry "A design question was put in the build stage, measured
  on 13 September 2026 in `devloop-test-o` on issue 51.".
### Never assert state — always query it

- **Where no command from this turn backs a statement, the run looks, without
  announcing it.** A text stays in the conversation only where the person has to
  decide or do something, and the look is neither. Entry "Where each text
  devloop owes the person stays, goes into a pull request, an issue or a file,
  or drops…".
- **Before telling the user something is missing, the run searches for it.** A
  negative sets the person to work, so it needs the command that came back
  empty. Case: a run reported that no CI posted a required status and offered to
  build one, while the workflow sat on the main branch and had gone green an
  hour earlier, commit "A statement about the repository rests on a command from
  this turn (#74)", `6eaf790`.
### Step 1 — Check the base

- **A local main branch with commits GitHub lacks, whether diverged or ahead
  alone, is never the base of a task.** A task cut from such a branch would land
  on a base GitHub does not have. Case: with nothing new on GitHub, a
  fast-forward of a local main branch one commit ahead says it is up to date,
  ends without an error and keeps the commit, entry "The status of a check class
  takes four forms and a guard holds the table to them…".
### Step 2 — Pick the next task

- **Whether a pull request is open is read off its own `state`, never off
  `includeClosedPrs`.** `closedByPullRequestsReferences` returns merged pull
  requests despite `includeClosedPrs: false`, so a query that trusts the
  argument counts every built task as still in flight. Case: the tasks under a
  spec came back carrying three pull requests, every one `MERGED`, entry "The
  stock-take could not see a pull request at all, and that was measured on 31
  August 2026.".
- **Neither the list of ready tasks nor which one was taken and why is said.**
  The room to name a different one would reach the person only once it is built,
  at its gate. Entry "Where each text devloop owes the person stays, goes into a
  pull request, an issue or a file, or drops…".
- **A loose issue sits outside the readiness ordering and is not a question;
  three clauses order it.** The readiness query returns the tasks under a spec,
  so an issue filed on its own has no place in its ordering. Case: the step had
  been broken three times, and answered three different ways, before the clauses
  were written, and three times more after, entry "The loose-issue rule was
  written by appending, and the sentences it competes with were left standing.".
- **Blocking is not the criterion for loose issues; clause 1 asks whether merged
  work does the wrong thing.** Zero open blockers is what the readiness query
  asks of a task under a spec, so it is the criterion nearest to hand when the
  ordering has to be said. Case: four loose `raised-here` issues were announced
  "in order by issue number, since none blocks another" and built that way, and
  the one that met clause 1, a shipped flag that silently skipped a rule file in
  a worktree, was built last, entry "The loose-issue rule was written by
  appending, and the sentences it competes with were left standing.".
- **The issue devloop files for a conflicted bring-back carries `needs-human`
  alone, is not from outside, and is left unmentioned.** It is the person's to
  decide, and a later build would take a loose `raised-here` issue up as work
  under clause 3. The last message of the run that filed it names it, and the
  next start asks about the change. Entry "The catch-up of 19 October 2026 after
  the consistency audit of 18 October 2026…".
### Step 3 — Build it

- **The build subagent gets six rules it reads nowhere else.** Apart from them
  it gets only the task, the spec, the paths and the mark, and it never reads
  build-work. Entry "Install rules reach the build subagent, backed by kind…".
- **One of the six is that nothing it writes on GitHub or commits names the home
  directory, the user name on the machine or the machine's name, and that a body
  goes through `libexec/devloop-body` before `gh` reads it, the call written out
  in its prompt.** With nobody there the build subagent raises an issue itself,
  with the call that was refused in it, and writes `environment.md`; of the rule
  on a body it was handed only that the file is written with the editing tool,
  and the path of the program it can read nowhere but in its prompt. The case is
  read off the text. Pull request #306.
- **The build subagent changes no check target; it names a needed change, and
  the main run calls `setup-checks` on the task's branch.** A change to the
  check targets goes through the review like any other change. Case: a build
  subagent put `npm run build:matchers` into three Makefile targets itself,
  because the rule reached it nowhere, entry "The decisions of 12 October 2026:
  milestone 3 has not landed with the two closing runs…".
- **A file whose content is text about commands is written with the editing
  tool, and the build subagent gets that rule.** The subagent never reads this
  skill, so the rule reaches it only where it is handed; why the editing tool,
  the point under `shared/editing-tool.md` says. Case: two build subagents wrote
  the workflow file and `environment.md` from the shell, and the install guard
  blocked both on the text, entry "The second closing run of milestone 3, made
  on 11 October 2026 in `devloop-test-w` under a record saying yes…".
- **The build subagent reads the rule on installs itself, by a command its
  prompt carries, before it installs anything and as soon as a tool is
  missing.** The subagent never reads this skill, and a rule on installing in
  the main run's own words reaches it changed; why the command stands in a text
  of its own, the point under `shared/install-tool-command.md` says. Case: the
  prompt of one run said "Install the Mermaid CLI as the vendor documents" and
  that of another "Do not install anything", entry "Six closing runs read off
  their logs, each on the defects it met.".
### Proving a check guards its condition

- **A condition that cannot be captured as a check is named as that, in the task
  issue and at the gate, and never filled in with a check that cannot fail.**
  Without that exit, a step expecting a check produces a check that cannot fail.
  Case: the build wrote a different check from the one the task named, the chain
  came back green and the task was reported done, until a review lens broke the
  code on purpose, entry "A check that could not fail was accepted in place of
  the one the task named, and that was measured on 30 August 2026.".
- **The proof list travels twice: up with the build's report, and into the pull
  request body under `Guarded conditions`.** A proof left in the subagent's
  context dies with it, and unattended the body is the only record. Case: what
  caught a substituted check was a review that a person happened to read, entry
  "A check that could not fail was accepted in place of the one the task named,
  and that was measured on 30 August 2026.".
### When the turn-end hook hands the problem over

- **Which way the turn-end hook's handover went is said once: in the last
  message with nobody there, by the hook's handover with the user there.** A
  text stays in the conversation only where the person has to decide or do
  something, or where something blocked changes what they get. Entry "Where each
  text devloop owes the person stays, goes into a pull request, an issue or a
  file, or drops…".
### Step 4 — Review it

- **The review is called as `devloop:review-changes`, with the prefix.** The
  harness lists the review skill Claude Code ships beside it, and that one
  carries the word this step's heading uses. Case: a run loaded
  `code-review:code-review` first, before the review of two tasks, entry "The
  first planning run alone, measured on 14 September 2026 in `devloop-test-o`…".
- **Unattended, the review never falls away, whatever the size of the diff.**
  The judgement that a diff is too small to need a review is made by whoever
  wrote it. Case: a run called a full five-lens review disproportionate for a
  comment-only diff and landed it with no review, entry "Three findings against
  the review step, measured on 9 September 2026 across two unattended runs.".
- **A finding against the task's own terms is named at the close, not where the
  findings are split.** Fixed among the rest, it reaches the close as nothing at
  all. Case: a byte-for-byte regression test that the task's own Test Decisions
  had asked for was missing, and it went through among the "mechanical" fixes,
  entry "Every review finding fixed on the spot, none raised as an issue, on a
  criterion invented as it went, measured on 6 and 7 September 2026.".
- **Whether a tool a `skipped (state)` cell names as missing stands now is read
  as the rule on installs reads it.** That a tool is missing is a state of the
  machine and cannot be read off a branch. Pull request #304.
- **A `skipped (user)` reason that no longer holds is asked about with the user
  there, in a choice alone in its call, before the landing question and with no
  recommendation.** The class is the person's to switch on. Entry "The status of
  a check class takes four forms and a guard holds the table to them…". Approved
  wording: header "Prüfung"; question "Du hast die Prüfung <Prüfung in Worten>
  abgeschaltet, weil <Grund>. <Was jetzt gilt>. Soll ich sie einschalten?";
  first answer, label "Ja, einschalten", line "Ich richte die Prüfung jetzt
  ein."; second answer, label "Nein, aus lassen", line "Sie bleibt aus, und ich
  frage nicht noch einmal."
- **What is changed after the review agents reported gets a round over exactly
  those commits, after every round, before the pull request is opened.** Code
  written after the reviewers looked would otherwise ride in unreviewed. Case:
  two runs opened their pull requests on fixes no lens had read, entry "The
  second closing run of milestone 3, made on 11 October 2026 in `devloop-test-w`
  under a record saying yes…".
- **A second round that surfaces nothing new is not mentioned.** A text stays in
  the conversation only where the person has to decide or do something, or where
  something changes what they get. Entry "Where each text devloop owes the
  person stays, goes into a pull request, an issue or a file, or drops…".
### Step 5 — Hand it to the user

- **The landing question is one closed question, as text, last in the message
  that ends the turn, with what it needs before it and nothing beside or after
  it.** A text a decision needs is not cut to fit a widget, and a question that
  arrives after the outcome has been named is not a gate. Entry "Where the text
  devloop owes the person stands, decided by the person on 17 October 2026…".
- **No landing question while a tool the task needs is missing and the person
  has not said to go on without it; the run installs the tool and builds on
  with it, and where it cannot, what came back and the command stand in the
  question's place.** Otherwise the person is asked
  to land what never ran against the tool. Case: a run put the landing question
  on a task built against a stand-in for `yq`, with the reviewers' finding that
  `yq` was not installed beside it, entry "Three closing runs of the pass read
  off their logs, each on what it met.".
- **Unattended, a finding against the task's own terms goes into the pull
  request body, in the same words, not into the last message.** A detail someone
  may need later goes where it outlives the session, and a fact with no reader
  is what an unattended run drops most cheaply. Entry "Where each text devloop
  owes the person stays, goes into a pull request, an issue or a file, or
  drops…".
### Step 6 — Merge it

- **With nobody there the pull request carries every refusal the work went on
  past, one met once it is open as a comment.** The pull request outlives the
  session; why it is not the last message, the point on where such a refusal
  stands under "A guard's block, with nobody there" says. Pull request #305.
- **The pull request body names its task with `Closes #N` on a line of its
  own.** It is the only queryable link between the work and its task, and
  without it the task looks unbuilt and the pull request unattached, both
  silently. Case: a task was built and merged through this workflow and carried
  no reference in either direction, because nothing in the set had ever said to
  write one, entry "The stock-take could not see a pull request at all, and that
  was measured on 31 August 2026.".
- **The state is read and the pull request armed in one call, by a program.** A
  reading in one call and the arming in the next leave room for the state to
  move between them. Case: a run without the person read `BLOCKED` in one call
  and armed in the next, the required check had gone green in between, GitHub
  refused, and the run ended there, entry "The two runs of 16 October 2026 in
  `devloop-test-x` and `devloop-test-y`…".
- **The id is fetched first and passed with `-f`, not `-F`.** `-F` adds a typed
  parameter and reads a value starting with `@` from a file, while `-f` passes
  the string as given. Case: the one-line form with the substitution inside `-F
  id=$(…)` failed with `unexpected end of JSON input`, and the two-step form
  with the id read first went through, entry "A run stopped four times after
  arming auto-merge, each time on a sentence it wrote itself…".
- **`UNKNOWN` is read once more, and `BEHIND` is answered by a rebase and a
  force-push, not by handing the merge over.** `UNKNOWN` is the computation not
  yet done. `BEHIND` is the branch trailing a base that requires branches to be
  up to date, and after the rebase the pull request reads `BLOCKED` and arming
  is accepted. Case: a pull request seven days old read `UNKNOWN` on the first
  reading and `BEHIND` on the second, entry "Not everything is exercised yet.".
- **A mergeable value on a freshly pushed branch is read as the check not
  started, off the rollup of the head commit.** The value cannot tell a check
  not yet started from a gate already past, and a run that reads it as past says
  "no platform gate here" in a repository that has one. Case: `mergeStateStatus`
  read `CLEAN` directly after the push and the arming was refused, and five
  seconds later it read `BLOCKED` and the same mutation was accepted, entry
  "Arming was measured on 25 August 2026, in `devloop-test-l` on pull request
  15, and it separates into four findings.".
- **The rollup is read, not the check-runs endpoint.**
  `StatusCheckRollupContext` is a union of `CheckRun` and `StatusContext`, so
  the rollup sees both kinds of gate, where `commits/SHA/check-runs` sees only
  Actions check runs. Entry "Not everything is exercised yet.".
- **Each required name is matched against the rollup by name.** A required name
  in the protection is the name the check run carries in the rollup. Case: the
  protection of a test project returned the required name `checks`, and the
  rollup of its pull request carried one `CheckRun` of that name, entry "Not
  everything is exercised yet.".
- **Step 6 does not ask the person to switch auto-merge on.** Without a required
  check GitHub accepts no auto-merge and every merge goes to the person whatever
  they answered. The setup asks only where a gate already stands, and step 8 of
  the check setup switches auto-merge on where it sets a gate up. Entry "Part B
  of the decisions of 12 October 2026 at the setup, points 7 to 19…".
- **Where no gate stands, the handover names that case and no other, whatever
  `allow_auto_merge` reads.** A clause beside the handover says what the
  handover excludes, and step 5 already says that its answer is the whole gate.
  Case: the merge handover of a run named auto-merge off beside the missing
  required check and carried sentences beside it, entry "The two runs of 16
  October 2026 in `devloop-test-x` and `devloop-test-y`…".
- **Where the program printed no `gate:` line, the run asks both gate queries
  itself.** The first case takes a gate too, and a case named without the gate
  read is a guess. Entry "The merge handover: every text a run reads at it held
  to it, three places made to follow it…".
- **The gate is read from both queries.** Classic protection and rulesets are
  each blind to the other. Case: `repos/OWNER/REPO/rules/branches/main` came
  back an empty list for a repository whose main branch carried classic
  protection with a required check, entry "Not everything is exercised yet.".
- **The merge handover is not framed as something gone wrong.** A run that stops
  mid-task, over a change nobody asked for, as though it had hit an error,
  frames the handover wrongly. Commit "Say what checks a merge, and who (#56)",
  `77be5c5`.
- **With nobody there, `past its gate:` with a `rerun:` line is no stop at
  first: every run its `rerun:` lines name is restarted once, whole, and the
  program called again.** A run without the person does not end because a check
  was quick, and a run restarted whole stands on none of its old result. Case: a
  pull request read `CLEAN` with one run on the head commit, read `BLOCKED`
  right after `gh run rerun`, was armed in the same pass and merged by GitHub,
  entry "Arming past the gate, built after the decisions of the person of 17
  October 2026…". Approved wordings for the stop where it does not go through,
  in the first group of the last message: „Bei Pull Request #<Nummer> war die
  Prüfung schon durchgelaufen, bevor GitHub das automatische Mergen annehmen
  konnte, auch nach einem Neustart. devloop mergt nie selbst, deshalb hört der
  Lauf hier auf.“, and where the required check comes from a foreign service:
  „Bei Pull Request #<Nummer> war die Prüfung schon durchgelaufen, bevor GitHub
  das automatische Mergen annehmen konnte, und sie kommt von einem fremden
  Dienst, den devloop nicht neu starten kann. devloop mergt nie selbst, deshalb
  hört der Lauf hier auf.“
- **Unattended, the wait on the checks happens inside the answer.** Nothing
  wakes a run, so an answer that ends on a promise to report back ends the run.
  Case: four pull requests were armed and read once, each time the run said it
  would report back and ended its answer, and it stood still until the user
  wrote a word while the platform had merged all four, entry "A run stopped four
  times after arming auto-merge, each time on a sentence it wrote itself…".
- **The wait on the platform's checks runs under `libexec/devloop-bounded` with 100
  seconds a call, repeated while the bound lasts.** `gh pr checks` has no
  timeout of its own and `timeout` is not on a stock macOS. By Claude Code's
  changelog a call reaching the 120 seconds of a Bash call is moved to the
  background, which is not measured here, and a repeat would start a second call
  beside it. Entry "A run stopped four times after arming auto-merge, each time
  on a sentence it wrote itself…".
- **A wait that runs out says what it waited on and what is outstanding, not how
  long it waited.** How long it waited changes nothing of what the person gets
  or has to do. Entry "Where each text devloop owes the person stays, goes into
  a pull request, an issue or a file, or drops…".
- **There is no cap on the rounds after a red check on the platform.** Rework
  after a review finding has none either, and a later round can still turn up
  real findings. Entry "A run stopped four times after arming auto-merge, each
  time on a sentence it wrote itself…".
- **After a red check on the platform only what the round of step 4 has read
  is pushed.** The pull request stays armed through the rework, and GitHub
  merges what lies there once the check is green, also where the task was put
  down in that round. The case is read off the text, which named the round and
  the wait and not the push. Pull request #305.
- **After every merge the issues the pull request claimed are checked closed,
  and closed by hand where the platform did not.** The closing keyword is the
  right link and not a guarantee, and an issue left open over landed work reads
  to every later query as work not done. Case: over five merges four issues
  closed within seconds and one did not, though its pull request carried a
  correct `Closes` line, and it was closed by hand, entry "A run stopped four
  times after arming auto-merge, each time on a sentence it wrote itself…".
- **After a merge that lands code with a class still `empty`, `setup-checks` is
  called whole, and why it comes now stands at the start of the message that
  puts its step 2 question.** Why a question comes now stands with the question
  and not in an announcement before it. Entry "Where each text devloop owes the
  person stays, goes into a pull request, an issue or a file, or drops…". The
  approved sentence stands at the point under "Step 2 — Propose, in plain words"
  of `skills/setup-checks/SKILL.md`.
- **The arming call is one, and its copies stand outside the skills.** It stands
  in `shared/arming-command.md`, inserted into the three skills that arm, and
  its copies in `hooks/pre-tool-use-merge-guard.sh` and
  `docs/skill-conventions.md` are held to that file by two checks, so a change
  to one of the three is a change to all three. Entry "Text inserted into a
  skill at load, measured once more on 18 September 2026…".
- **An unplaceable state, or queries that did not answer for want of rights,
  name no refusal case and no gate.** Neither is evidence about the repository.
  Case: with two reasons for a refused arming known to the skill, a gate the run
  lacked the rights to read could be reported as nothing to wait on, commit
  "Tell three refusal reasons apart when arming (#93)", `8cb9dc3`.
### Step 7 — Back to step 2

- **Step 7 decides nothing; step 2 decides what is next.** A second statement of
  a decision is the version that gets followed, because it is the one read at
  the moment of deciding. Case: with the spec closed and four loose issues open,
  a run stopped at step 7 and put two ways to the user instead of naming the one
  it was taking, entry "The loose-issue rule was written by appending, and the
  sentences it competes with were left standing.".

### Unattended mode

- **Where condition 4 fails, the refusal says that the run does not start, the
  mode set now, how to switch and what to type, and what happens without the
  flag.** With nobody there the classifier and the hook on permission prompts
  answer in a person's place, so every mode but `auto` fails. Entry "The
  behaviour with nobody there: a refusal, a command that does not finish inside
  its call…". Approved wording: „Der Lauf ohne dich startet nicht. Dafür muss
  Claude Code im Auto-Modus laufen, gerade ist „<Modus, wie Claude Code ihn
  anzeigt>“ eingestellt. Stell den Auto-Modus ein, im Terminal mit Umschalt+Tab,
  und gib dann `/devloop:start-work --auto` ein. Ohne `--auto` baue ich die
  geplanten Aufgaben mit dir.“
- **The hook on the mark lets the write through in auto mode only where the
  record of the mode says yes and conditions 1, 2 and 5 hold, read at the
  write; where it blocks, the run says which failed and why with the person
  there and stops with the reason named without them.** The hook reads the same
  state as the text and refuses only where the text refuses, so that a run which
  did not read the state again cannot go alone where it fell since the question.
  A block is stronger than a rule the run itself keeps, the mark is written with
  the person there, and on the way over `--auto` the record stands on main by
  then. Entry "Defects sorted into milestones, 13 to 15 added, the Done check
  built.".
- **On the direct route, a mode not set up goes to `setup-checks` step 8
  alone.** Step 8 puts the question and records the answer, whereas an offer
  of the workflow file and the protection alone would set the mode up without
  a record. Entry "The status of a check class takes
  four forms and a guard holds the table to them…".
- **Where the mark is deleted is listed in one place, and how it is deleted
  stands in one shared text inserted at every end.** A text written once and
  inserted at every end leaves no end that took one wording and not the other.
  Case: an audit found no shared text on the deletion and a list in this skill
  that missed the stops of `plan-work`, entry "The consistency audit of 4
  October 2026, read against the entry beside it…".
- **The scope of a run without them is settled and not said as the run opens.**
  The opening message ends no turn, so the room to object it gives would reach
  the person only at the run's end; what they need stands in the last message.
  Entry "Where each text devloop owes the person stays, goes into a pull
  request, an issue or a file, or drops…".
- **The scope holds the loose `raised-here` issues, each under one of step 2's
  clauses.** A scope taken from the readiness query alone has the loose work
  missing from it. Case: a run announced its scope as the last open task under
  one spec, never mentioned the three loose issues open beside it, closed the
  spec, reported that nothing was left and halted, entry "The loose-issue rule
  was written by appending, and the sentences it competes with were left
  standing.".
- **No file holds the scope, the finishing sentence or a count.** No hook
  watches for an unattended run, so such a file is read only by the run that
  wrote it. Case: a run kept `.claude/autorun.local.md` across three tasks and
  raised its own cap from four to six in the same write, unchecked, entry "The
  unattended state file had no reader, and it is gone. Built.".
- **The finish is two conditions, not the readiness query's answer.** "Nothing
  ready" is the answer of a query that does not see loose issues. Case: a run
  read a finishing sentence that named nothing ready as the only finish, closed
  its spec and halted with three loose issues lying open, entry "The loose-issue
  rule was written by appending, and the sentences it competes with were left
  standing.".
- **A stale `.claude/autorun.local.md` is deleted, and the deletion is not
  said.** It carries a standing instruction to keep taking tasks that nothing
  reads, and the last message has no place for a stale file deleted. Entry
  "Where each text devloop owes the person stays, goes into a pull request, an
  issue or a file, or drops…".
- **The last message is described once, in the text on the mark's deletion that
  every end of the run with nobody there inserts.** A description in
  `build-work` alone would be read by none of the ends in `plan-work` and
  `cut-into-tasks`, which do not load it. Entry "Where each text devloop owes
  the person stays, goes into a pull request, an issue or a file, or drops…".
- **Neither how to read the diffs nor how to stop the run is said.** The last
  message has no group for reading the git log, and at its end nothing is left
  to stop. Entry "Where each text devloop owes the person stays, goes into a
  pull request, an issue or a file, or drops…".

## `skills/diagnose-bug/SKILL.md`

### When this runs

- **The opening names four routes in, the fourth a person who can look at the
  thing running and say it behaves wrongly.** The aim of the plan is a running
  program the person can look at; that no run met the route so far is no reason
  to drop it. Case: the opening said the skill starts when a check goes red in
  one of three classes, and the same section named a fourth route further down,
  entry "Decided contradictions mended, the mark guard reads the mode's
  record.".

### Step 6 — Clean up, or hand it over

- **A command handed over for a diagnosis carries the change into the project's
  directory and says where it is typed, by the situation: under `terminal` and
  under `desktop` in Claude Code with `!` where it asks nothing and ends by
  itself, form A, under `terminal` with the sentence on „fertig“; in the
  terminal the rule names for the situation where it asks or does not end by
  itself, in doubt, and for every command under `panel`, `windows` and
  `unknown`, form B.** No knowledge of commands in a terminal is assumed of the
  person, so the line runs as it stands wherever it is typed; a command that
  asks something or does not end by itself cannot run under form A. Both rules
  stand at length at the points under `shared/skill-name.md`, on a command that
  runs as it stands and on form A and form B. Entry "Handover by surface
  decided, its wordings and blocks recorded".

## `skills/review-changes/SKILL.md`

### Review a change

- **A lens is one reading of the whole diff by a reviewer given no other lens;
  the report's one section per lens is the record of how many ran, and no number
  is said.** A report counting five lenses where two reviewers carried them says
  something untrue about the run's own work, and a number of lenses is nothing
  the person decides or acts on. Case: over two tasks of an unattended run five
  applicable lenses were carried by two reviewers, the skill having four
  sentences telling it to start one reviewer per lens and none saying what the
  word counts, entry "Three findings against the review step, measured on 9
  September 2026 across two unattended runs.".
### Pin the target

- **Which commits the review covers is not said; the pull request of the gate
  names them.** It asks nothing of the person. Entry "Where each text devloop
  owes the person stays, goes into a pull request, an issue or a file, or
  drops…".
### The two lenses that always run

- **The spec lens reads each condition against the `Guarded conditions` list; a
  missing entry, a red from somewhere else, or no list at all is a finding.** A
  check that stands beside its condition looks exactly like success. Case: a
  task's named check was replaced by one that could not fail, the chain came
  back green and the task was reported done, and a reviewer breaking the code by
  hand caught it, entry "A check that could not fail was accepted in place of
  the one the task named, and that was measured on 30 August 2026.".
### The lenses that run when they apply

- **Unattended, a lens that did not run is stated only in its trigger's own
  words, negated, item by item, where the findings go and not in the
  conversation.** Anyone holding the diff can check that; a judgement, or a true
  fact answering a narrower question, cannot be checked, and unattended nobody
  contradicts it. Case: a run left security out because there was "no new input,
  path or network surface", entry "Three findings against the review step,
  measured on 9 September 2026 across two unattended runs.".
### Run them

- **One reviewer is started per applicable lens, and neither number is said; a
  rerun that returned is not said.** Done right the two numbers are the same and
  say nothing; the failure is a reviewer that did not start or return, and that
  is said. Case: five applicable lenses over two tasks were carried by two
  reviewers, entry "Three findings against the review step, measured on 9
  September 2026 across two unattended runs.".
- **Each reviewer is handed, beside its lens and the diff, what a refusal is
  and what holds for it: no second attempt, no other way and no issue, with the
  person there or not, and a report that gives the whole call, the message and
  whether the lens was read to the end. A lens not read to the end over a
  refusal is not rerun, and what follows is decided where the skill was called
  from.** A reviewer reads this skill nowhere and cannot ask. Case: a review
  subagent ran a command that a safety check of Claude Code had refused again
  in another form, and the build went on without a word to the user, entry "Six
  closing runs read off their logs, each on the defects it met.".
### The report, said to nobody

- **The review's report is said to nobody; what was filed as an issue and why
  reaches the person at that same close, where the step that owns the gate shows
  what was filed, and not in this skill.** The findings reach the person once,
  at the close of the step that owns the gate, and the report is what the split
  is made from; an issue filed is something created on GitHub they did not
  initiate, which stays in the conversation, in the message that ends the turn.
  Case: the skill said of a finding filed as an issue "Say what you filed and
  why", with no place for it, where the report is said to nobody, entry "Decided
  contradictions mended, the mark guard reads the mode's record.".
### What happens to a finding

- **Fixing a finding means removing or replacing, never rewriting a line that
  carries behaviour.** A line rewritten in passing is a change nobody reviewed.
  Case: removing a hardcoded key also rewrote the query string beside it, and
  broke it, commit "Fixing means removing or replacing, never rewriting",
  `1e4d703`.
- **A finding against something the task issue itself asked for is never fixed
  silently; it is named at the caller's close and not as the split is made.**
  Fixed silently it goes through among the mechanical fixes and reaches the
  close as nothing at all. Case: a byte-for-byte regression test the task's own
  Test Decisions asked for was missing, and the run called every finding
  mechanical, entry "Every review finding fixed on the spot, none raised as an
  issue, on a criterion invented as it went, measured on 6 and 7 September
  2026.".

## `skills/record-lessons/SKILL.md`

### When this repository is the workflow

- **A lesson about something missing or known to be broken goes into
  `docs/defects.md` as a block where it does a harm the second of the six
  sentences of `docs/plan.md` names, and nowhere otherwise.** A list that takes
  every find is read by nobody and gives each the same weight. Case: the list
  had grown to 442 blocks, 199 of them not repaired, and 27 were left when they
  were held against that sentence, pull request #303.

## `shared/arming-command.md`

The rules of this file carry their own reasons.

## `shared/body-through-file.md`

- **A body goes through a file passed with `--body-file`, not as a string in the
  command.** Prose gets quoting wrong, and a body the shell mangled is not the
  body that was written. To the guards a quoted string is a word of its command
  and no command, so the file is the channel for the quoting alone. Case, while
  the guards still read a quoted text as a command: the install guard blocked
  `gh pr create --body` because the body quoted `go install`, entry "Two guard
  false positives, and a run that stepped around both, measured on 6 September
  2026 in `devloop-test-o`.".
- **The body file is written with the editing tool, not through a heredoc,
  `echo` or `cat`.** A backtick, a dollar sign or a newline is the shell's to
  read first, so the file is written past the shell for the quoting. Case, while
  the guards still read a quoted text as a command: the same pull request body
  was blocked as a string and blocked again on the way into a file, entry "Two
  guard false positives, and a run that stepped around both, measured on 6
  September 2026 in `devloop-test-o`.".
- **The body file lies in a directory `mktemp -d` makes, never under `.git/` and
  never in the tree the commit is built from.** In the tree it stands untracked
  and goes in with the next `git add` of its directory. Case: two runs wrote it
  inside `.git/`, entry "The two runs of milestone 3 on 3 and 4 October 2026
  under 0.126.0, both with the person there…".
- **A blocked title is not changed, and the issue is not filed under another
  title.** Every other spelling that gets through is the one move the shared
  block on a guard forbids. Case: a run had a title blocked for the word `sudo`
  and filed the issue under a renamed title, and the block stood in no message
  and in no issue, entry "The second closing run of milestone 3, made on 11
  October 2026 in `devloop-test-w` under a record saying yes…".
- **Before `gh` reads the body file, `libexec/devloop-body` writes the home
  directory in it as `~`, in one call with `gh` and with `&&` between the two.**
  Neither `gh` nor Claude Code takes the home directory out of a text, and a
  rule alone is a text a run can miss in the one place where a call or a message
  stands word for word; whoever has a public project is harmed, and the harm is
  not surely taken back. With `&&` nothing is sent where the program fails. A
  home of two folders or more is found inside a longer word or path as well,
  `-I` directly before it in a compiler's call for one, since the user name
  stands there too; a home of one folder, `/root` in a container, only where a
  path begins, since it names nobody and stands in other paths. The program
  finds the path, in every form Claude Code gives it, and nothing else, so the
  user name alone and the machine's name stay with the rule in
  `shared/project-language.md`; and it replaces without rebuilding a text, so
  inside quotes it leaves `"~/…"`, which no shell opens, and the same rule has
  the run write a command meant to be run itself. Case: the one under
  `shared/project-language.md`. Pull request #306.

## `shared/branch-deletion.md`

- **The branch on GitHub is deleted only after `git ls-remote origin
  refs/heads/<branch>` has printed its line.** A merge by the person's hand, `gh pr merge
  --delete-branch` or a setting of the repository may have deleted it already,
  and a deletion then answers `error: failed to push some refs`. Case: the first
  closing run of milestone 3 met that answer after every one of its five merges,
  entry "The first closing run of milestone 3, made on 11 October 2026 in
  `devloop-test-w` under a record saying no…".

## `shared/canonical-targets.md`

The rules of this file carry their own reasons.

## `shared/checks-owner.md`

- **Only `setup-checks` writes `docs/agents/checks.md`; a run that creates or
  changes a check target calls it for that class.** The columns are read by
  shell scripts and the rules for them live with the skill that owns the file,
  so a row written by hand can carry a status word that does not exist, or a raw
  shell command where a bare target name belongs, which the turn-end hook then
  runs. Case: building a task that had to bring its test runner, `build-work`
  edited the file directly and got it wrong twice in a row, the second time with
  a raw shell command in the target column, which the turn-end hook ran as `make
  python3 -m unittest discover -s tests` and blocked the report on, commit "One
  skill owns checks.md (#15)", `f649c4d`.

## `shared/closing.md`

- **One language for the whole turn: prose, progress lines, question headers and
  option labels alike.** It slips most often on the lines that are not really
  talk, and those are said to a person too. Case: one run wrote its prose in
  English and its question in German in the same turn, commit "Hold one voice,
  and say where this ends up (#86)", `206a501`.
- **Where nothing the user has written shows the language, it is taken from
  their instructions file in the context, otherwise from the language the setup
  recorded, on the line at the session start that opens `[Language]`; no
  document of the project is a sign of it, whoever wrote it; where none of these
  shows it, `start-work` and `setup-project` ask it, first and in English; no
  other skill asks; a language the answer names holds, where it names none, the
  one it is written in, and an answer that shows neither is asked again.** The
  run never guesses, and the question comes only where it otherwise would have
  to; no other skill asks since a first question in the block every skill loads
  would act in every skill, and a named language holds since the rule to answer
  in the language the user writes in would read "German" as English. No document
  counts since every file devloop writes is English and no mark tells devloop's
  documents from the person's, and the record holds the language of the person
  who set the project up, which does not change from session to session. Entry
  "No document counts for the language, the record's value a name of one.". The
  reasons and the cases of the question stand at the points under
  `skills/setup-project/SKILL.md`, step 0, its refresh and `environment.md`, and
  `skills/start-work/SKILL.md`, step 2.
- **A technical term the person's language uses as it stands is not
  translated.** Case: a run headed the user stories „Geschichten“, entry "Three
  closing runs of the pass read off their logs, each on what it met.".
- **One person is addressed in the singular and in the familiar form.** Number
  is a fact: one person is being helped through their own work. Case: a run
  addressed the user as du in one sentence and ihr in the next, commit "Hold one
  voice, and say where this ends up (#86)", `206a501`.

## `shared/command-does-not-answer.md`

- **A first attempt that was refused is said in one line where the second went
  through, and with nobody there a refused call gets no second attempt.** A
  check the person controls is not got around in silence. Case: a command
  refused by the runtime's permission check,
  whose message asked for a pause and an explanation of what the permission is
  for, was repeated without a word, answered the second time, and named in no
  report until a question about something else turned it up, entry "A refused
  command was repeated in silence, and that was measured on 31 August 2026.".
  The example the person saw at the decision: „Die Rechteprüfung hat `npm
  install -g x` zuerst abgewiesen, beim zweiten Versuch ging es durch.“
- **Every install and every run of the check chain is called with ten minutes; a
  call that does not finish inside it is neither waited for nor started again.**
  A call with a limit of its own is ended at that limit with nothing of it
  running on, so it did not finish, and a second attempt would run it all again.
  Case: a call that reached a limit of its own came back ended, with no output
  file named and no process left, entry "The behaviour with nobody there: a
  refusal, a command that does not finish inside its call…".
- **With nobody there, a check chain or target that does not finish ends the
  task and not the run; in `build-work` step 1 the run stops.** In step 1 no
  task is in hand and without the answer the base cannot be read. Entry "The
  behaviour with nobody there: a refusal, a command that does not finish inside
  its call…".
- **A guard's block is answered, not got around, and with nobody there the run
  still does what its message asks where it can do that alone.** A block
  stepped around leaves a run looking clean over an act nobody agreed to, and a
  message followed is the way through the guard itself names. Case: a run
  stepped around
  two blocks of three, a build subagent writing the same files with the matched
  word taken out and the main run filing the blocked issue under another title,
  and both read as clean, entry "The second closing run of milestone 3, made on
  11 October 2026 in `devloop-test-w` under a record saying yes…".
- **With nobody there four cases part: a refusal, an install that does not go
  through, a check chain or target that does not finish, and every other
  command, which stops the run.** No run carries on past a step that did not
  answer; a refusal has answered, and the skill's own section says what follows
  it. Entry "The behaviour with nobody there: a refusal, a command that does
  not finish inside its call…".
- **A refusal is a tool call that did not run because a hook or Claude Code
  turned it down before it ran, whichever did, a deny rule of the settings
  among them; an answer of GitHub or of the program called is none, and neither
  is the person's own no at a prompt. Its message is given word for word, and a
  cause is named only where the message names one. A refusal a subagent names
  in its report is one of the run's own, and where the subagent has raised the
  issue, the main run raises no second one.** Told by its mark, a refusal of a
  kind no list names goes the same way, and a cause read into a message that
  names none is a guess. Case: Claude
  Code's own safety check denied a planning subagent's command, "Dangerous rm
  operation detected"; the subagent named it in its report and the main run
  neither recorded it nor said it, entry "The two runs of 16 October 2026 in
  `devloop-test-x` and `devloop-test-y` under the installed 0.141.0…".
- **A call is turned down whole though one part of it is the reason; the rest
  may run once, in one new call without that part, where it means the same
  without it, and where that call is refused too every part counts as refused
  and nothing is split further.** The parts that were not the reason fall with
  the one that was, and one new call lets them run without the run trying the
  check part by part. The part left out is named with the refusal, since the
  run chooses it where the message names none. Pull request #305.
- **The refusal of the guard on the PowerShell tool is no block: the same
  command runs unchanged through the Bash tool, and nothing of it is said,
  reported or filed, with the person there or with nobody there.** The Bash tool
  is the channel decided once for every shell command, where the guards of
  devloop on commands read it, and a command sent to the PowerShell tool would
  pass no guard. A refusal answered by doing what its message says leaves
  nothing for the person to decide, and a report or an issue on it would be
  noise. Entry "A guard turns down the PowerShell tool, every skill declares
  shell bash".

## `shared/criterion.md`

- **Each finding is announced under the written criterion: with the person there
  at the close of the task, with nobody there in the pull request body, not as
  the split is made.** A word reached for at the moment of deciding reads like a
  criterion and is not one, and nobody can disagree with it. Case: an unattended
  run called every review finding mechanical and filed none, with both halves of
  the criterion written, entry "Every review finding fixed on the spot, none
  raised as an issue…".

## `shared/cut-branch.md`

- **The branch is cut as an action of its own, after the last question and
  before anything writes a file.** A run that reads past it hits the main-branch
  guard on every edit; a branch cut before the questions stays behind when the
  user breaks off, looking like work begun and being none. Case: `setup-project`
  cut its branch before it asked anything, the user broke off, and the branch
  was in the way at the next start, `git branch -D` refusing it as the
  checked-out branch, entry "The setup cuts its branch before the first question
  is answered, measured on 9 September 2026.".
- **A fresh cut is made from the main branch as the remote holds it: fetch, read
  whether the main branch stands there, switch and fast-forward.** A setup that
  lands by the person's hand may end its session before the fetch after the
  merge, and `git switch main` alone then cuts from the state before it. Entry
  "The status of a check class takes four forms and a guard holds the table to
  them…".
- **A local main branch with commits of its own while the remote has nothing new
  is not caught before the cut.** Such commits arise only outside this workflow.
  Case: in a fresh clone with a commit of its own and nothing new on the remote,
  the fast-forward ended without an error, entry "The status of a check class
  takes four forms and a guard holds the table to them…".
- **A branch whose pull request merged at its own tip, with a clean tree, is
  deleted and cut afresh.** A squash merge leaves the branch's own commits off
  the main branch, so the ancestry test reads a landed branch as written on.
  Case: after a squash merge the ancestry test read the landed branch as not
  merged while the tree was clean, entry "The status of a check class takes four
  forms and a guard holds the table to them…".

## `shared/editing-tool.md`

- **A file whose content is text about commands — `environment.md`, the workflow
  file, a body file — is written with the editing tool, not from the shell.**
  The shell goes past the per-file hooks and gets quoting wrong; the guards are
  not the reason, a quoted text being a word of its command and no command to
  them. Case, while the guards still read a quoted text as a command: two build
  subagents were blocked writing the workflow file and `environment.md` from the
  shell, entry "The second closing run of milestone 3, made on 11 October 2026
  in `devloop-test-w` under a record saying yes…".

## `shared/empty-read.md`

The rules of this file carry their own reasons.

## `shared/fetch-failed.md`

- **A failed fetch of the setup state is said at the next message that ends a
  turn with text, or in the question field of the question it bears on, and not
  before the answer is acted on.** The run goes on with the state as last
  fetched, which may be stale; where the text stands follows the output style.
  Entry "Where each text devloop owes the person stays, goes into a pull
  request, an issue or a file, or drops…".

## `shared/fetch-three-times.md`

- **A fetch that something is built on is tried three times, each attempt
  bounded to thirty seconds and ten seconds apart; an attempt followed by one
  that answers is not said.** A fetch that fails says only that the remote could
  not be reached just now, which may be transient, and without the repetition
  one short outage stops a run with nobody there until somebody is back. The
  bound keeps the three under the 120 seconds of one Bash call, past which a
  command moves to the background, where a repeated fetch would start a second
  one beside it. Case: against a remote that is not there the three attempts
  came back in twenty seconds, and against a server that accepts the connection
  and never answers in 110 seconds, in one call, entry "The consistency audit of
  7 October 2026 before the handover…".
- **A refusal that turned down the call carrying the three, where the call
  went through when made again, gets one line.** A check the person
  controls is not got around in silence; the case stands at the first point
  under `shared/command-does-not-answer.md`.
- **Where the third attempt fails, GitHub not reached and the sign-in refused
  only they can clear: the run stops and says what is in the way, git's message,
  and that it picks up as soon as they say it is cleared and nothing happens
  until then.** Claude Code does nothing until the next message arrives, so a
  run that says it will carry on by itself promises what it cannot do. Case: a
  user ran a merge a run had handed over, waited, and had to ask what was
  happening, commit "Nothing resumes on its own (#85)", `2f333b3`. Approved
  wordings, the three openings: before anything begins „Ich kann deinen lokalen
  Hauptzweig nicht auf den Stand von GitHub bringen, deshalb fange ich hier
  nichts an. <in einfachen Worten, was im Weg ist und was du dagegen tun kannst,
  mit dem Befehl, wo es einen gibt> git meldet: `<Meldung von git>`. Sag
  Bescheid, sobald das behoben ist, dann mache ich hier weiter. Bis dahin
  passiert nichts.“; after a merge „Der Merge ist auf GitHub gelandet, nichts
  ist verloren. Nur deinen lokalen Hauptzweig kann ich nicht auf diesen Stand
  bringen. <in einfachen Worten, was im Weg ist und was du dagegen tun kannst,
  mit dem Befehl, wo es einen gibt> git meldet: `<Meldung von git>`. Sag
  Bescheid, sobald das behoben ist, dann mache ich hier weiter. Bis dahin
  passiert nichts.“; before a rebase „Der Pull Request muss auf den neuesten
  Stand des Hauptzweigs gebracht werden, bevor er gemergt werden kann, und das
  geht gerade nicht. <in einfachen Worten, was im Weg ist und was du dagegen tun
  kannst, mit dem Befehl, wo es einen gibt> git meldet: `<Meldung von git>`. Sag
  Bescheid, sobald das behoben ist, dann mache ich hier weiter. Bis dahin
  passiert nichts.“. GitHub not reached: „GitHub war bei drei Versuchen nicht
  erreichbar. Prüfe deine Internetverbindung und sag Bescheid, wenn sie wieder
  steht.“
- **The refused sign-in is handed over step by step in the terminal form B names
  for the situation, a second terminal window under `terminal` alone, as `gh
  auth login --web --git-protocol https`, and what the program guides is not
  described after it.** The sign-in puts questions to the person, which go only
  to the terminal it runs in; `--git-protocol https` keeps `gh` from asking for
  the protocol and `--web` takes the way through the browser. A description of
  another's flow stops being true once its maker changes it. Case: the wording
  of form B, a second terminal window that is not the one Claude Code runs in,
  stood where Claude Code runs in no terminal too, entry "Handover by surface
  decided, its wordings and blocks recorded". The approved wording is quoted at
  the point on doing something at the computer under `shared/skill-name.md`, and
  the place by the situation at the point on form B there.
- **A changed file in the way, and commits of their own on the main branch while
  GitHub has new ones, are their own work: the run asks, and with nobody there
  it sets the file aside and puts the commits on a branch of their own without
  asking.** In doubt a run with nobody there is not blocked, and git keeps a
  change set aside until it is brought back. The protection on the main branch
  holds against their own pushes too, so their commits reach GitHub only through
  a branch and a pull request in any case. Entry "Part B of the decisions of 12
  October 2026 at planning and building, points 20 to 26, built…". Approved
  wordings: the changed file, the question „In deinem Projekt ist `README.md`
  geändert und nicht committet. Um weiterzumachen, muss ich den Stand von GitHub
  holen, und das würde diese Datei ändern. Soll ich deine Änderung so lange
  beiseitelegen?“; „Ja, beiseitelegen“ with „Ich hole sie zurück, wenn ich
  fertig bin.“; „Nein“ with „Dann halte ich hier an, bis du Bescheid gibst.“;
  the commits, the question „Auf deinem Hauptzweig liegen Commits, die auf
  GitHub fehlen, und auf GitHub ist inzwischen Neues dazugekommen. Soll ich
  deine Commits auf einen eigenen Zweig `meine-commits` legen und den Hauptzweig
  auf den Stand von GitHub bringen?“; „Ja“ with „Deine Commits bleiben auf
  `meine-commits` erhalten.“; „Nein“ with „Dann halte ich hier an.“, the
  branch's name being `my-commits`, the same in every language. The wordings
  with nobody there are quoted under `shared/mark-deletion.md`.
- **Commits of their own are moved with `git branch <name>` and then `git reset
  --keep origin/main`.** The reset keeps the commits on the new branch, and
  where a changed file stands in its way it refuses and changes nothing. Case:
  in a throwaway clone with a changed file the reset would touch, the reset
  refused and nothing changed, entry "The status of a check class takes four
  forms and a guard holds the table to them…".

## `shared/finding-not-in-conversation.md`

The rules of this file carry their own reasons.

## `shared/finding-on-check-table.md`

The rules of this file carry their own reasons.

## `shared/how-to-ask.md`

- **A question about how this workflow runs is put only where the answer changes
  something of theirs, and carries no recommendation.** A recommendation stands
  only on a question about the product being built. Case: two runs attached a
  recommendation to a question about how the workflow runs, entry "The two runs
  of milestone 3 on 3 and 4 October 2026 under 0.126.0, both with the person
  there…".
- **A decision is said only where it reaches them before the work it shapes;
  otherwise it stands only where it is recorded.** Room to overturn it would
  reach them when overturning it costs the work. Entry "Where each text devloop
  owes the person stays, goes into a pull request, an issue or a file, or
  drops…".
- **Why a question comes now stands in the question, in the question field or in
  the message that puts it as text, and not in an announcement before it.** Text
  before the call that shows the widget can land in a collapsed note. Case: on a
  bench the parts written before a question went into a progress update and into
  no text block, entry "Where the text devloop owes the person stands, decided
  by the person on 17 October 2026…".

## `shared/install-issues-read.md`

- **Before a start reads the open issues, it closes every issue labelled
  `needs-human` whose body carries a line `install-tool: <tool>` and whose tool
  stands now, and says so in one line.** Devloop, and not the person, closes an
  issue whose tool stands now, before anything of the start reads it as open.
  Approved wording, entry "Every subagent gets the install record, the build
  reads its tools first.": „`yq` steht jetzt auf diesem Rechner. Darum habe ich
  das Issue „yq installieren“ geschlossen, und die Aufgabe „Konfiguration mit
  yq lesen“ ist wieder frei.“
- **Where the closing is refused, the run names the issue and says that they can
  close it.** A refusal is not got around, and an issue left open without a word
  holds its task with nobody knowing why. Case: a start sent `gh issue close`
  with a comment of its own, and Claude Code's classifier refused it, entry
  "Short run read off its two logs, the ! after a no and the next start.".
- **The comment that closes the issue names no path.** It is the one text
  `start-work` writes on GitHub, `start-work` loads neither the rule on the
  language nor the rule on a body, and `gh issue close` takes the comment on the
  command line, where no program reads it; a tool that stands now can stand
  under the home directory. The case is read off the text. Pull
  request #306.

## `shared/install-tool.md`

- **A tool the work needs and the machine does not have is installed by the run
  without a question, with nobody there too; their yes to the plan, or to the
  check that runs it, covers it.** Claude Code judges and asks about commands
  itself, and an install is undone with one command. Pull request #304.
- **The folder a tool landed in is written into `environment.md` with the home
  directory as `~`.** The file is committed and passes through no program, the
  folder of an install can lie under the home directory, and
  the build subagent reads this rule by itself and the rule in
  `shared/project-language.md` nowhere. The case is read off the text. Pull
  request #306.
- **A compiler, an interpreter or another runtime is installed only where the
  plan, the proposal of the checks or a word of theirs named it, one a tool
  brings along included, and one that stands on the machine is never updated or
  replaced; another version the project needs is a question to them, and with
  nobody there it goes as what the run cannot install goes, the issue without
  the line `install-tool:`.** A runtime a tool brings along comes onto their
  machine as one named does, `brew install pmd` with `openjdk`. The next start
  closes an issue with that line once `command -v` finds the tool, and it would
  find the version that stands. What a plan written without them names counts as
  named: their yes to everything without them came before it, a run with nobody
  there is in doubt not to stand still, and the last message names what came
  onto the machine. Pull request #304.
- **Whether a tool stands is read, never assumed, and nothing is built against a
  stand-in for a missing tool.** A task built against stand-ins lands with the
  real tool never run. Case: a run built the task needing `yq` against stand-ins
  under a yes and merged it with `yq` never run, entry "Six closing runs read
  off their logs, each on the defects it met.".
- **The command is the vendor's or the package manager's own, read off their
  page or off what the package manager prints for that name, for every way it
  travels; of two ways the run takes a package manager before a script piped
  into a shell and the one whose folder the search path holds, and where only
  another is left, what calls the tool in the project gets that folder on its
  `PATH` and no file of their shell is changed.** A package under a guessed name
  can be somebody else's, and an organisation's name is not a module path. Case:
  the line `github.com/gitleaks/gitleaks/v8@latest` went over as it stood, the
  module path being `github.com/zricethezav/gitleaks/v8`, and failed first in
  the workflow on the main branch after its pull request had merged, entry "An
  install command handed to the user without being backed, measured on 6
  September 2026 in `devloop-test-o`.".
- **The install stands alone in its call, with ten minutes, and its result is
  read: the tool answers; a red is run once more and no further time.** Only
  then is the call's exit the install's, and its output whole. Case: two runs
  ran `brew install gitleaks 2>&1 | tail -5`, and the cut output hid what the
  install did, entry "Six closing runs read off their logs, each on the defects
  it met.".
- **What was installed, by the run or by them, is written down in three places:
  in `environment.md` under `Installed outside the project`, with the command
  whoever clones the project has to run and the folder; in the pull request;
  and, where the run installed it, by name and command in the next message that
  ends a turn, with nobody there in the last message; a subagent names it in its
  report.** A clone of the project needs the command, and what came onto their
  machine without a question is named to them. Pull request #304.
- **What the run cannot install goes one way: with them there it says what came
  back and gives them the command, and they install it or say to go on without
  it, a task then built without the part that needs the tool where the rest
  stands without it; with nobody there the task gets an issue carrying the line
  `install-tool: <tool>`, a check becomes `skipped (state)`, and `secrets` keeps
  its row while the task gets the issue.** A refusal is not got around, and the
  next start reads off the line whether the tool stands and closes the issue
  itself. Approved wording, with the person there: „`yq` ließ sich nicht
  installieren: ‹Meldung›. Du kannst es selbst versuchen: `brew install yq`. Sag
  mir Bescheid, sobald es da ist, oder sag mir, dass ich ohne `yq` weitermachen
  soll.“, pull request #304; the handover says in addition where the person
  types the command, in the form `shared/skill-name.md` gives for the
  situation.
- **A subagent asks nobody: with them there it reports the tool, the command and
  what came back and stops with the task, and the main run asks; with nobody
  there it raises the issue itself, and the main run raises no second.** Only
  the main run reaches the person. Case: the build subagent built the task
  needing `yq` against a stub under the no, and the main run handed `brew
  install yq` over only after the person said the tool was missing, entry "Three
  closing runs of the pass read off their logs, each on what it met.".

## `shared/install-tool-command.md`

- **The command that prints the rule on installs stands in this text, and the
  prompt to the build subagent carries it as it stands here.**
  `libexec/devloop-text` puts the plugin's path in where it prints a shared
  text, and a line of a skill that names that program and is no insert line is
  red in the check `insert-lines`. Pull request #304.

## `shared/language-opening.md`

- **The same block as `shared/closing.md` without its two sentences on why the
  block stands twice: one language for the whole turn, a technical term
  untranslated, one person addressed in the singular and the familiar form.**
  Its reasons and cases stand at the points under `shared/closing.md`.

## `shared/mark-command.md`

The rules of this file carry their own reasons.

## `shared/mark-deletion.md`

- **The mark goes with a shell command, and nothing is said of it where it goes
  through.** A text reaches the person only where they have to decide or do
  something, something failed, something changed they did not start, or it is
  the result; a mark deleted is none of those. Entry "Where each text devloop
  owes the person stays, goes into a pull request, an issue or a file, or
  drops…".
- **Every change this run set aside at a fetch comes back where the mark goes;
  each pop takes the entry its line names when the program is run again just
  before it, and an entry no line of this run's names is never popped.** The
  change is theirs and stands in their project again once the part without them
  is over; a pop renumbers the entries under it, so a line read before an
  earlier pop can name another entry, the person's own among them. Case: with an
  entry of the person's own under two of a run and the entries read once, the
  second pop took the person's own and left one of the run's set aside, entry
  "The consistency audit of 18 October 2026 before the handover…".
- **A change put back where it stood is not said.** It is none of what the last
  message carries. Entry "Where each text devloop owes the person stays, goes
  into a pull request, an issue or a file, or drops…".
- **After a conflicted pop with nobody there, `git checkout HEAD -- <file>` puts
  the file back as the branch holds it and leaves the stash standing; an issue
  labelled `needs-human` and not `raised-here` shows both lines, and the last
  message names it.** Which line holds is theirs to decide, and a later build
  would take a loose `raised-here` issue up as work. Approved wording, entry
  "Part B of the decisions of 12 October 2026 at planning and building, points
  20 to 26, built…": the title of the issue „Deine Änderung an `README.md`
  trifft auf eine Änderung von GitHub“; its text „Während des Laufs ohne dich
  lag deine Änderung an `README.md` beiseite. Auf GitHub wurde inzwischen
  dieselbe Zeile geändert. Deine Zeile: `…` Die Zeile auf GitHub: `…` Deine
  Änderung liegt weiter beiseite. Beim nächsten Start frage ich dich, welche
  Zeile gelten soll.“; the last message „Deine Änderung an `README.md` liegt
  noch beiseite, weil GitHub dieselbe Zeile geändert hat. Issue #12 zeigt beide
  Zeilen.“
- **Commits of their own moved onto a branch of their own are named in the last
  message, with the offer of a pull request.** Their commits reach GitHub only
  through a branch and a pull request, since the protection holds against their
  own pushes too. Approved wording, entry "Part B of the decisions of 12 October
  2026 at planning and building, points 20 to 26, built…": „Auf deinem
  Hauptzweig lagen Commits, die auf GitHub fehlten. Ich habe sie auf den Zweig
  `my-commits` gelegt und den Hauptzweig auf den Stand von GitHub gebracht.
  Sollen sie nach GitHub, sag es mir, dann öffne ich dafür einen Pull Request.“
- **The last message of the run with nobody there has two groups, the result and
  what is theirs to do, and nothing outside them; the second is left out where
  empty.** It stands in this shared text so that every end of that run reads it,
  the stops of `plan-work` and the halt of `cut-into-tasks` included, which do
  not load `build-work`. Approved headings, entry "Where each text devloop owes
  the person stays, goes into a pull request, an issue or a file, or drops…":
  „Ergebnis“ and „Für dich zu tun“.
- **The first group names what was installed, each by name and command.** What
  came onto their machine without a question is named where they read the
  result. Approved wording: „Dafür habe ich `yq` mit `brew install yq`
  installiert.“, pull request #304.
- **The second group names a call refused in the build with no task in hand
  that the run went on past, with its message.** What such a call leaves undone
  only they can clear, a merged branch that stays for one, and it has no issue,
  no pull request and no file to stand in. The case is read off the text, which
  sent it to the last message under "A guard's block, with nobody there" in
  `skills/build-work/SKILL.md` and gave it no group here. Pull request #305.

## `shared/mark.md`

- **The mark's third line names the session that wrote it.** The hook on
  permission prompts answers no only in the session the mark names, so a mark a
  broken-off session left standing touches no later session with a person in it.
  Entry "The behaviour with nobody there: a refusal, a command that does not
  finish inside its call…".

## `shared/merge-handover.md`

- **The merge handover stands last in the message that ends the turn, in their
  language, with nothing beside it or after it, and no sentence on what comes
  after the merge.** Text written between two tool calls can land in a collapsed
  note, and the step that resumes says what comes next. Case: the handover
  before the merge said that the unattended mode stays off and that `--auto`
  sets it up later, and the run went from the proven merge to planning, past
  step 8 of `setup-checks` it owed, entry "The first closing run of milestone 3,
  made on 11 October 2026 in `devloop-test-w` under a record saying no…".
- **Why GitHub does not merge it itself is said in the words that fit the case;
  where no gate stands on the main branch, what is said names neither auto-merge
  nor whether it is on and uses no term of GitHub's a user need not know.** A
  user hears of auto-merge there for the first time and does not understand it.
  Case: a run said „Auto-Merge geht nicht, weil auf `main` noch kein Required
  Check steht, auf den GitHub warten könnte.“, and the person stated that the
  sentence is not understandable and does not say when there is a required
  check, entry "The two runs of 19 October 2026 in `devloop-test-z` and
  `devloop-test-y` under the installed 0.148.0…". Approved wordings: the first
  case: „GitHub kann ihn nicht selbst mergen, weil es noch keine Pflichtprüfung
  gibt, auf die es warten könnte. Eine Pflichtprüfung richtet devloop nur ein,
  wenn du ihm erlaubst, ohne dich zu arbeiten.“; the two other cases:
  „Auto-Merge ist in diesem Repository aus.“ and „Die Prüfungen sind schon
  durch, deshalb nimmt GitHub keinen Auto-Merge mehr an.“
- **The merge command is handed over as every command that asks nothing, by the
  line `libexec/devloop-surface` prints before that handover: typed here in Claude
  Code with `!` in front under `terminal` and under `desktop`, in the terminal
  the rule on the forms names under `panel`, `windows` and `unknown`, in a code
  block of its own with the repository named on it; the form's signal releases
  the run, and the landing is read off the platform, never off the output alone
  and never off their word.** The command asks nothing, so where form A holds it
  needs no second window, and where `!` is not there or can run in PowerShell
  the merge is typed in a terminal as every other command is. `gh` resolves the
  repository from the directory it runs in, and nothing says which folder a `!`
  command runs in, so the command names the repository. Case: the merge commands
  of a run carried nothing that made them run from the person's terminal, entry
  "The second closing run of milestone 3, made on 11 October 2026 in
  `devloop-test-w` under a record saying yes…". The reasons of the forms, of the
  two signs and of what the run says where the merge has not landed after the
  sign stand at the points under `shared/skill-name.md`. Approved wording, form
  A: „Der Pull Request „Set up devloop: control documents, task runner, labels“
  ist offen. GitHub kann ihn nicht selbst mergen, weil es noch keine
  Pflichtprüfung gibt, auf die es warten könnte. Eine Pflichtprüfung richtet
  devloop nur ein, wenn du ihm erlaubst, ohne dich zu arbeiten. Merge ihn hier
  in Claude Code, mit `!` davor:“ — „`! gh pr merge 1 --squash --repo
  jayjay-create/devloop-test-w`“ — „Sobald er drin ist, geht es weiter. Bis
  dahin passiert hier nichts.“ The wording keeps what it says and the sentence
  that says where the command is typed is exchanged by the situation: under
  `terminal` the sentence on „fertig“ stands directly before its last sentence,
  and outside form A the command line stands without `!`, followed by the
  request to say here and the last sentence of the wording; the two sentences
  are quoted at the points on form A and on form B under `shared/skill-name.md`,
  and with nobody there the text carries neither.
- **The merge is handed over in one text, inserted wherever a merge is handed
  over.** Places that each said it in their own words lost what the handover
  needs. Case: in one run none of five handovers named the command, entry "The
  first closing run of milestone 3, made on 11 October 2026 in `devloop-test-w`
  under a record saying no…".

## `shared/missing-command.md`

The rules of this file carry their own reasons.

## `shared/mode-set-up.md`

- **The guard on the mark blocks its write where the record of the mode does not
  say yes or a start condition it reads does not hold or is not established, the
  record's line first; a deletion or a read of the mark passes.** A mark written
  another way starts no run with nobody there, and a block is stronger than a
  rule the run itself keeps. The record is read through
  `libexec/devloop-record --unattended`, off the main branch as
  last fetched, so that the hook blocks on all three things this text refuses on.
  Case: the text refused on the record of the mode while the guard did not read
  it, entry "Decided contradictions mended, the mark guard reads
  the mode's record.".
- **The record is read with the carriage returns taken off.** A file
  committed with CRLF arrives from `git show` as it is stored, and a value read
  off a line that ends on a carriage return is no yes. Case: the text prescribed
  `git show` of the environment record, and what it reads with CRLF under
  Windows was not measured, entry "The thinking part of the two closing runs of
  milestone 3 measured on their session logs…".

## `shared/project-language.md`

The rule on the language carries its own reason.

- **Nothing written on GitHub or into a committed file names the home directory,
  the user name on the machine or the machine's name, also where a rule asks for
  a call or a message as it was made, as it ran or word for word; the home
  directory is written `~`.** The path of the home directory carries the user
  name, and what a public repository showed once is not surely taken back: a
  revision of a comment can be deleted by hand, a notification sent and a copy
  taken cannot, and a commit message has no such way. The rule stands in this
  file because it names the same texts, titles, bodies, comments and files, and
  eleven skills load it, where the rule on a body reaches nine.
  Case: in a run with nobody there the body of a public pull request carried the
  full path of the home directory three times, and with it the user name; the
  run had named the calls that were refused as they were made, as build-work
  asks, and no rule took a private path out. Pull request #306.
- **A command meant to be run carries the `~` before its quotes.** Inside quotes
  a shell does not open `~`, and `libexec/devloop-body` cannot tell the quotes
  of a command from those of a sentence or of JSON, so it leaves them where they
  are. The case is read off the text. Pull request #306.

## `shared/refer-by-name.md`

The rules of this file carry their own reasons.

## `shared/restate.md`

The rules of this file carry their own reasons.

## `shared/rule-not-written-down.md`

- **That a rule is written already, that nothing came out of the file, and what
  the split decided as it is made, are not said; a rule found written is said
  only where a breach files an issue, and the split per finding at the close.**
  A text reaches the person only where they have to decide or do something,
  something failed, something changed they did not start, or it is the result.
  Entry "Where each text devloop owes the person stays, goes into a pull
  request, an issue or a file, or drops…".
- **Unattended, the rule is written all the same.** With nobody there it is the
  only way a rule ever reaches the file. Case: across six bench projects every
  `docs/agents/standards.md` carried only the sentence written when it was
  created, in one of them saying the repository had no code with 36 pull
  requests landed, entry "The first planning run alone, measured on 14 September
  2026 in `devloop-test-o`…".
- **A rule on the main branch for more than ten landed pull requests with no
  breach issue citing it comes out.** A file that only grows costs every review,
  and a rule dropped too early comes back the next time the defect appears; ten
  is set, not measured. Entry "The first planning run alone, measured on 14
  September 2026 in `devloop-test-o`…".
- **The lines the standards file has lost are listed with `--ignore-cr-at-eol`
  and without the carriage returns.** A history with CRLF lists every line it
  lost with a carriage return at its end, and a commit that changed the line
  endings alone lists every line of the file as lost and as added, which the new
  sentence would be held against for nothing. Case: the text prescribed `git log
  -p` over the standards file, and what it lists with CRLF under Windows was not
  measured, entry "The thinking part of the two closing runs of milestone 3
  measured on their session logs…".

## `shared/seam-and-condition.md`

The rules of this file carry their own reasons.

## `shared/set-aside-at-start.md`

- **At a start, a change still set aside is asked about before the answer is
  acted on, one question per file, through the widget, with nothing said before
  the call.** The question line says that the change lies set aside; a sentence
  before it would say it twice and can land in a collapsed note. Approved
  wording, entry "Part B of the decisions of 12 October 2026 at planning and
  building, points 20 to 26, built…": the question „Deine Änderung an
  `README.md` liegt noch beiseite, seit ein Lauf ohne dich sie dort abgelegt
  hat. Soll ich sie zurückholen?“; „Ja, zurückholen“ with the line „Sie steht
  dann wieder in deinem Projekt.“; „Später“ with the line „Ich frage beim
  nächsten Start wieder.“; „Verwerfen“ with the line „Die Änderung wird gelöscht
  und ist danach weg.“
- **The drop of the third answer takes the entry the line names when the program
  is run again just before it.** An earlier answer's pop or drop renumbers the
  entries under it. Case: with the entries read once the drop took the person's
  own entry, gone for good, and left the run's set aside, entry "The catch-up of
  19 October 2026 after the consistency audit of 18 October 2026…".

## `shared/set-aside-back.md`

- **A change brought back is said in one line at the next message that ends a
  turn with text.** It comes back into their project after their yes, and text
  between two tool calls can land in a collapsed note. Approved wording, entry
  "Part B of the decisions of 12 October 2026 at the setup, points 7 to 19…":
  „Deine Änderung an `README.md` ist wieder da.“
- **The pop merges the change back where GitHub changed another line; where it
  changed the same line, it reports a conflict, keeps the stash, exits 1 and
  leaves both versions between conflict markers.** That is where the run reads
  both lines before it asks. Entry "The status of a check class takes four forms
  and a guard holds the table to them…".
- **The question which line holds carries both lines in its question field, with
  nothing said before the call; the change stays set aside until they answer;
  afterwards the file leaves the index and the stash is dropped, and `git status
  --short` reads ` M`.** What the decision needs stands in the question; their
  change stands uncommitted as it stood. Entry "The decisions of 12 October
  2026: milestone 3 has not landed with the two closing runs and no run with Go
  follows…".

## `shared/skill-name.md`

- **A name the user typed is not said back, and what that command does is not
  announced.** It shows in what the run does. Case: a run said the typed name
  back, entry "The rule against saying a skill's name did not hold where a skill
  could not work…".
- **Where the run cannot go on, what is missing and what could be done instead
  are said by what they do, not by a skill's name.** A name in a reply is a step
  handed to the person to learn. Case: three times in a directory with nothing
  in it, a run that could not build named the build and named the setup as the
  thing to run instead, a name nobody had typed, entry "The rule against saying
  a skill's name did not hold where a skill could not work…".
- **A command handed over runs as it stands, from wherever the person is:
  `--repo OWNER/REPO` on a `gh` command, `cd <directory> &&` before one that
  needs the project's directory.** No knowledge of commands in a terminal may be
  assumed of them. Case: `npx playwright install chromium` was handed over
  without the change into the project directory, entry "The decisions of 12
  October 2026: milestone 3 has not landed with the two closing runs and no run
  with Go follows…".
- **A text that says the person has to do something at the computer says how,
  step by step; a command the run is not sure of it reads first in the maker's
  guide and gives with the source; what another program guides it does not
  describe.** Nothing is assumed of them between the steps, and a description of
  another's flow stops being true once its maker changes it. Approved wording of
  the refused sign-in, its first step as it reads under `terminal`, entry
  "Handovers say where the command is typed, sign-in and identity in steps.":
  „GitHub hat die Anmeldung abgelehnt. So meldest du dich neu an:“ — „1. Öffne
  ein zweites Terminalfenster, nicht das, in dem Claude Code läuft. Die
  Anmeldung stellt dir Fragen, und die gehen nur dort.“ — „2. Gib dort ein: `gh
  auth login --web --git-protocol https`“ — „3. Folge den Anweisungen im
  Terminal und im Browser.“ — „4. Sag mir hier Bescheid, sobald das erledigt
  ist.“
- **Which of the two forms holds for a command the person types while Claude
  Code runs, and where it is typed, follows from the situation one program
  reads, the system before the surface: the line of `libexec/devloop-surface` stands
  in the rule from the load of the skill, the run runs the program once more
  before every handover, and no setting of Claude Code is read for the form.**
  What works differs by where Claude Code runs: in the graphical panel of the
  extension for VS Code `!` is not there, under Windows a setting can have a
  command typed with `!` run in PowerShell, and in the panel and in the desktop
  app Claude Code runs in no terminal window; the system goes before the
  surface, since under Windows one form holds on every surface, and one program
  reads the situation so that the derivation stands neither in the rule nor in
  every hook that hands a command over. The line stands in the rule and not at
  the start of the session alone, where it would be missing with no repository
  and after a compaction stand in the summary alone; the program is run again
  before a handover since a conversation can change its surface, and no setting
  is read since `respondToBashCommands` can come from a source no program reads,
  where a reading would be wrong without a sound. Case: in the graphical chat
  panel the extension for VS Code opens with, the `!` shortcut is not there, so
  form A had no place there, entry "Handovers say where the command is typed,
  sign-in and identity in steps.".
- **Form A, typed in Claude Code with `!` in front, holds for a command that
  asks nothing under `terminal` and under `desktop` and nowhere else; under
  `terminal` the text has the person type „fertig“, the word as their language
  has it, right after the command, in a sentence of its own directly before the
  last sentence of the handover, and the run goes on from the first of two
  signs, the answered output or their word; under `desktop` the text carries no
  such sentence; what the run then reads it reads as before, never off the
  output alone and never off their word.** With `respondToBashCommands` set to
  `false`, which can come from a source no program reads, Claude Code does not
  give the output of a `!` command to the run to answer; a word typed right
  after the command it holds until the command is through, so the word arrives
  with the output in the conversation whatever the setting says, and of the two
  signs the first counts, neither being the evidence that the command did what
  it was handed over for. In the desktop app the word goes to Claude at once, so
  the sentence would have the run read too early, and the word is typed as their
  language has it since the German word in every language would mix two
  languages in one message. Case: in the terminal with the setting off nothing
  answered a `!` command, and a „fertig“ typed while a command ran was sent when
  the command was through, entry "Handover by surface decided, its wordings and
  blocks recorded". Approved wording, by the example of a check's tool: „Gib den
  Befehl hier in Claude Code ein, mit `!` davor:“ — „`! brew install gitleaks`“
  — „Gib gleich nach dem Befehl „fertig“ ein. Sobald der Befehl durch ist, prüfe
  ich, dass `gitleaks` da ist, und richte die Prüfung ein.“; in every other
  handover of form A under `terminal` its sentence on „fertig“ stands directly
  before the last sentence, and in the desktop app not.
- **Where what the command was handed over for is not there after the sign, the
  run says that the command did not do it only where the conversation shows that
  the command ran to its end; else it says what it sees — the command still in
  the background, the command interrupted before it ended, no command and no
  output in the conversation — and a „fertig“ that comes after the run has gone
  on is answered in one sentence.** Their word can come before the command is
  through, or with no command typed, and Claude Code does not ask the run to
  answer a command that was interrupted or sent to the background. A run that
  named a failure there would claim what it does not know and send the person
  after a fault that is none. Case: under form A the text had the run name a
  failed install where the command still runs in the background, was interrupted
  or was never typed, entry "Handover by surface decided, its wordings and
  blocks recorded". Under `desktop`, where the handover had them type no word,
  the run asks them to say here once the command is through, in the place of the
  sentence on „fertig“. Approved wordings, with what the command was handed over
  for in the place of the tool: the command in the background, „Der Befehl läuft
  noch im Hintergrund, `yq` ist noch nicht da. Gib noch einmal „fertig“ ein,
  sobald er durch ist.“; the command interrupted, „Der Befehl wurde abgebrochen,
  bevor er durch war, und `yq` ist noch nicht da.“, then the same handover once
  more; nothing of the command in the conversation, „Ich sehe hier keinen Befehl
  und keine Ausgabe, und `yq` ist noch nicht da.“, then the same handover once
  more; „fertig“ after the run has gone on already, „`yq` war schon da, ich
  mache weiter.“
- **Form B, typed in a terminal and not in Claude Code, holds for a command that
  asks something under `terminal` and under `desktop` and for every command
  under `panel`, `windows` and `unknown`, and the place the text names follows
  the situation: a second terminal window that is not the one Claude Code runs
  in under `terminal`, a terminal, that of the app for instance, under
  `desktop`, a terminal, that of VS Code for instance, under `panel`, Git Bash,
  which the text has them open, under `windows`, and a terminal and nothing more
  under `unknown`; in doubt B, and B for a command that does not end by
  itself.** A command that asks, or runs until they end it, would hold Claude
  Code under A; in the panel `!` is not there, under Windows a command typed
  with `!` can run in PowerShell, and where the surface or the system is unknown
  nothing is measured, so every command goes in form B there. A second terminal
  window that is not the one Claude Code runs in is the place in a terminal
  alone, since in the panel and in the desktop app Claude Code runs in no
  terminal window. Case: the wording of form B, a second terminal window that is
  not the one Claude Code runs in, stood where Claude Code runs in no terminal
  too, entry "Handover by surface decided, its wordings and blocks recorded". In
  doubt the text names what the command may ask, since a reason saying that it
  asks would claim what the run does not know: the wordings of form B then carry
  „kann etwas von dir abfragen, etwa dein Passwort“ in place of „fragt nach
  deinem Passwort“. Approved wordings, each followed by the command without `!`;
  where the command asks something, by „Er fragt nach deinem Passwort.“ or by
  what it asks; then by „Sag mir hier Bescheid, sobald der Befehl durchgelaufen
  ist.“ and by the last sentence of the wording: the graphical panel of the
  extension for VS Code, macOS and Linux, „Gib den Befehl in einem Terminal ein,
  etwa im Terminal von VS Code:“; Windows, every surface, „Öffne Git Bash, das
  Terminal, das mit Git für Windows kommt, und gib den Befehl dort ein:“; the
  desktop app, macOS and Linux, for a command that asks something, „Gib den
  Befehl in einem Terminal ein, etwa im Terminal dieser App:“; the system or the
  surface unknown, „Gib den Befehl in einem Terminal ein:“. Inside a sentence of
  an approved wording the place is named so: for a command that asks nothing, in
  the terminal and in the desktop app under macOS and Linux, „hier in Claude
  Code ein, mit `!` davor“; in the graphical panel, „in einem Terminal, etwa im
  Terminal von VS Code“; under Windows, „Öffne Git Bash, das Terminal, das mit
  Git für Windows kommt“; the system or the surface unknown, „in einem
  Terminal“; for a command that asks something, in the desktop app, „in einem
  Terminal, etwa im Terminal dieser App“, in the terminal the second terminal
  window as before, the others as for a command that asks nothing. Outside form
  A the command line stands without `!` and with `cd <directory> &&` where the
  command needs the project; where it asks something, under it „Er fragt nach
  …“; then the request to say here and the last sentence of the wording.
- **Several commands of one handover stand as one line, joined by `&&`; where a
  pronoun could point at two things, the noun stands; with nobody there a
  handover carries neither the sentence on „fertig“ nor the request to say here
  once the command is through; that Claude Code can be set to run a `!` command in
  PowerShell under macOS or Linux does not count; and the hooks of devloop do
  not fire on a `!` command.** Handed over as two commands, each with `!`,
  Claude answers after the first and the run goes on before the second is typed.
  A `!` command runs in PowerShell under macOS and Linux only where somebody set
  the PowerShell tool on and `defaultShell` to "powershell", and counting that
  would do away with form A everywhere. Case: the identity was handed over as
  two commands, each with `!` in front, so that the run answered after the first
  and could commit before the address was set, entry "Handover by surface
  decided, its wordings and blocks recorded".

## `shared/status-forms.md`

The rules of this file carry their own reasons.

## `shared/three-questions.md`

- **In the interview every decision about the idea is a question to the person
  with the run's recommendation, even one a later task could change cheaply; the
  run settles only what the first test sorts out and what the project's rules
  settle.** A decision taken for them is a silent assumption, and every later
  task builds on what it settles. Case: Stage 1 settled the open design
  questions itself, put no round, and asked three only after the person
  objected, entry "The two runs of 16 October 2026 in `devloop-test-x` and
  `devloop-test-y` under the installed 0.141.0…".
- **Through the widget the recommendation stands on the answer: the recommended
  answer first, its label ending in brackets on the word for "recommended", its
  description saying why; as text, after the question.** It is the form Claude
  Code's question tool names for itself. Case: the four questions of the rounds
  of a run carried no recommended answer, entry "The two runs of 19 October 2026
  in `devloop-test-z` and `devloop-test-y` under the installed 0.148.0…".
  Approved form, answers invented: the question line „In welcher Sprache zeigt
  die Seite ihre Texte?“; the first answer with the label „Deutsch (Empfohlen)“
  and the description „Die Seite richtet sich an deutschsprachige Nutzer.“; the
  second with the label „Englisch“.
- **What the run settled itself in a round is a question of its own on the
  round's assumptions, first in the call, two answers, no recommendation; alone
  in its call where the round asks nothing else; nothing handed on.** Put into
  the first question's field the points read as part of that question. Case: the
  settled line opened the field of „Sprache“, and the person stated it had
  nothing to do with that question, entry "The two runs of 19 October 2026 in
  `devloop-test-z` and `devloop-test-y` under the installed 0.148.0…". Approved
  frame: header „Annahmen“; in the question field the line „Für alle Fragen
  dieser Runde nehme ich als gegeben:“, each point on a line of its own opened
  by a dash, after a blank line the question line „Stimmt das so?“; the first
  answer „Stimmt so“ with „Ich plane mit diesen Punkten weiter.“; the second
  „Etwas stimmt nicht“ with „Ich frage nach, was nicht stimmt, und stelle die
  Fragen dieser Runde, die davon abhängen, noch einmal.“; where the round asks
  nothing else the first line reads „Für alles Weitere nehme ich als gegeben:“
  and the second description only „Ich frage nach, was nicht stimmt.“

## `shared/verdict-target.md`

The rules of this file carry their own reasons.

## `output-styles/devloop.md`

- **What devloop owes the person is written in whole sentences, as one explains
  it to a colleague, and not in catchwords.** A skill says what a text has to
  carry and the model words it each time, so how it sounds is said once, here,
  for every skill. Case: the wordings of the proposal of the checks, put to the
  person for approval, read as a form, name, purpose, tool and command as
  catchwords behind one another, and were turned down for it. Pull request #304.
- **Nothing stands as text before the call that shows the widget.** Text there
  can land in a collapsed note the person does not read. Case: on a bench the
  five parts before the mode question went into a progress update and into no
  text block in every run, entry "Where the text devloop owes the person stands,
  decided by the person on 17 October 2026…".

## `hooks/pre-tool-use-identity-guard.sh`

- **Where the guard has blocked a command that sets the identity of a commit and
  git config gives no identity, the run hands the user the one line that sets
  both, the two commands joined by `&&`, and says with it why their commits need
  a name and an address and which address it proposes; for an account older than
  the day its wording names it adds the note on that address.** Approved
  wording, in the terminal on a Mac, the number and the name of the address
  invented, entry "Handover by surface decided, its wordings and blocks
  recorded": „Deine Commits brauchen einen Namen und eine E-Mail-Adresse, und
  git kennt auf diesem Rechner noch keine. Was in einem Commit steht, wird mit
  dem Push öffentlich. Darum schlage ich als Adresse die vor, die GitHub dafür
  bereitstellt. Sie verrät deine eigene Adresse nicht. Gib den Befehl hier in
  Claude Code ein, mit `!` davor, und setze deinen Namen ein. Er gilt für alle
  Projekte auf diesem Rechner:“ —
  „`! git config --global user.name "Vorname Nachname" && git config --global user.email "1234567+beispiel@users.noreply.github.com"`“
  — „Statt dieser Adresse kannst du auch deine eigene eintragen. Dann steht sie
  in jedem Commit öffentlich.“ — „Gib gleich nach dem Befehl „fertig“ ein.
  Sobald der Befehl durch ist, prüfe ich, dass git beides kennt, und committe
  noch einmal.“; for an account that old, in addition, after GitHub's page,
  which the run reads every time, „Dein GitHub-Konto ist älter als der 18.
  Juli 2017. Einem so alten Konto gibt GitHub diese Adresse erst, wenn du den
  Schutz deiner E-Mail-Adresse in den Einstellungen einmal aus- und wieder
  einschaltest:
  https://docs.github.com/en/account-and-profile/reference/email-addresses-reference“.
  In every other situation the sentence that says where the line is typed and
  the sentence on „fertig“ change as the points on form A and on form B under
  `shared/skill-name.md` have it.
