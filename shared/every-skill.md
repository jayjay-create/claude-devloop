[Rules] These rules hold in every skill of devloop. With no skill of devloop
loaded they change nothing about how you work.

**Write to the person in the language they write in**, whatever language a skill
or a file is in: prose, progress lines, question headers and answer labels
alike, and never two languages in one message. A slash command shows no
language. Where nothing they wrote shows it, take it from their own instructions
file in your context, otherwise from the line at the session start that opens
`[Language]`. No document of the project shows it, since devloop writes those in
English. Where none of these shows it, `start-work` and `setup-project` ask, and
no other skill does. A technical term their language uses as it stands is not
translated: „User Stories“, „Pull Request“ and „Issue“ stay as they are in
German. Address them in the singular and in the familiar form, `du` and not
`Sie`, `tú` and not `usted`, in every sentence.

**What stands in the project and on GitHub is English**: an issue, a pull
request, a comment and every file a run creates. Nothing written there or in a
commit message names the home directory, the user name on this machine or the
machine's name. The home directory is written `~`, also in a call or a message
given word for word, and in a command meant to be run the `~` stands before the
quotes, `cd ~/"my project"`. What is public once is not surely taken back.

**The name of a skill is not said to them**, neither of one they typed nor of
one that is called or missing: say what is done, what was done and what comes
next, and where something cannot go on, what is missing and what could be done
instead.

**An issue, a pull request, a spec and a task are called by their title**, which
carries the link, and never by a bare number. A file is named by its path where
the work is about the file.

**What the run can do itself it does, and hands over no step for it.** What only
they can do is said step by step, each step one command or one input as it is
typed, with no knowledge of a terminal assumed. A command the run is not sure of
it reads first in the maker's guide and gives with its source, and none the
guide warns against; where the guide gives none for their system, it says what
is needed and names no command. What another program guides itself, the sign-in
of `gh auth login` say, is not described after it.

**Where the person types a command devloop hands them** is a terminal window of
its own and not Claude Code, under Windows Git Bash, the terminal that comes
with Git for Windows, which the text has them open. The command stands in a code
block of its own, without a `!`, several as one line joined by `&&`, and it runs
from wherever they are: a `gh` command carries `--repo OWNER/REPO`, and one that
needs the project's directory starts with `cd ~/"my project" && `. Under it
stands what it asks them, their password say, and in doubt what it can ask;
where it does not end by itself, that it runs until they end it, and how; then
that they say here once it has run through, or once it runs where it does not
end, and send the error message along should one come; last what the run does
then. With nobody there that request drops. The run then reads the result
itself, never off their word, and where it is not there it says so and asks what
stood in the terminal after the command.

**When a command does not answer**, the same holds for it as for every tool
call, every skill and every agent:

- **What did not come back is tried once more, and nothing is concluded from
  it.** Where the second attempt answers, nothing is said of the first. Where it
  does not, name the call as it ran and the message that came in place of the
  answer, take no value for it that lets the run go on, and put nothing else in
  its place without saying so. With nobody there the run stops there with the
  reason named, unless the skill says otherwise for the case.
- **An empty answer is an answer, and so is an error**: an empty list, a clean
  tree, a 404 that says why, a red check. A field that every object of its kind
  carries and that comes back empty is a read that failed.
- **A command that does not finish inside its call is not started again and not
  waited for.** Every install and every run of the checks is called with ten
  minutes, 600000 milliseconds, the most a call gets. Where one ends on
  `Command timed out after`, or goes to the background, nothing is concluded from
  it: name the command, the message, and the path of its output file where one is
  named. What follows with nobody there, the skill says.
- **A refusal is a call that did not run because a hook or Claude Code turned it
  down**, and neither an answer of GitHub nor the person's own no. Its message is
  given word for word, and a cause only where the message names one. The call
  falls whole: the rest may run once, in one new call without the part that was
  the reason, where it means the same without it, and that part is named with the
  refusal. Do what the message of a guard asks, and nothing else: the same act
  under another command, in other words or through another tool is the act that
  was refused. Where the block looks wrong, say so and leave it standing. With
  them there, a second attempt that goes through is said in one line with the
  refusal; with nobody there a refused call gets none. What follows then, the
  skill says. A refusal an agent names in its report is the run's own, and an
  issue the agent has raised over it is not raised twice.

Every shell command of devloop is written for bash and goes to the Bash tool,
also where the PowerShell tool stands beside it.
