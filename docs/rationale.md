# Reasons and approved wordings of the loaded texts, and the approved wordings of the hooks' texts to a user

This file holds the reasons for the rules of the texts devloop loads into a
session — every file under `skills/`, `shared/` and `output-styles/` — and the
wordings the person approved for texts a user sees, word for word in the
language they were approved in. It also holds the approved wordings of the
texts a hook under `hooks/` has the run give a user, under the hook's file and
without the reasons of its code, which stay in its comments. It is read by
whoever works on devloop and loaded into no session. The files follow in the
order of `.claude-plugin/plugin.json`, each skill's `SKILL.md` before its other
files, then `shared/`, then `output-styles/`, then the hooks in the order of
their file names; inside a file the points follow its headings as the file
writes them, and a file with no heading of its own, a hook among them, has its
points directly under its path. What a point carries,
`docs/skill-conventions.md` says under "Where something is written"; a point of
a hook says in its bold sentence when the run says the text, hands it over or
has the user type it.

## `skills/start-work/SKILL.md`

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
  idea comes before the setup begins, and a setup answered through buttons
  writes nothing the language could show in, so without the question the run
  would guess; an idea that shows no language shows none, and the reason that a
  run with the idea in hand cannot follow a question on what to build meets a
  question on the idea alone; a widget would have to guess which languages it
  offers, and the rule to answer in the language the user writes in would read
  "German" as English. Approved wording of the question: "Nothing in this folder
  shows which language you write in. Which one should I use? You can simply
  answer in it."
- **The introduction covers where it ends up, one promise, nothing to remember,
  and that asking gets an explanation; in the run's own words, and closing on
  the fixed line.** A model paraphrases a fixed paragraph and covers a list of
  points; the closing line is a signature, which it transcribes. Approved
  wording: „Am Ende steht Code, der gebaut, geprüft und gemerged ist. Du bringst
  nur eine Idee mit, den Rest führe ich. Merken musst du dir nichts, keine
  Befehle und keine Schritte. Und wenn du irgendwann wissen willst, was gerade
  passiert, frag einfach.“ / „devloop - from idea to built.“, and at the end
  stands the question what is to be built.
- **At `set up in part` without an idea, the question what they would like to
  build is asked without the introduction and ends the turn; the setup of step 4
  follows once the idea stands.** The question hangs on the idea not having come
  with the command, and not on the introduction, which stays only where nobody
  has been here; a run that reaches the setup and the planning with no idea in
  hand has nothing to plan.
- **Before the in-flight query the start goes by the text inserted there, and an
  open issue the query lists that carries the line `install-tool:` is named as
  an issue that holds a task up is.** The query is the first thing of the
  start that reads an open issue, so an issue whose tool stands now is closed
  before the step sees it; what closes it stands under
  `shared/install-issues-read.md`.
- **Every open issue carrying `raised-here` that is the person's to decide is
  asked about before everything else of the step but the offer to land a pull
  request, also where a spec is in flight: one question per issue, the newest
  three in one call, no recommendation; an issue that holds a task up for a
  reason of its own is none of these.** What a review leaves for the person is
  decided by them and by no later run, and a question put first is not lost
  behind work that goes on. Approved wording, at the start: header „Noch offen“;
  question „Aus der letzten Arbeit ist etwas offen: <die Folge in einem Satz>.
  Was soll damit passieren?“; first answer, label „So lassen“, line „Es bleibt,
  wie es ist, und du wirst nicht noch einmal danach gefragt.“, and where the
  issue holds a task up the line „Es wird so gemergt, wie es ist, und du wirst
  nicht noch einmal danach gefragt.“; second answer, label „Ändern“, line „Das
  wird als Nächstes gebaut.“; third answer, label „Später entscheiden“, line „Es
  bleibt offen, und du kannst jetzt etwas anderes bauen.“
- **The in-flight report does not name a draft, a pull request somebody else
  opened, one that closes no issue, or how many there are past three or four; on
  a no to landing it does not say that the pull request stays open.** None of
  these is work of theirs waiting on a decision, and naming them spends the five
  lines on things they neither decide nor do.
- **With nothing of devloop's own in flight, an open issue devloop did not write
  is offered through the widget, in the approved fields; on a yes the planning
  starts from it, on a no the open question what to build follows; an issue an
  app opened and keeps is offered like one a person wrote, at every such
  start.** Whoever writes an issue in the project works along and wants it taken
  up, and the offer leaves the decision with the person; whether devloop wrote
  the issue is all that counts, so Renovate's dashboard, which stays open, comes
  back at every start at which nothing runs, and whoever uses Renovate chose
  that. Approved fields, word for word: "Where: the start, nothing of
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
- **An open pull request of theirs that GitHub does not hold is offered, and the
  offer is a question and a stop; "something in flight means no question" holds
  for a map or a spec alone.** The merge is theirs to do and to decide.
- **A ticket or task of a map or a spec in flight is named and started, with no
  offer to pick it up.** The room to name a different one stands only where it
  reaches them before the work.
### Step 4 — Set up, if it is not set up

- **Nothing is said before `setup-project` is called for checks still open; why
  the check setup comes now opens the message of step 2 of `setup-checks`.** The
  reason belongs with the question it explains.
- **This step reads the state, not the way it was reached: any row `empty` while
  there is code calls the check setup, whatever other rows the table holds.**
  Every way to here gets the same answer, so neither a way nobody named nor a
  table with filled rows beside the empty ones is left waiting.
- **Where no answer is stored on this machine to what the person is there for,
  the question of `setup-project` is put before anything is built.** The answer
  stands in git's configuration and not in the repository, so a new clone and a
  project set up earlier carry none.
### Step 5 — Build it

- **An open pull request GitHub holds already is taken up without a question.**
  It was released at the gate or built where no release was wanted, so its
  landing is decided; asking would put the same decision twice.
- **An issue the person answered with changing it goes to `build-work`, not to
  `plan-work`; one that carries a question of the planning goes to
  `plan-work`.** Its body says what is wrong and how one sees it solved, so it
  needs no spec around it, and planning would stand a fresh candidate beside
  it as an equal choice; a part a planning cut out of its scope was never
  planned.

## `skills/setup-project/SKILL.md`

### Refreshing an existing setup

- **A setup that broke off goes on with what its branch carries.** The branch
  holds the decisions on the checks, the tools and the workflow file, and a
  first setup run over it would ask again and write nine classes `empty` over
  them.
- **A refresh writes the record of the language where none stands on the main
  branch, from the language it runs in, and puts the question on the language
  first where nothing shows it, in the form step 0 puts it; where the record
  stands it asks nothing and writes nothing over it.** A project set up before
  the record existed meets the refresh at its next start, so the record comes in
  there, once; a question whose answer is stored is put where the answer is
  needed, wherever the stored answer is missing; the person's language changes
  with what they write, never with the record.
- **A record of the language whose value is no name of a language stands:
  nothing is asked, nothing is written over it, and the refresh says that the
  record cannot be read, with the program's cause, where nothing changed too.** A record that stands is
  never overwritten, and the program refuses such a value so that it does not
  reach the context of every session on the hook's line; the line then reads
  none, and `start-work` asks the language where nothing shows it, so the person
  meets the question until the record is mended.
- **A refresh takes a section `## Install permission`, `## Dependency
  permission` or `## Unattended mode` out of `environment.md` and names it
  under what changed; a section `## Installed outside the project` stays.** A
  run that met one would take it for holding; nothing reads the first two, and
  what the third recorded is stored with the person, by question 1 of step 4.
- **A refresh reached from the entry point with nothing changed says nothing.**
  There is nothing for the person to decide or do.
- **A refresh writes the `check` target anew in the form of step 6.** The form
  is the same in every project, and a target in an older form is red without
  code, which would hold every pull request once the main branch is protected.
### Step 0 — The language, and the first question

- **Nothing is said before the setup's first question; what is about to happen
  stands in it, in one sentence by how the setup began, and nothing else of what
  it does.** Text before a tool call can land in a collapsed note, and why the
  questions come now is part of what the first question needs. Approved
  wordings: at a first setup that begins with an idea in hand „Bevor ich mit
  deiner Idee anfange, richte ich das Projekt ein.“; where the person typed the
  setup themselves „Ich richte dieses Projekt ein.“
- **The user's language is taken from what is in front of the run where they
  typed nothing but the command, and asked only where their instructions file
  does not show it, no document of the project counting, whoever wrote it:
  first, before anything of the setup begins, in the form the question has in
  step 2 of `start-work`; step 5 writes the language the setup ran in into
  `environment.md`.** A slash command is no language signal, at a first setup no
  record of the language stands, and a first setup that runs in the wrong
  language is the first thing a new user meets; step 4 asks about neither
  language nor tone, the one question on the language being step 0's.
### Step 1 — Explore, change nothing

