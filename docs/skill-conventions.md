# How devloop is built

The rules for whoever changes devloop; `.claude/CLAUDE.md` loads them into every
session of Claude Code in this repository. A rule comes in only where what it
prevents does harm and can happen again, and where no program can check it and
no text met at the work can say it. It has one or two sentences and carries no
case, no source and no date. One that stands in the way of a change worth making
is rewritten or taken out in that change, and never stepped past.

The longer form, with the case of each rule and every measurement, is read with
`git show cf6a8e6:docs/skill-conventions.md`. A comment that names a heading or
a point this file does not carry means that form.

## Before anything is built

1. Before anything is built, and before a repair that adds a special case,
   three questions are answered, against what the vendors offer today: can
   Claude Code or GitHub do it already; which user is harmed without it, and is
   the harm easily undone; what has to be maintained for it from then on. Where
   the use does not clearly outweigh the upkeep nothing is built, and before
   such a repair it is asked first whether the part itself can go. An upper
   limit stands in `docs/size-limits.txt` for the code, for every skill, for all
   the loaded texts together and for every document. The person alone raises
   one, is asked at the merge, and is told then what grew and why the part
   cannot go.
2. A find gets a block in `docs/defects.md` only where it has occurred or comes
   up on a way users ordinarily go, and where it does harm: work is lost;
   something wrong or unchecked is merged; the run stands still or leaves the
   user not knowing how to go on; devloop says something untrue that the user
   acts on; something private becomes public, or something outside the project
   is damaged; or most runs cost the user time or money for nothing. The block
   names the case and the harm. A small repair with one right answer and no
   special case is made at once, without a block; what devloop cannot do yet
   belongs in `docs/plan.md`; everything else is not recorded, by an audit
   neither. In doubt there is no block, unless the harm could not be undone.
3. Code is done when test cases that run on every pull request hold its
   ordinary way, every error repaired in it and, for a guard, what it must let
   through; not every branch needs a case.
4. The texts are tested by three fixed runs from beginning to end: setting up a
   new project; planning and building with nobody there up to the merge; a
   small change together with the user. All three run before a milestone ends;
   after a branch that shortens or rebuilds the text of a skill the ones that
   reach that skill do, and where none does, the skill is used once. A run has
   passed where it reached its goal, read off GitHub and the session log, and
   did no harm the second sentence names but cost; otherwise the cause is
   repaired and that run made once more, and where it fails again the person
   decides. They are made on the installed copy, so after the merge; their
   result stands in the next pull request, the one that repairs what they found
   or ends the milestone, and nowhere else, and the milestone says on which
   system they run. A measuring milestone ends when what it measured stands
   where it acts, and the decision taken on it in `docs/plan.md` or in the rule
   it changes.
5. A duty a run has missed is not repaired by its text as it stands. First it
   is asked whether the duty prevents a harm the second sentence names, and
   where it does not, it goes. Otherwise the rule is rewritten, not appended
   to, where its old text shows the cause, and a hook or a program takes the
   duty over only where the first sentence lets one be built. Every place
   deciding the same thing is named in the same change.
6. First what goes wrong with nobody reading; an abort is loud only with
   somebody watching.

## Where something is written

A line goes into a document only where it stands nowhere else and somebody does
something differently for it.

| What | Where |
|---|---|
| What a change did, and why | its pull request, and no document |
| What is planned, and a decision of the person | `docs/plan.md`, at the milestone it governs, the reason in one sentence |
| A way or a name that was rejected | `docs/roadmap.md`, only where it is likely to be proposed again and would do harm then |
| Something that does harm | `docs/defects.md`, by the second sentence above |
| A rule for building devloop | this file |
| The reason of a rule in a loaded text, and a wording the person approved | `docs/rationale.md`, under the file and the heading of the rule |
| What Claude Code, GitHub, git or a system does | a comment at the code that depends on it; where a text alone does, the last section of this file |
| What a user has to know | `README.md` |

- **A defect is a block in `docs/defects.md`, the list of what does harm.** A
  title that names the case, and three lines: `Wrong`, what happens, where, to
  whom and with which harm; `Should`, what holds instead; `Found`, the run, the
  pull request or the reading that showed it. It stands under the milestone its
  subject touches, else under the first without "Done on", and the branch that
  repairs it takes it out.