- **`gh` not signed in: the run says how they sign in, step by step, typed in a
  terminal window of their own.** No setting up gets around it: the sign-in
  needs the person's own account and their own browser. Approved wording:
  „Für die Arbeit mit GitHub braucht devloop dein GitHub-Konto, und auf diesem
  Rechner ist es noch nicht angemeldet. Hast du noch kein Konto, legst du es
  zuerst auf github.com an. So meldest du dich an:“, then „1. Öffne ein
  eigenes Terminalfenster, in dem Claude Code nicht läuft.“, under Windows
  „1. Öffne Git Bash, das Terminal, das mit Git für Windows kommt.“ — „2. Gib
  dort ein: `gh auth login --web --git-protocol https`“ — „3. Folge den
  Anweisungen im Terminal und im Browser.“ — „4. Sag mir hier Bescheid, sobald
  das erledigt ist. Dann richte ich das Projekt ein.“
- **`gh` not installed: the run reads GitHub's guide for the system and hands
  the command over as it stands there, backed, as every command is handed
  over.** A command the run does not know for certain is read at the maker, not
  guessed and not left out. Approved wordings: on a Mac with Homebrew „Für die
  Arbeit mit GitHub braucht devloop das Programm `gh` von GitHub, und auf diesem
  Rechner ist es noch nicht installiert. Gib den Befehl dafür in einem eigenen
  Terminalfenster ein, nicht hier in Claude Code:“ — „`brew install gh`“ —
  „Geprüft mit `brew info gh`: Homebrew bietet gh 2.96.0 an, es landet in
  `/opt/homebrew/bin`.“ — „Sag mir hier Bescheid, sobald der Befehl
  durchgelaufen ist, und schick mir die Fehlermeldung mit, falls eine kommt.
  Dann prüfe ich, dass `gh` da ist, und sage dir, wie du dich bei GitHub
  anmeldest.“; under Debian or Ubuntu the same with the block of the page in
  place of the command, under it „Er fragt nach deinem Passwort.“ and „Geprüft
  an cli.github.com: Das ist die Anleitung von GitHub für Debian und Ubuntu.“;
  where the page gives nothing: „Für die Arbeit mit GitHub braucht devloop das
  Programm `gh` von GitHub, und auf diesem Rechner ist es noch nicht
  installiert. Installiere es, wie cli.github.com es für dein System
  beschreibt, und sag mir hier Bescheid, sobald das erledigt ist. Dann sage ich
  dir, wie du dich bei GitHub anmeldest.“
- **Once `gh` is signed in its version is read, and where it is older than 2.94
  the command that updates it is handed over by the rules for the one that
  installs it; a refresh reads it too.** The commands the setup writes for
  ordering work take issue numbers only from that version on, and an older
  `gh` does not know them, which shows in the middle of a cut or a build.
  Approved wording of the first sentence: „Für die Arbeit mit GitHub braucht
  devloop das Programm `gh` ab Version 2.94, auf diesem Rechner ist Version
  <Version> installiert.“
### Step 2 — The repository on GitHub, before any other question

- **Where no repository stands on GitHub, the question on it comes first and
  alone, and the main branch is put on GitHub before any other question, with
  an empty commit where the project has none.** Whether GitHub offers a
  protection here, and whether the account may set it, is read off the
  repository, and what is asked afterwards turns on that reading.
### Step 3 — Read the protection

- **How the protection is read stands once: whether GitHub offers one off the
  body of `rules/branches/main`, a gate that binds off the gate line of
  `libexec/devloop-start-conditions`, the right to protect off
  `.permissions.admin`; nothing of it is said or written into a file.** One
  reading keeps the setup from finding no gate where the program that writes
  the mark finds one; a 403 also comes from a GitHub CLI locked out of an
  organization, so the body decides and not the status; and a protection
  written down goes stale at its next change.
### Step 4 — Questions

- **What the person is there for is asked once, at the setup, as a choice of
  three, and stored with `git config devloop.presence` as `idea`, `design` or
  `every`.** A decision of the person: the answer is theirs on this machine
  and not the project's, holds in every worktree and needs no commit.
  Approved wording: header „Dabei sein“; question „Wobei möchtest du in diesem
  Projekt dabei sein? Deine Wahl kannst du später jederzeit ändern, gib mir
  einfach Bescheid.“; first answer, label „Nur bei der Idee“, line „Die klären
  wir immer zusammen, denn das kannst nur du entscheiden. Planung, Bau und
  Merge laufen danach automatisch. Was dabei offen ist, wird ohne dich
  entschieden, und du erfährst es am Ende.“; second answer, label „Bei der
  Idee und der Architektur“, line „Ändert sich die Architektur, wählst du
  zusätzlich aus mehreren Entwürfen. Bau und Merge laufen danach
  automatisch.“;
  third answer, label „Bei jeder Entscheidung“, line „Du wirst immer gefragt,
  wenn etwas zu entscheiden ist. Außerdem gibst du jede Aufgabe frei, bevor
  sie gemergt wird.“; in a project that was on GitHub already and whose `main`
  has no protection that binds the account, under the first two answers in
  addition: „Dafür wird `main` geschützt: Änderungen gehen für alle nur noch
  über Pull Requests, auch für dich.“ Beside the sentence of step 0 the fields
  fill thirteen lines with it, the bound for three answers.
- **Where GitHub offers no protection, or the account may not protect the
  branch and no gate binds, the question is not put, `every` is stored, and
  the person is told why.** A question whose first two answers cannot be kept
  has one possible outcome. Approved wordings: where GitHub offers none, „Ohne
  dich geht es in diesem Projekt nicht, weil GitHub `main` in privaten Projekten
  mit deinem Plan nicht schützt. Ändern kannst du das, indem du das Projekt
  öffentlich machst oder zu GitHub Pro wechselst. Es läuft deshalb alles mit dir
  zusammen.“, with GitHub Team in place of GitHub Pro where `gh api
  repos/OWNER/REPO -q .owner.type` answers `Organization`; where the account may not, „Ohne dich geht es in diesem
  Projekt nicht, weil dein GitHub-Konto `main` hier nicht schützen darf. Das
  kann nur jemand mit Admin-Rechten für dieses Repository. Es läuft deshalb
  alles mit dir zusammen.“
### Cut the branch, after the last question and before the first write

- **The person's open changes stay in the tree and out of the branch's
  commits.** Git carries them over the cut, and a commit built from everything
  `git status --short` shows would take them along; in a folder the run made a
  repository of nothing was committed before, and the files in it are the
  project itself.
- **A fresh cut is made from the main branch as the remote holds it: fetch, read
  whether the main branch stands there, switch and fast-forward.** A setup that
  lands by the person's hand may end its session before the fetch after the
  merge, and `git switch main` alone then cuts from the state before it.
### Step 5 — What only this project knows

- **The language the setup ran in with the person stands in `environment.md` as
  a section of its own, `## Language`, one key and one value per line, the
  English name of the language under `language:` and the date under
  `language-recorded:`, written in step 5 at a first setup and by the refresh
  where none stands on the main branch; every later session takes it from there
  where nothing the person has written and no instructions file of theirs shows
  the language, through the line the session-start hook gives the run, read by
  `libexec/devloop-record --language` off the main branch as last fetched;
  the value is the English name in ASCII letters, spaces and hyphens, a letter
  first, at most 40 characters, and the program refuses any other value with a
  cause of its own, the line then reading none with that cause.** Every file
  devloop writes in the project is English, `shared/every-skill.md`,
  decision records, notes, tests and configuration files among them, and it
  marks none of them but the five under `docs/agents/`, so a run cannot tell its
  documents from the person's and no document of the project is a sign of the
  person's language; the language belongs to the person who set the project up
  and does not change from session to session, so a question in every session
  would be the error the question on the language prevents, in another form.
### Step 6 — What every project gets alike

- **What the setup writes into every project alike comes from templates and is
  written by `libexec/devloop-setup-files`; a refresh is due where a template
  has changed.** A run that copies the commands for the tracker by hand can
  change them, and a change of the skill's words changes nothing in a project.
- **A target `check` of the project's own gets another name.** The workflow file
  calls `check`, and a form of its own could let undecided classes through.
- **`check` has one form: red with a class `empty`, or a status in no allowed
  form, and code, green with such a class and no code, and otherwise every class
  that is `filled` and blocking, read off the table.** Red over nothing it would
  hold the setup's own pull request and every change that brings no code, and
  green over undecided classes it would let unchecked code through; read off the
  table, it needs no edit when a class is filled.
- **`.DS_Store` goes into `.gitignore`.** A Mac writes it into a folder the
  Finder shows, and `check` would take it for code and be red in an empty
  project.
- **A refresh is due where what the setup writes has changed, not at every new
  version.** A refresh that changes nothing but the version costs the person a
  pull request, its checks and a merge for nothing.
- **The version marker is written at a first setup and at a refresh alike.** A
  project set up without it reads `none` at its next start and is refreshed for
  it.
- **That seven labels were created, with `needs-human` named as the example, is
  said in one sentence in the message that ends the setup's turn, before the
  merge handover.** Something created that the person did not initiate is said,
  at the end of the turn. Approved wording: „Im Tracker habe ich sieben Labels
  angelegt, mit denen der Stand der Arbeit markiert wird, zum Beispiel
  `needs-human`, wenn du entscheiden musst.“
- **A task is hung under its spec and its blockers are named by options of
  `gh issue create` and `gh issue edit` that take issue numbers.** A link made
  by a mutation needs the node ID of each issue queried first, and a run that
  wraps that query in a function of its own can meet a rule of the person that
  refuses the name.
### Step 8 — Protect the main branch

- **The setup protects the main branch itself, before its own pull request is
  opened, with a check that has never run.** The setup is one pull request that
  GitHub merges, a decision of the person, and a protection requiring a check
  that has not reported yet does not hold a pull request that brings the
  workflow file itself.
- **The protection is set in a new project always, and in one that was on
  GitHub already only where the person chose one of the first two answers;
  where a gate that binds stands, no second is set and no workflow file is
  written, but for a gate that requires `check` while no workflow file stands
  on the main branch.** In a project others work on the protection changes
  how everybody lands a change, which the question says before it is set; and
  such a gate is the one an earlier run of the setup set before its session
  ended.
- **A protection that stands and does not bind is not written over.** What it
  requires is somebody's decision, and the call that sets a protection
  replaces the whole of it.
- **The workflow file installs every tool a blocking check needs, one whose
  absence would only skip tests among them.** A check that skips is green over
  what it did not run.
- **Where the check cannot start, or stays red after three repairs, the run
  takes back the protection this setup set, never one that stood before, and
  says so; one that requires `check` alone while no workflow file stands on the
  main branch counts as this setup's.** A required check that never goes green
  holds every pull request for good, and the one such a gate names can only come
  from a setup that broke off. Approved wordings: „Die Prüfung startet auf
  GitHub nicht, deshalb ist `main` nicht geschützt. Oft ist GitHub Actions für
  das Repository abgeschaltet, das steht dort unter Settings, Actions, General.
  Es läuft erst einmal alles mit dir zusammen. Wenn die Prüfung starten kann,
  gib mir einfach Bescheid, dann wird der Schutz eingerichtet.“; „Die Prüfungen
  werden auf GitHub nicht grün, auch nach drei Versuchen nicht. Rot ist:
  <Prüfung und Ursache>. `main` ist deshalb noch nicht geschützt, und der Pull
  Request bleibt offen. Wenn die Ursache behoben ist, gib mir einfach Bescheid,
  dann geht es weiter.“
### Step 9 — Land it

- **The commit carries what the run wrote and nothing of the person's open
  changes.** They would be merged without the person having released them; why
  they stay where they are stands under the cut of the branch above.
- **A check that never starts is told from one that runs by `gh pr checks`
  reporting none for five minutes, whatever the arming said.** With the
  protection set GitHub can take the arming for a check that never comes.
- **A branch of the setup lands through a pull request that is opened and armed
  in one call, and the run waits for the merge inside its answer, by the bounds
  a build waits by with nobody there.** With the main branch protected GitHub
  merges without the person, nothing wakes a run once its answer has ended, and
  a reading in one call with the arming in the next leaves room for a quick
  check to get through.
- **`refused:`, and `past its gate:` where `allow_auto_merge` reads `false`, are
  auto-merge switched off; without a gate the case is that none stands, whatever
  the field reads.** The field reads true with a required check and without one
  alike.
- **Once the merge is proven, fetch, fast-forward and switch before anything
  follows, and delete the branch.** What follows cuts from the main branch, and
  a branch a squash merge left standing keeps a commit of its own, so that a
  cut under its name would switch back to it.
### Step 10 — Close, and go on

- **The close says that the project is set up and that the main branch is
  protected, and goes on at once with the idea or the question on it.**
  Nothing here is the person's to decide. Approved wordings: where the run
  protected the main branch, „Das Projekt ist eingerichtet. `main` ist
  geschützt, und GitHub mergt eine Änderung erst, wenn die Prüfung grün ist.“;
  in a private repository then „Jede Prüfung verbraucht Minuten deines
  Kontingents bei GitHub.“; where other pull requests were open as the
  protection was set, „Diese Pull Requests waren schon offen und brauchen auf
  GitHub einmal „Update branch“, damit die neue Prüfung auch dort läuft:
  <Titel>.“

## `skills/setup-checks/SKILL.md`

### Build out the check suite

- **Every class that is `empty` is decided in one call, on the branch the skill
  is called on, and the skill cuts no branch and lands nothing; typed with the
  main branch checked out it hands over to `setup-project`.** `check` is red
  over an `empty` class in a project with code, and decided on the branch of the
  setup or of the task the suite is read by the review and lands with the change
  it guards.
- **A class filled without the question of step 2 — for a single class, with
  nobody there, or where the spec named the checks — gets the tool it needs as
  the rule on installs says.** No proposal is put there that a yes could
  cover; why the run installs all the same stands at the first point under
  `shared/install-tool.md`.

### With nobody there

- **With nobody there, a `secrets` check that cannot be set up ends the task and
  not the run.** In doubt a run with nobody there is not to be blocked: security
  matters, but not endangering the production run matters a little more, the
  person's principle. Approved wording, its first sentences: „Die Prüfung, ob
  versehentlich Zugangsdaten committet wurden, lässt sich ohne dich nicht
  einrichten. <in einfachen Worten, was im Weg ist> Diese Prüfung schalte ich
  nie von mir aus ab, deshalb schreibe ich ein Issue mit dem Grund und mache
  mit den anderen Aufgaben weiter.“; then „So installierst du das Werkzeug
  selbst:“ — „1. Öffne ein eigenes Terminalfenster, in dem Claude Code nicht
  läuft.“ — „2. Gib dort ein: `brew install gitleaks`“ — „3. Gib hier in
  Claude Code `/devloop:start-work` ein.“ — „Dann schließe ich das Issue,
  richte die Prüfung ein und mache mit der Aufgabe weiter. Der Befehl steht
  auch im Issue.“; where the command asks something, the second step „2. Gib
  dort ein: `sudo apt install gitleaks`. Der Befehl fragt nach deinem
  Passwort.“
- **A refusal of anything else here goes as a refusal in a build goes: it ends
  the task where something is missing without the call, the red proof of a
  class counting as such, and where nothing is the work goes on and the pull
  request names it.** The skill is reached with nobody there on a task's branch
  alone, and a class whose red nobody has seen is not proven.
### Step 1 — Judge every class that is `empty`

- **A row in none of the four status forms is decided again, its old text read
  as a hint, and a row whose text does not say whose decision it was is put to
  the person.** A skip by a state is read again before every task is released
  and a skip by the person stands until they change it, so a row that does not
  say which it is can be kept as neither. Approved wording of the question to
  the person: header "Prüfung"; question "Die Prüfung <Prüfung in Worten> ist
  abgeschaltet. In der Tabelle steht als Grund: ‚<alter Text>'. Hast du das so
  entschieden?", as in "Die Prüfung, ob mehrere Teile richtig zusammenarbeiten,
  ist abgeschaltet. In der Tabelle steht als Grund: ‚not needed for now'. Hast
  du das so entschieden?"; first answer, label "Ja, meine Entscheidung", line
  "Sie bleibt aus, bis du es änderst."; second answer, label "Nein, nicht von
  mir", line "Dann wird sie eingerichtet, außer es gibt in diesem Projekt nichts
  für sie zu prüfen."
### Step 2 — Propose, in plain words

- **The proposal is put as text, with the question after it in the same
  message, only with the person there and only where the checks have not been
  named to them; the message opens with why it comes now.** A text a decision
  needs that does not fit the widget is not cut to fit, why a question comes
  now stands where it is put, and a yes to a spec that names the checks and
  their tools is a yes to them. Approved wordings: in a project set up already,
  „Das Projekt ist eingerichtet, aber noch nicht alle Prüfungen sind
  entschieden. Das kommt zuerst.“; called by a build, „Die Aufgabe hat den
  ersten Code gebracht, deshalb werden jetzt die Prüfungen eingerichtet.“; the
  question, „Sollen diese Prüfungen so eingerichtet werden? Wenn du eine nicht
  willst, nenn sie einfach.“
- **No class is left `empty` for later: what the person does not want becomes
  `skipped (user)`, and such a row is read before a task's release and never
  after a merge.** `check` is red over an `empty` class in a project with
  code; a reading after a merge would run with nobody there and reach a step
  that presupposes a person.