- **`README.md` carries no date**, no history and nothing on how devloop is
  built: it says to those who use it what holds today.
- **The texts devloop loads carry no date and no history.** A file under
  `skills/`, `shared/` or `output-styles/` carries the rule and at most a short
  reason: no case, no earlier wording, and no file under `docs/` the run neither
  reads nor writes.
- A point in `docs/rationale.md` is the rule, its reason in one sentence and
  each approved wording, word for word, with the situation it holds for. A rule
  whose reason is plain and that carries no such wording gets no point.
- A comment says what the code does and why, and a measurement in one sentence
  with the version it was made on. It carries no history, and neither does what
  a program prints.
- **A title says what changed, and nothing else**, the title of a pull request
  and the first line of a commit: at most 72 characters, no date, no version, no
  milestone and no "the person". `scripts/devloop-titles --title '<title>'`
  reads one.
- A count of something stands where the thing is and nowhere else, and a figure
  a command gave is copied out of its output.
- The person approves, before it is built, a text a user acts on or is shown. A
  text to Claude nobody approves.

## How a skill is built

    ---
    name: <directory name, exactly>
    description: <menu entry: verb first, under ten words, no trigger conditions>
    allowed-tools: Bash(${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text *)
    shell: bash
    ---

- **Text shared between skills** stands once, in `shared/<name>.md`, and comes
  into a skill by a line of its own, written at the start of the line:

      !`${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text <name>`

  Claude Code runs that line wherever it stands, so no skill carries it as an
  example. It runs the program the frontmatter grants and no other: `cat` is
  refused.
- A shared file is a body: no frontmatter, no heading, one newline at its end,
  and a program of devloop named as `${CLAUDE_PLUGIN_ROOT}/libexec/<program>`.
- What a run receives is what `scripts/devloop-expand skills/<skill>/SKILL.md`
  prints, and a change to a skill or a shared text is read there.
- A new skill gets its line in `.claude-plugin/plugin.json` and in
  `docs/handover-checks/invocability.txt`. A change to anything a user installs
  raises `version`, once per branch, since a copy is laid down by its version.
- **Who may invoke a skill.** A skill is locked, `disable-model-invocation:
  true`, only where no other skill has to start it, since a locked one refuses
  the call. `start-work` is what the person types; `record-lessons` no skill
  starts, and its description would stand in every session for nothing.
- **Works with nothing else installed.** No skill calls into another plugin or
  relies on its hooks. A skill of devloop that is missing is a stop that says
  what mends it.
- A program a loaded text or a hook calls stands in `libexec/`, never in a
  directory `bin/`, with which claude.ai and Cowork install no plugin.
  `scripts/` holds what devloop is developed with.

## How a rule is written into a skill

- **A rule holds only on the path it is written on.** Every way a run can reach
  its situation is named first, and the rule stands where all of them pass, or
  at each.
- The file is searched for a place that decides the same already, and that place
  is rewritten. A sentence added beside it loses to the one that stands nearer
  to the moment.
- An exception is said in the words of the query or the step it is taken from. A
  sentence that puts one thing in the place of another says what it does not
  replace.
- Where order matters, the text is numbered steps and not sections.
- What decides is evidence: the diff, the file, what a command answered. No
  reason of the run's buys an exception, no step is skipped on a claim the step
  itself would check, and a trigger is denied in its own words and not with a
  narrower fact.
- What a run owes the person has a place: the question, or the message that ends
  the turn. A text between two tool calls does not reach them.
- A place that waits for the person says what holds with nobody there.
- A limit a run counts against itself holds nothing, and neither does a file
  only that run reads. A hook holds it, or it is said as the rule it is.
- A word two skills lean on is defined in a text both load.
- Where a rule or a command changes, every place that says the same is searched
  for by its subject, since the wordings differ, over the whole repository. The
  report lists each place, the ones that stay as well.

## How a text to a person is written

`shared/how-to-ask.md`, `shared/skill-name.md`, `shared/refer-by-name.md` and
`output-styles/devloop.md` say what holds for every such text. For whoever
writes one:

- A part stays only where they would decide or do something differently for it,
  do not meet it elsewhere in time, and it is true for everyone it reaches.
- A skill says what the text must cover and not its wording, since a model
  paraphrases.
- After an addition the whole text is read as it arrives: the hook fed its JSON
  and its stderr read, or the skill expanded. The report says what came out for
  what went in.
- The form is named with the text: which part stands in the question field and
  which under an answer. What does not fit the amounts in
  `output-styles/devloop.md` is asked as text and not cut.
- An offer says where a no leads: the run stops, nothing is lost, and the next
  session goes on from the tracker.
- The message of a hook says what the run does now, and no reason behind it.

## What is claimed about a program outside devloop

- It is read off the maker's page or measured, and never taken from memory. That
  several files here agree proves nothing.
- A field or a status code answers only its own question, so beside its use
  stands what its maker says it means.
- Before a run says that something is missing or that a list is whole, the query
  is asked what it cannot return: GraphQL's `issues` holds no pull request,
  REST's `issues` does.
- A link between two things is read only where a step of devloop writes it. The
  name of a branch is no such link.
- What only a runner of GitHub shows is measured by a workflow file on a branch
  of its own, which the person pushes and which is deleted afterwards.

## Hooks and programs

- Exit 2 blocks and hands stderr to the model. Any other failure lets the action
  run, unless the handler carries `"onFailure": "block"`, as every guard does.
- **In doubt, a run with nobody there is not blocked.** What a guard cannot read
  passes; where it reads the person's permission, every failure to read blocks.
- A hook sees neither consent nor whether anybody is there. A guard goes by a
  difference in the command itself and not by what a server answers.
- `PostToolUse` fires only after a call that succeeded, `PostToolUseFailure`
  after the others.
- What the project has recorded is read off the default branch as last fetched,
  and not off the working tree, which the run itself can change.
- A file of the project is read with CRLF as with LF: the carriage return at a
  line's end goes before the line is compared.
- A program runs under bash 3.2 and under the awk of macOS, mawk, gawk and
  busybox, with no option only GNU has. A call that can hang runs under
  `libexec/devloop-bounded`.
- No commit sets an identity of its own, but for the tests, in throwaway
  repositories and with one that is made up.
- Whoever writes a check sees it red once. One that is red in the ordinary case
  is moved to where it can be green, or goes.

## Runs, audits and the handover

- A session runs the installed copy and not the working tree. Before one
  exercises a skill this prints nothing, the session was started after the last
  update, and the test project is a new one:

      P=~/.claude/plugins/cache/jayjay-create/devloop/$(python3 -c "import json,pathlib;print(json.load(open(pathlib.Path.home()/'.claude/plugins/installed_plugins.json'))['plugins']['devloop@jayjay-create'][0]['version'])")
      for d in skills hooks shared libexec scripts output-styles; do diff -r "$P/$d" "$d"; done

- What a run did is read off its log under `~/.claude/projects/` and not off the
  window. A subagent has a log of its own, under `<session>/subagents/`.
- Whoever wrote the order reads the diff of every branch against the code before
  its merge.
- A milestone, or a step before them, that changes what a run does gets one
  audit, over all its branches and before the last is pushed, in a session that
  built none of it. A single branch gets one only where it changes what a guard
  turns down, what merges or what can lose work. It searches the repository for
  every place the changes make wrong, repairs what has one right answer, and
  stops where there are several.
- **Before a handover, run these**: `scripts/devloop-handover-checks`, after
  every edit to a skill as well, and `scripts/devloop-hook-tests`.

## What programs outside devloop do

- Claude Code does nothing between two messages. A background agent alone comes
  back by itself, and only while the machine is awake; a closed lid ends that.
- A command typed with `!` reaches no hook. The graphical panel of VS Code has
  no `!`, and under Windows such a command can run in PowerShell.
- In a cloud session a plugin added to the claude.ai account loads with its
  hooks. GitHub answers REST there and GraphQL with 403, and the person cannot
  type a command on that machine.