- **The proposal names for each check its tool and where it lands: the project's
  packages, or, where it is missing on the machine, the command that installs it
  and what that install brings along of runtimes; where the rule on installs
  leaves the command to them, that they get it and why; their yes to a check is
  their yes to its tool, and where they want the check and not the tool the run
  proposes another, the class going `skipped (user)` where none is left.** What
  reaches beyond the repository is named before their yes, so that the yes
  covers it, and nothing is promised that the rule then hands back to them; why
  the run then installs without a question stands at the first point under
  `shared/install-tool.md`. Approved wordings: „Ich schlage
  für dein Projekt diese Prüfungen vor:“ — „**Formatierung:** `prettier` sorgt
  dafür, dass der Code überall gleich aussieht. Ich nehme es in die Pakete
  deines Projekts auf.“ — „**Zugangsdaten:** `gitleaks` durchsucht den Code und
  die Git-Historie nach Passwörtern und Schlüsseln, die versehentlich
  eingecheckt wurden. Es fehlt auf deinem Rechner, deshalb würde ich es mit
  `brew install gitleaks` installieren.“ — „**Codeanalyse:** `pmd` findet
  typische Programmierfehler. Beim ersten Mal wird es in deinem Code vermutlich
  viel finden, deshalb dauert das Einrichten länger. Es fehlt noch auf deinem
  Rechner. Wenn ich es mit `brew install pmd` installiere, kommt Java mit.“;
  where the command needs their password: „**Zugangsdaten:** `gitleaks` durchsucht den Code und
  die Git-Historie nach Passwörtern und Schlüsseln, die versehentlich
  eingecheckt wurden. Es fehlt auf deinem Rechner, und die Installation braucht
  dein Passwort. Deshalb gebe ich dir dafür den Befehl: `sudo apt install
  gitleaks`.“
- **How long a check takes to set up is said only where it can change their
  answer: where much code stands already in which it will presumably find
  much.** A word on the effort at every check says neither whose effort it is
  nor what follows from it, the work being devloop's.

## `skills/build-prototype/SKILL.md`

### With nobody there

- **A refusal with nobody there is tried no second time, reached no other way,
  and goes back to the caller's order with the call and the message.** Nobody
  is there to answer it; sent back to the order that records a question, it is
  neither a run blocked in doubt nor a clean-looking run over an act nobody
  agreed to.

## `skills/plan-work/SKILL.md`

### Before anything: what is already built

- **Nothing is said where nothing changes for the person — the empty in-flight
  answer, someone else's pull request.** A text stays in the conversation only
  where the person has to decide or do something, something failed or is blocked
  and that changes what they get, the run decided for them and leaves room to
  object, something was created, changed or deleted they did not initiate, or it
  is the result; otherwise it goes into the pull request, the issue or the file
  at that place, or drops.
### With nobody there

- **A refusal before the build goes through the order for a question nobody can
  answer where the plan rests on what the refused call would have settled, a
  refusal a subagent names among them; where the plan rests on nothing of it,
  no step applies, the planning goes on, and a comment on the planning issue
  names the call and the message.** So that a run with nobody there is not
  blocked in doubt, and so that the spec carries no decision nobody took: the
  first step of the order records the less committing option in the spec as a
  decision taken without an answer, for a call that settled nothing as well.
- **The mark is deleted by one shared text at every place the unattended part
  ends.** Worded by each skill in its own way, no one search finds every ending.
### Stage 1 — Sharpen the idea

- **What the work needs of tools outside the project is read on this machine,
  never assumed, before anything is said of it, and a tool that shows only in a
  draft or in the spec is said where they next read.** A planning that takes a
  tool for present carries the claim into the build, and a line in a comment
  alone reaches nobody.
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
  `sudo apt install yq`.“
- **A programming language that stands on the machine in a version the project
  does not carry is a question to them with two answers: they update it
  themselves, or the plan goes by the version that is there.** A runtime that
  stands on the machine is never updated or replaced by a run, the rule under
  `shared/install-tool.md`. Approved wording: „Das Projekt braucht Go 1.27, auf
  deinem Rechner ist 1.24. Ich ändere daran nichts. Willst du Go selbst
  aktualisieren, oder soll ich für 1.24 planen?“
- **Whether the idea is understood is asked alone in its call, the hard core
  shown, no recommendation, and only the yes lets the idea stand.** On the no
  the frontier is not empty, and what is missing opens the next round. Approved
  wording: the question „Habe ich deine Idee so richtig verstanden?“, and where
  checks or programs stand under it, „Habe ich deine Idee so richtig verstanden,
  und passen die Prüfungen und Programme so?“; „Ja, so stimmt es“ with the line
  „Die Planung geht auf dieser Grundlage weiter.“, or under `design` with drafts
  „Als Nächstes bekommst du die Entwürfe zur Auswahl.“, or where the run goes
  alone the line under `shared/go-alone.md`; „Nein, da fehlt noch etwas“ with
  the line „Es kommen weitere Fragen, bis es stimmt.“
- **The checks and the programs stand under the hard core, and the yes to the
  idea is the yes to them.** The first task that brings code decides every
  class, and a run with nobody there can put no question then.
- **Drafts are made only where the change settles something expensive to change
  later, by three lines anybody can hold against the idea.** A decision of the
  person, since drafts that differ only in what is cheap to change later cost
  much and ask what only a programmer can answer.
### Stage 3 — The design

- **Every agent of Stage 3 is handed where the mark stands, what a refusal is
  and what follows one, and a refusal a checking agent names is said beside the
  verdict on its draft, with the call as it was made and the message.** It
  reads this skill nowhere, so with nobody there it
  could try a refused command again, and a refusal it does not name never
  reaches the main run.
- **Alone, where no draft passes, the drafts are made once more with the failed
  items named, and what hangs on the items that fail again leaves the scope.** A
  stop there would end most runs before anything is built.

## `skills/cut-into-tasks/SKILL.md`

### With nobody there

- **The cut uses the order of `plan-work` for an unanswered question for one
  thing only: a refusal goes as that skill says of one before the build, is
  tried no second time and is reached
  no other way.** A refused command retried or routed around gets past the check
  that refused it.

## `skills/build-work/SKILL.md`

### With nobody there

- **What this mode asks stands before the steps, with the mark and the
  refusals.** After a compaction only the beginning of a skill comes back, and
  with nobody there nobody loads the rest again.
- **A question about the work that comes up inside a task and passes the test
  is answered, with nobody there, by the solution most easily taken back, named
  in the pull request and in the last message.** A task put down for a choice
  that is cheap to take back leaves the person less than the choice taken and
  named does.
### A guard's block, with nobody there

- **After a refusal the first question is whether anything is missing without
  the call, from the change, its tests, its review or its merge, with the user
  there and with nobody there, in the main run and in every subagent of the
  build and of the review. Where nothing is missing the work goes on; where
  something is, the task gets its issue and the next is taken with nobody
  there, and with the user there the block is handed over.** A refusal that
  takes nothing from the work is no reason to put the work down.
- **The message of the hook on permission prompts says itself that nothing of
  the call ran and that the rest may run once, in one new call without the part
  that is the reason, and a subagent of the review tries no refused call
  again.** At a refusal the message is the text in front of the run, and a
  subagent has nothing of build-work beside it.
- **No refusal is the run's to overturn: with nobody there the call is tried no
  second time and its result reached no other way, and with the user there only
  their word lifts it. Doing what a guard's message asks is neither and comes
  first.** A second attempt or another way gets past the check that refused,
  and a guard's message names the way the guard wants taken, a branch cut
  before the edit or a commit with the identity git config gives.
- **A subagent of the build goes on where nothing is missing and names the
  refusal in its report; where something is missing it stops with the task,
  raises the issue itself with nobody there, and with the user there raises none
  and reports the whole call, the message and what is missing, so that the main
  run asks. A subagent of the review raises no issue and tries no refused call
  again in either mode, and the main run decides once where several met one
  refusal. A check chain that does not finish ends the task whatever would be
  missing.** A subagent never reads build-work and cannot ask: it knows the rule
  only from what step 3 or `review-changes` hands it.
- **Where no task is in hand, the run stops only where something it does
  afterwards builds on the refused call; otherwise it goes on and names the
  call and the message in the last message.** A stop over a call nothing rests
  on ends a run that could have built the next task: a merged branch that stays
  is read by no later step, a task issue left open over its merge is handed out
  again by step 2.
### Step 1 — Check the base

- **Open changes on the branch of a task a session broke off on are that task's;
  anywhere else they are the person's and go into no commit.** A run that goes
  alone breaks off with its window, and the next one would otherwise build the
  task a second time or merge what the person had not finished.
### Step 3 — Build it

- **One of the rules the build subagent gets is that nothing it writes on GitHub
  or commits names the home directory, the user name on the machine or the
  machine's name, and that a body goes through `libexec/devloop-body` before
  `gh` reads it, the call written out in its prompt.** With nobody there the
  build subagent raises an issue itself, with the call that was refused in it,
  and writes `environment.md`, and the path of the program it can read nowhere
  but in its prompt.
- **The build subagent changes no check target; it names a needed change, and
  the main run calls `setup-checks` on the task's branch.** A change to the
  check targets goes through the review like any other change.
- **A file whose content is text about commands is written with the editing
  tool, and the build subagent gets that rule.** The subagent never reads this
  skill, so the rule reaches it only where it is handed.
- **The build subagent reads the rule on installs itself, by a command its
  prompt carries, before it installs anything and as soon as a tool is
  missing.** The subagent never reads this skill, and a rule on installing in
  the main run's own words reaches it changed.
- **The build subagent reads `docs/agents/standards.md` on the task's branch
  before it writes any code and keeps to its rules; where a rule contradicts
  the task or its spec it builds what the task says, and the rule on findings
  settles which gives way.** A decision of the person, since a rule only the
  review reads costs a round of the review at every breach.
### Step 4 — Review it

- **Nothing of the task goes on before a report that opens with `Reviewed:`.** A
  line that says the reviewers are at work looks like a review without a finding.
- **The session reads commit and tree itself before and after every round.** What
  a reviewer commits would be merged unread, and from the second round on the
  one reviewer would have only itself to look at.
- **Where the person is asked inside a task about the consequence of a
  decision of theirs, the question of the start is put without its first part
  and without its third answer; an answer to leave it is filed as an issue and
  closed at once with `wont-do`.** Inside a task nothing is left over from an
  earlier work and nothing can be put off, and the closed issue is what a later
  review is handed, so that they are not asked again. Approved wording, inside
  a task: header „Noch offen“; question „<Die Folge in einem Satz>. Was soll
  damit passieren?“; first answer, label „So lassen“, line „Es bleibt, wie es
  ist, und du wirst nicht noch einmal danach gefragt.“; second answer, label
  „Ändern“, line „Das wird in dieser Aufgabe geändert.“
- **A `skipped (user)` reason that no longer holds is asked about with the user
  there, in a choice alone in its call, before the landing question and with no
  recommendation.** The class is the person's to switch on. Approved wording:
  header "Prüfung"; question "Du hast die Prüfung <Prüfung in Worten>
  abgeschaltet, weil <Grund>. <Was jetzt gilt>. Soll ich sie einschalten?";
  first answer, label "Ja, einschalten", line "Die Prüfung wird jetzt
  eingerichtet."; second answer, label "Nein, aus lassen", line "Sie bleibt aus,
  und du wirst nicht noch einmal gefragt."
### Step 5 — Hand it to the user

- **What the change does comes first, shown by a run of it on the branch, with
  the command to try it and the command that shows the diff; the code itself
  does not stand there, and what was repaired stands in the pull request.** A
  decision of the person, who decides on the merge by what the change does and
  not by its code. Approved frame of the question on the merge: the change
  shown as it came back;
  „**Selbst ausprobieren**, mit dem Pfad zu deiner Kalenderdatei:“ with the
  command, the file named after what the project reads; „**Geprüft:**“;
  „**So gelassen:**“; „Den Code zeigt `git diff main...<Branch>`.“
- **The landing question is one closed question, as text, last in the message
  that ends the turn, with what it needs before it and nothing beside or after
  it.** A text a decision needs is not cut to fit a widget, and a question that
  arrives after the outcome has been named is not a gate.
- **No landing question while a tool the task needs is missing and the person
  has not said to go on without it; the run installs the tool and builds on
  with it, and where it cannot, what came back and the command stand in the
  question's place.** Otherwise the person is asked
  to land what never ran against the tool.
### Step 6 — Merge it

- **With nobody there the pull request carries every refusal the work went on
  past, one met once it is open as a comment.** The pull request outlives the
  session.
- **Step 6 does not ask the person to switch auto-merge on.** Without a required
  check GitHub accepts no auto-merge and every merge goes to the person whatever
  they answered.
- **`past its gate:` with a `rerun:` line is no handover at first, in either
  mode: every run its `rerun:` lines name is restarted once, whole, and the
  program called again.** Nobody has to merge by hand because a check was quick,
  and a run restarted whole stands on none of its old result. Approved wordings
  with nobody there for the stop where it does not go through, in the first
  group of the last message: „Bei Pull Request #<Nummer> war die Prüfung schon
  durchgelaufen, bevor GitHub das automatische Mergen annehmen konnte, auch nach
  einem Neustart. devloop mergt nie selbst, deshalb hört der Lauf hier auf.“,
  and where the required check comes from a foreign service: „Bei Pull Request
  #<Nummer> war die Prüfung schon durchgelaufen, bevor GitHub das automatische
  Mergen annehmen konnte, und sie kommt von einem fremden Dienst, den devloop
  nicht neu starten kann. devloop mergt nie selbst, deshalb hört der Lauf hier
  auf.“
- **A wait that runs out says what it waited on and what is outstanding, not how
  long it waited.** How long it waited changes nothing of what the person gets
  or has to do.
- **There is no cap on the rounds after a red check on the platform.** Rework
  after a review finding has none either, short of the same harm coming back
  after the third repair, and a later round can still turn up real findings.
- **After a red check on the platform only what the round of step 4 has read
  is pushed.** The pull request stays armed through the rework, and GitHub
  merges what lies there once the check is green, also where the task was put
  down in that round.

## `skills/diagnose-bug/SKILL.md`

### When this runs

- **The opening names four routes in, the fourth a person who can look at the
  thing running and say it behaves wrongly.** The aim of the plan is a running
  program the person can look at; that no run met the route so far is no reason
  to drop it.

## `skills/review-changes/SKILL.md`

### Review a change

- **The review runs as an agent of its own that comes back once, and what the
  reviewers cannot know is handed over in a file.** Started by the session,
  every reviewer reports to it by itself, and each report costs a request that
  reads the whole session again; a file carries the conditions and the harm as
  they stand, to every reviewer by its path, where Claude Code changes signs in
  the argument of a skill.

### Pin the target

- **A lens is one reading of the whole diff by a reviewer given no other lens;
  the report's one section per lens is the record of how many ran, and no number
  is said.** A report counting five lenses where two reviewers carried them says
  something untrue about the run's own work, and a number of lenses is nothing
  the person decides or acts on.

### The two lenses that always run

- **The spec lens reads each condition against the `Guarded conditions` list; a
  missing entry, a red from somewhere else, or no list at all is a finding.** A
  check that stands beside its condition looks exactly like success.

### The lenses that run when they apply

- **A lens that does not run is named with the words of its trigger, negated item
  by item.** Whoever holds the diff can check that sentence against it, where a
  judgement or a narrower fact hides that the lens was called for.

### Run them

- **The turn of the review stays open until the last reviewer has reported.**
  Where Claude Code waits for a skill, the first text it ends a turn on goes to
  the session as its report, and the build would go on over a review that has not
  read anything yet.
- **Each reviewer is handed, beside its lens and the diff: the command that
  prints the rule on findings, the spec and the task, the titles of the other
  open tasks, the findings on file, and what a refusal is and what holds for
  it. A lens not read to the end over a refusal is not rerun, and what follows
  is decided where the skill was called from.** A reviewer reads this skill
  nowhere and cannot ask, and one that was not given the spec calls a decision
  of it a mistake.
- **A reviewer changes nothing in the project, and a report without a finding
  names the files read.** A lens that fell over looks like one that found
  nothing.

### The report

- **The report goes to the caller alone; what became a task or an issue reaches
  the person at the close of the step that owns the gate.** The findings reach
  the person once, at that close, and the report is what is decided from.

## `shared/body-through-file.md`

- **Before `gh` reads the body file, `libexec/devloop-body` writes the home
  directory in it as `~`, in one call with `gh` and with `&&` between the two.**
  Neither `gh` nor Claude Code takes the home directory out of a text, and a
  rule alone is a text a run can miss in the one place where a call or a message
  stands word for word; whoever has a public project is harmed, and the harm is
  not surely taken back; with `&&` nothing is sent where the program fails.

## `shared/every-skill.md`

- **The rules that hold in every skill stand once, and a hook gives them to the
  session at its start, after `/clear` and after a compaction.** Inserted into
  every skill they were read again with each one a run loads, and took the place
  of the skill's own text in what a compaction keeps of it. A hook and not the
  output style, since a style another plugin forces would take them away.
- **Where nothing the user has written shows the language, it is taken from
  their instructions file in the context, otherwise from the language the setup
  recorded, on the line at the session start that opens `[Language]`; no
  document of the project is a sign of it, whoever wrote it; where none of these
  shows it, `start-work` and `setup-project` ask it, and no other skill does.** A
  question in a text every session has would come up in every skill.
- **Nothing written on GitHub or into a committed file names the home directory,
  the user name on the machine or the machine's name, also where a rule asks for
  a call or a message as it was made, as it ran or word for word; the home
  directory is written `~`.** The path of the home directory carries the user
  name, and what a public repository showed once is not surely taken back: a
  revision of a comment can be deleted by hand, a notification sent and a copy
  taken cannot, and a commit message has no such way.
- **A command meant to be run carries the `~` before its quotes.** Inside quotes
  a shell does not open `~`, and `libexec/devloop-body` cannot tell the quotes
  of a command from those of a sentence or of JSON, so it leaves them where they
  are.
- **A text that says the person has to do something at the computer says how,
  step by step; a command the run is not sure of it reads first in the maker's
  guide and gives with the source; what another program guides it does not
  describe.** Nothing is assumed of them between the steps, and a description of
  another's flow stops being true once its maker changes it. Approved wording of
  the refused sign-in: „GitHub hat die Anmeldung abgelehnt. So meldest du dich
  neu an:“ — „1. Öffne ein eigenes Terminalfenster, in dem Claude Code nicht
  läuft.“, under Windows „1. Öffne Git Bash, das Terminal, das mit Git für
  Windows kommt.“ — „2. Gib dort ein: `gh auth login --web --git-protocol
  https`“ — „3. Folge den Anweisungen im Terminal und im Browser.“ — „4. Sag mir
  hier Bescheid, sobald das erledigt ist.“
- **Where the person types a command devloop hands them is a terminal window of
  its own and not Claude Code, on every surface and whatever the command does,
  under Windows Git Bash; the command stands in a code block of its own without
  `!`, several commands as one line joined by `&&`, the noun where a pronoun
  could point at two things; under it what it asks, and where it does not end
  by itself that it runs until they end it and how; then the request to say
  here once it is through and to send the error message along, which drops
  with nobody there, and last what the run does then; what the command was to
  bring about the run reads itself, never off their word, and where it is not
  there it says so and asks what stood in the terminal after the command.** One
  place on every surface and every system, the person's decision, needs no
  program that reads where Claude Code runs and leaves a run no form to get
  wrong, and since a command typed there reaches the run only through their
  word, the run reads the result itself. Approved wordings, by the example of a
  check's tool: „Gib den Befehl in einem eigenen Terminalfenster ein, nicht
  hier in Claude Code:“ — „`brew install gitleaks`“ — „Sag mir hier Bescheid,
  sobald der Befehl durchgelaufen ist, und schick mir die Fehlermeldung mit,
  falls eine kommt. Dann prüfe ich, dass `gitleaks` da ist, und richte die
  Prüfung ein.“; under Windows in place of the first sentence „Öffne Git Bash,
  das Terminal, das mit Git für Windows kommt, und gib den Befehl dort ein:“,
  and in every other wording that names the place inside a sentence „in Git Bash
  (dem Terminal, das mit Git für Windows kommt)“ for „in einem eigenen
  Terminalfenster“; under the command, where it asks something, „Er fragt nach
  deinem Passwort.“, in doubt „Er kann etwas von dir abfragen, etwa dein
  Passwort.“; for a command that does not end by itself „Der Befehl läuft, bis
  du ihn mit Strg+C beendest.“, on a Mac „Ctrl+C“, and then „Sag mir hier
  Bescheid, sobald er läuft, und schick mir die Fehlermeldung mit, falls eine
  kommt.“;
  where the tool is not there afterwards, „`yq` ist noch nicht da. Was stand im
  Terminal, nachdem du den Befehl eingegeben hast?“
- **A first attempt that was refused is said in one line where the second went
  through, and with nobody there a refused call gets no second attempt.** A
  check the person controls is not got around in silence. The example the person
  saw at the decision: „Die Rechteprüfung hat `npm install -g x` zuerst
  abgewiesen, beim zweiten Versuch ging es durch.“
- **Every install and every run of the check chain is called with ten minutes; a
  call that does not finish inside it is neither waited for nor started again.**
  A call with a limit of its own is ended at that limit with nothing of it
  running on, so it did not finish, and a second attempt would run it all again.
- **A guard's block is answered, not got around, and with nobody there the run
  still does what its message asks where it can do that alone.** A block stepped
  around leaves a run looking clean over an act nobody agreed to, and a message
  followed is the way through the guard itself names.
- **With nobody there a command that did not answer stops the run, unless the
  skill says otherwise for the case.** No run carries on past a step that did not
  answer; a refusal has answered, and the skill's own section says what follows
  it.
- **A refusal is a tool call that did not run because a hook or Claude Code
  turned it down before it ran, whichever did, a deny rule of the settings among
  them; an answer of GitHub or of the program called is none, and neither is the
  person's own no at a prompt. Its message is given word for word, and a cause
  is named only where the message names one. A refusal a subagent names in its
  report is one of the run's own, and where the subagent has raised the issue,
  the main run raises no second one.** Told by its mark, a refusal of a kind no
  list names goes the same way, and a cause read into a message that names none
  is a guess.
- **A call is turned down whole though one part of it is the reason; the rest
  may run once, in one new call without that part, where it means the same
  without it, and where that call is refused too every part counts as refused
  and nothing is split further.** The parts that were not the reason fall with
  the one that was, and one new call lets them run without the run trying the
  check part by part; the part left out is named with the refusal, since the run
  chooses it where the message names none.

## `shared/fetch-three-times.md`

- **Where the third attempt fails, GitHub not reached and the sign-in refused
  only they can clear: the run stops and says what is in the way, git's message,
  and that it picks up as soon as they say it is cleared and nothing happens
  until then.** Claude Code does nothing until the next message arrives, so a
  run that says it will carry on by itself promises what it cannot do. Approved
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
- **A changed file in the way, and commits of their own on the main branch while
  GitHub has new ones, are their own work: the run asks, and with nobody there
  it sets the file aside and puts the commits on a branch of their own without
  asking.** In doubt a run with nobody there is not blocked, and git keeps a
  change set aside until it is brought back; the protection on the main branch
  holds against their own pushes too, so their commits reach GitHub only through
  a branch and a pull request in any case. Approved wordings: the changed file,
  the question „In deinem Projekt ist `README.md` geändert und nicht committet.
  Um weiterzumachen, muss ich den Stand von GitHub holen, und das würde diese
  Datei ändern. Soll ich deine Änderung so lange beiseitelegen?“; „Ja,
  beiseitelegen“ with „Deine Änderung kommt zurück, sobald die Arbeit fertig
  ist.“; „Nein“ with „Dann hält die Arbeit hier an, bis du Bescheid gibst.“; the
  commits, the question „Auf deinem Hauptzweig liegen Commits, die auf GitHub
  fehlen, und auf GitHub ist inzwischen Neues dazugekommen. Soll ich deine
  Commits auf einen eigenen Zweig `my-commits` legen und den Hauptzweig auf den
  Stand von GitHub bringen?“; „Ja“ with „Deine Commits bleiben auf `my-commits`
  erhalten.“; „Nein“ with „Dann hält die Arbeit hier an.“

## `shared/findings.md`

- **The reviewer who found it says what a finding is and of which kind; harm and
  unneeded code are settled before the merge, harmless findings stand in the
  pull request, and nothing found in the change is filed for a later run to
  build.** A finding filed and built later lets a change be merged with a fault
  that is known, and has a run with nobody there go on working at tasks it made
  itself instead of stopping with the idea of the person.
- **Harm that is not repaired in the change, and a case no test can show, is
  held against the code by a second reviewer who did not find it, and so is a
  test that is green where it was to show the harm, against the case.** A
  wrong finding would otherwise become a task that has no case to build, or a
  question to the person about something that is not so; and a green test
  proves a finding wrong only where it shows the case, which the run that
  wrote the test is the last to see.
- **From the second round on one reviewer reads the new commits, and no lens.**
  A decision of the person, since what a repair can break lies in the new
  commits and at the limits it sets, and every lens again there costs much and
  finds little.
- **A breach of a rule of the project, or of a sentence the run wrote into the
  spec itself, that is about what the program does is harm only where a user
  gets into it in ordinary use; a requirement of the person, or a condition the
  task had when its build began, always is.** Otherwise rules and sentences the
  run wrote itself turn inputs nobody uses into further rounds.
- **The cause is repaired, once every reviewer has reported.** A repair of the
  one case a reviewer named brings the next variant of the same fault back in
  the next round.

## `shared/findings-command.md`

- **A reviewer reads the rule by a command its prompt carries.** A rule retold
  in a prompt loses the conditions the kinds turn on.

## `shared/go-alone.md`

- **What the person is there for is asked once for the project and decides every
  run; no question at the end of the idea and no flag does.** A decision of the
  person: whoever wants a run to go alone has said so, and nobody has to think
  of it at the right moment.
- **Whether the run can go alone is read before the last question that is
  theirs, by the program and the hook that guard the mark.** After their yes
  nobody may be there to switch a mode or set a protection; and read by the
  writer of the mark, the answer cannot differ from what the mark then needs.
- **A session outside auto mode is told so, and the run waits for the switch.**
  With nobody there the classifier and the hook on permission prompts answer in
  a person's place. Approved wording: „Damit es ohne dich weitergehen kann, muss
  Claude Code im Auto-Modus laufen. Gerade ist „<Modus, wie Claude Code ihn
  anzeigt>“ eingestellt. Stell den Auto-Modus ein, im Terminal mit Umschalt+Tab,
  in der Desktop-App oder im Editor über die Auswahl am Eingabefeld, und schreib
  dann „weiter“.“
- **A mark of another session is put to the person and neither refused nor
  deleted unasked.** The file cannot tell a run still going from one that broke
  off, and they can. Approved wording: header „Läuft noch?“; „Der letzte
  automatische Lauf in diesem Projekt ist nicht bis zum Ende gekommen. Ist er
  noch in einem anderen Fenster offen?“; „Nein“ with „Dann geht es hier an
  derselben Stelle weiter.“; „Ja“ with „Dann läuft er dort weiter, und hier wird
  nichts geändert.“
- **The line under the last answer says that everything runs by itself now and
  what keeps the machine awake.** Claude Code keeps a Mac awake itself while it
  works, not with the lid closed, and no other system. Approved wordings: „Ab
  jetzt läuft alles automatisch bis zum Merge. Lass dieses Fenster so lange
  offen und den Mac an, ein MacBook auch aufgeklappt.“; elsewhere „Ab jetzt
  läuft alles automatisch bis zum Merge. Lass dieses Fenster so lange offen und
  den Rechner an, einen Laptop auch aufgeklappt. Schalte so lange in den
  Energieeinstellungen den automatischen Standby aus.“; before the question on
  the design it opens with „Wenn du gewählt hast, läuft alles automatisch bis
  zum Merge.“
- **A message of theirs does not stop a run that goes alone, unless it says
  so.** A question on how far it is would otherwise end it; where they want to
  release again, a pull request GitHub holds is taken back, since their word
  comes before it lands. Approved wordings where they change what they are there
  for: „Ab jetzt wirst du bei jeder Entscheidung gefragt.“; „Ab jetzt läuft nach
  der Idee alles automatisch.“; „Ab jetzt läuft nach der Idee alles automatisch.
  Ändert sich die Architektur, wählst du vorher noch aus mehreren Entwürfen.“;
  with a task in hand then „Die angefangene Aufgabe wird noch fertig gebaut und
  dir dann gezeigt, bevor sie gemergt wird.“

## `shared/install-issues-read.md`

- **Before a start reads the open issues, it closes every issue labelled
  `needs-human` whose body carries a line `install-tool: <tool>` and whose tool
  stands now, and says so in one line.** Devloop, and not the person, closes an
  issue whose tool stands now, before anything of the start reads it as open.
  Approved wording: „`yq` steht jetzt auf diesem Rechner. Darum habe ich das
  Issue „yq installieren“ geschlossen, und die Aufgabe „Konfiguration mit yq
  lesen“ ist wieder frei.“
- **Where the closing is refused, the run names the issue and says that they can
  close it.** A refusal is not got around, and an issue left open without a word
  holds its task with nobody knowing why.
- **The comment that closes the issue names no path.** It is the one text
  `start-work` writes on GitHub, `start-work` loads neither the rule on the
  language nor the rule on a body, and `gh issue close` takes the comment on the
  command line, where no program reads it; a tool that stands now can stand
  under the home directory.

## `shared/install-tool.md`

- **A tool the work needs and the machine does not have is installed by the run
  without a question, with nobody there too; their yes to the plan, or to the
  check that runs it, covers it.** Claude Code judges and asks about commands
  itself, and an install is undone with one command.
- **The folder a tool landed in is written into `environment.md` with the home
  directory as `~`.** The file is committed and passes through no program, and
  the folder of an install can lie under the home directory.
- **A compiler, an interpreter or another runtime is installed only where the
  plan, the proposal of the checks or a word of theirs named it, one a tool
  brings along included, and one that stands on the machine is never updated or
  replaced; another version the project needs is a question to them, and with
  nobody there it goes as what the run cannot install goes, the issue without
  the line `install-tool:`.** A runtime a tool brings along comes onto their
  machine as one named does, `brew install pmd` with `openjdk`, and what a plan
  written without them names counts as named: their yes to everything without
  them came before it, a run with nobody there is in doubt not to stand still,
  and the last message names what came onto the machine.
- **Whether a tool stands is read, never assumed, and nothing is built against a
  stand-in for a missing tool.** A task built against stand-ins lands with the
  real tool never run.
- **The command is the vendor's or the package manager's own, read off their
  page or off what the package manager prints for that name, for every way it
  travels; of two ways the run takes a package manager before a script piped
  into a shell and the one whose folder the search path holds, and where only
  another is left, what calls the tool in the project gets that folder on its
  `PATH` and no file of their shell is changed.** A package under a guessed name
  can be somebody else's, and an organisation's name is not a module path.
- **The install stands alone in its call, with ten minutes, and its result is
  read: the tool answers; a red is run once more and no further time.** Only
  then is the call's exit the install's, and its output whole.
- **What was installed, by the run or by them, is written down in three places:
  in `environment.md` under `Installed outside the project`, with the command
  whoever clones the project has to run and the folder; in the pull request;
  and, where the run installed it, by name and command in the next message that
  ends a turn, with nobody there in the last message; a subagent names it in its
  report.** A clone of the project needs the command, and what came onto their
  machine without a question is named to them.
- **What the run cannot install goes one way: with them there it says what came
  back and gives them the command, and they install it or say to go on without
  it, a task then built without the part that needs the tool where the rest
  stands without it; with nobody there the task gets an issue carrying the line
  `install-tool: <tool>`, a check becomes `skipped (state)`, and `secrets` keeps
  its row while the task gets the issue.** A refusal is not got around, and the
  next start reads off the line whether the tool stands and closes the issue
  itself. Approved wording, with the person there: „`yq` ließ sich nicht
  installieren: ‹Meldung›. Du kannst es selbst versuchen. Gib den Befehl in
  einem eigenen Terminalfenster ein, nicht hier in Claude Code:“ — „`brew
  install yq`“ — „Sag mir hier Bescheid, sobald der Befehl durchgelaufen ist,
  und schick mir die Fehlermeldung mit, falls eine kommt, oder sag mir, dass ich
  ohne `yq` weitermachen soll.“
- **A subagent asks nobody: with them there it reports the tool, the command and
  what came back and stops with the task, and the main run asks; with nobody
  there it raises the issue itself, and the main run raises no second.** Only
  the main run reaches the person.

## `shared/install-tool-command.md`

- **The command that prints the rule on installs stands in this text, and the
  prompt to the build subagent carries it as it stands here.**
  `libexec/devloop-text` puts the plugin's path in where it prints a shared
  text, and a line of a skill that names that program and is no insert line is
  red in the check `insert-lines`.

## `shared/issue-for-the-person.md`

- **An issue for the person carries the case, how one gets into it, the
  consequence, the possible solutions and the condition by which one sees it
  solved.** They answer it at a later start with nothing but the issue to go
  by, and after an answer to change it the build has nobody to ask.

## `shared/mark-deletion.md`

- **The mark goes with `libexec/devloop-mark delete`, and nothing is said of it
  where it goes through.** `rm -f .claude/unattended.local` misses the mark
  from a directory below the top and ends without a word, and a mark deleted
  is nothing the person has to decide or do.
- **Every change this run set aside at a fetch comes back where the mark goes;
  each pop takes the entry its line names when the program is run again just
  before it, and an entry no line of this run's names is never popped.** The
  change is theirs and stands in their project again once the part without them
  is over; a pop renumbers the entries under it, so a line read before an
  earlier pop can name another entry, the person's own among them.
- **After a conflicted pop with nobody there, `git checkout HEAD -- <file>` puts
  the file back as the branch holds it and leaves the stash standing; an issue
  labelled `needs-human` and not `raised-here` shows both lines, and the last
  message names it.** Approved wording: the title of the issue „Deine Änderung
  an `README.md` trifft auf eine Änderung von GitHub“; its text „Während des
  Laufs ohne dich lag deine Änderung an `README.md` beiseite. Auf GitHub wurde
  inzwischen dieselbe Zeile geändert. Deine Zeile: `…` Die Zeile auf GitHub: `…`
  Deine Änderung liegt weiter beiseite. Beim nächsten Start frage ich dich,
  welche Zeile gelten soll.“; the last message „Deine Änderung an `README.md`
  liegt noch beiseite, weil GitHub dieselbe Zeile geändert hat. Issue #12 zeigt
  beide Zeilen.“
- **Commits of their own moved onto a branch of their own are named in the last
  message, with the offer of a pull request.** Approved wording: „Auf deinem
  Hauptzweig lagen Commits, die auf GitHub fehlten. Ich habe sie auf den Zweig
  `my-commits` gelegt und den Hauptzweig auf den Stand von GitHub gebracht.
  Sollen sie nach GitHub, sag es mir, dann öffne ich dafür einen Pull Request.“
- **The last message of the run with nobody there has two groups, the result and
  what is theirs to do, and a closing sentence, and nothing outside them; the
  second is left out where empty.** It stands in this shared text so that every
  end of that run reads it, the stops of `plan-work` included, which does not
  load `build-work`. Approved headings: „Ergebnis“ and „Für dich zu tun“.
- **The first group names what was installed, each by name and command.**
  Approved wording: „Dafür habe ich `yq` mit `brew install yq` installiert.“
- **The second group names a call refused in the build with no task in hand that
  the run went on past, with its message.** What such a call leaves undone only
  they can clear, a merged branch that stays for one, and it has no issue, no
  pull request and no file to stand in.
- **The last message closes on one sentence on how it goes on.** Approved
  wordings: everything planned being built, under `idea` „Nach der nächsten Idee
  läuft wieder alles automatisch. Wenn du lieber wieder mitentscheiden willst,
  gib mir einfach Bescheid.“, under `design` „Ändert die nächste Idee die
  Architektur, wählst du wieder aus mehreren Entwürfen. Danach läuft alles
  automatisch. Wenn du lieber mehr mitentscheiden willst, gib mir einfach
  Bescheid.“; with work left open „Wenn
  du weitermachen willst, tippe `/devloop:start-work`. Dann geht es an dieser
  Stelle weiter.“

## `shared/merge-handover.md`

- **The merge handover stands last in the message that ends the turn, in their
  language, with nothing beside it or after it, and no sentence on what comes
  after the merge.** Text written between two tool calls can land in a collapsed
  note, and the step that resumes says what comes next.
- **Why GitHub does not merge it itself is said in the words that fit the case;
  where no gate stands on the main branch, what is said names neither auto-merge
  nor whether it is on and uses no term of GitHub's a user need not know.** A
  user hears of auto-merge there for the first time and does not understand it.
  Approved wordings: where no gate stands on the main branch „GitHub kann ihn
  nicht selbst mergen, weil es noch keine Pflichtprüfung gibt, auf die es warten
  könnte.“; where a gate stands and auto-merge is switched off „Auto-Merge ist
  in diesem Repository aus.“; where the pull request is already past the gate
  „Die Prüfungen sind schon durch, deshalb nimmt GitHub keinen Auto-Merge mehr
  an.“
- **The merge command is handed over as every command is, in a code block of its
  own with the repository named on it; their word releases the run, and the
  landing is read off the platform, never off the output alone and never off
  their word.** `gh` resolves the repository from the directory it runs in, so
  the command names it. Approved wording, after the opening that stays as it
  is, „Der Pull Request „Set up devloop: control documents, task runner,
  labels“ ist offen. GitHub kann ihn nicht selbst mergen, weil es noch keine
  Pflichtprüfung gibt, auf die es warten könnte.“: „Merge ihn in
  einem eigenen Terminalfenster, nicht hier in Claude Code:“ — „`gh pr merge 1
  --squash --repo jayjay-create/devloop-test-w`“ — „Sag mir hier Bescheid,
  sobald der Befehl durchgelaufen ist, und schick mir die Fehlermeldung mit,
  falls eine kommt. Sobald der Pull Request gemergt ist, geht es weiter. Bis
  dahin passiert hier nichts.“ Where it has not landed then: „Der Pull Request
  ist noch nicht gemergt. Was stand im Terminal, nachdem du den Befehl
  eingegeben hast?“
- **The merge is handed over in one text, inserted wherever a merge is handed
  over.** Places that each say it in their own words lose what the handover
  needs.

## `shared/rule-not-written-down.md`

- **Only a finding its reviewer named harm writes a rule, and the rule holds
  from the next task on: under d of `shared/findings.md` a rule the change
  itself wrote does not count.** A decision of the person, since a rule held
  against the change that wrote it, and a rule from a finding that did no
  harm, open further rounds of the review over code written before the rule
  was.

## `shared/rules-in-context.md`

- **A skill has the run fetch the rules where no line opening `[Rules]` stands in
  the context.** The hook reaches no subagent and no session devloop was
  installed in, and without the rules a run could make something private public.

## `shared/set-aside-at-start.md`

- **At a start, a change still set aside is asked about before the answer is
  acted on, one question per file, through the widget, with nothing said before
  the call.** The question line says that the change lies set aside; a sentence
  before it would say it twice and can land in a collapsed note. Approved
  wording: the question „Deine Änderung an `README.md` liegt noch beiseite, seit
  ein Lauf ohne dich sie dort abgelegt hat. Soll ich sie zurückholen?“; „Ja,
  zurückholen“ with the line „Sie steht dann wieder in deinem Projekt.“;
  „Später“ with the line „Beim nächsten Start kommt die Frage wieder.“;
  „Verwerfen“ with the line „Die Änderung wird gelöscht und ist danach weg.“

## `shared/set-aside-back.md`

- **A change brought back is said in one line at the next message that ends a
  turn with text.** It comes back into their project after their yes, and text
  between two tool calls can land in a collapsed note. Approved wording: „Deine
  Änderung an `README.md` ist wieder da.“

## `shared/three-questions.md`

- **Through the widget the recommendation stands on the answer: the recommended
  answer first, its label ending in brackets on the word for "recommended", its
  description saying why; as text, after the question.** It is the form Claude
  Code's question tool names for itself. Approved form, answers invented: the
  question line „In welcher Sprache zeigt die Seite ihre Texte?“; the first
  answer with the label „Deutsch (Empfohlen)“ and the description „Die Seite
  richtet sich an deutschsprachige Nutzer.“; the second with the label
  „Englisch“.
- **What the run settled itself in a round is a question of its own on the
  round's assumptions, first in the call, two answers, no recommendation; alone
  in its call where the round asks nothing else; nothing handed on.** Put into
  the first question's field the points read as part of that question. Approved
  frame: header „Annahmen“; in the question field the line „Für alle Fragen
  dieser Runde nehme ich als gegeben:“, each point on a line of its own opened
  by a dash, after a blank line the question line „Stimmt das so?“; the first
  answer „Stimmt so“ with „Die Planung geht mit diesen Punkten weiter.“; the
  second „Etwas stimmt nicht“ with „Du wirst gefragt, was nicht stimmt, und die
  Fragen dieser Runde, die davon abhängen, kommen noch einmal.“; where the round
  asks nothing else the first line reads „Für alles Weitere nehme ich als
  gegeben:“ and the second description only „Du wirst gefragt, was nicht
  stimmt.“

## `output-styles/devloop.md`

- **What devloop owes the person is written in whole sentences, as one explains
  it to a colleague, and not in catchwords.** A skill says what a text has to
  carry and the model words it each time, so how it sounds is said once, here,
  for every skill.

## `hooks/pre-tool-use-identity-guard.sh`

- **Where the guard has blocked a command that sets the identity of a commit and
  git config gives no identity, the run hands the user the one line that sets
  both, the two commands joined by `&&`, and says with it why their commits need
  a name and an address and which address it proposes; for an account older than
  the day its wording names it adds the note on that address.** Approved
  wording, the number and the name of the address invented: „Deine Commits
  brauchen einen Namen und eine E-Mail-Adresse, und git kennt auf diesem
  Rechner noch keine. Was in einem Commit steht, wird mit dem Push öffentlich.
  Darum schlage ich als Adresse die vor, die GitHub dafür bereitstellt. Sie
  verrät deine eigene Adresse nicht. Gib den Befehl in einem eigenen
  Terminalfenster ein, nicht hier in Claude Code, und setze deinen Namen ein.
  Er gilt für alle Projekte auf diesem Rechner:“ —
  „`git config --global user.name "Vorname Nachname" && git config --global user.email "1234567+beispiel@users.noreply.github.com"`“
  — „Statt dieser Adresse kannst du auch deine eigene eintragen. Dann steht sie
  in jedem Commit öffentlich.“ — „Sag mir hier Bescheid, sobald der Befehl
  durchgelaufen ist, und schick mir die Fehlermeldung mit, falls eine kommt.
  Dann prüfe ich, dass git beides kennt, und committe noch einmal.“; for an
  account that old, in addition, after GitHub's page, which the run reads every
  time, „Dein GitHub-Konto ist älter als der 18. Juli 2017. Einem so alten Konto
  gibt GitHub diese Adresse erst, wenn du den Schutz deiner E-Mail-Adresse in
  den Einstellungen einmal aus- und wieder einschaltest:
  https://docs.github.com/en/account-and-profile/reference/email-addresses-reference“.
