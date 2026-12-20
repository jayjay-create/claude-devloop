#!/bin/bash
HERE=$(cd "$(dirname "$0")" && pwd)
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$PROJECT_DIR" 2>/dev/null || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0

# How far the setup has got, read through the same program the skills read it
# with, libexec/devloop-setup-state: off the default branch as last fetched and
# never off the working tree, and here without --fetch, so that no network is
# reached at the start of a session. The branch alone cannot tell a project
# never set up from a setup written and not landed, so the directory in the
# working tree is read beside it. Every file of the setup on the branch: set
# up. Some file there, or none there and docs/agents/ in the working tree:
# set up in part, the present and the missing files by name. Nothing there and
# no directory: not set up here. Where the program cannot read the branch, its
# cause stands in place of the files, joined behind "not read, because", each
# cause being one whole clause, and the directory alone decides between the
# last two.
STATE=$("$HERE/../libexec/devloop-setup-state" "$PROJECT_DIR" 2>&1)
RC=$?
SETUP=""
if [ "$RC" -eq 0 ]; then
  REF=$(printf '%s\n' "$STATE" | sed -n 's/^ref: //p' | head -1)
  PRESENT=$(printf '%s\n' "$STATE" | sed -n 's/^present: //p' | tr '\n' ' ' | sed 's/ $//')
  MISSING=$(printf '%s\n' "$STATE" | sed -n 's/^missing: //p' | tr '\n' ' ' | sed 's/ $//')
  if [ -z "$MISSING" ]; then
    SETUP="set up"
  elif [ -n "$PRESENT" ] || [ -d "docs/agents" ]; then
    SETUP="set up in part | on $REF as last fetched: ${PRESENT:-none} | missing: $MISSING"
  fi
elif [ -d "docs/agents" ]; then
  CAUSE=$(printf '%s\n' "$STATE" | sed -n 's/^cause: //p' | head -1)
  SETUP="set up in part | on the default branch as last fetched: not read, because ${CAUSE:-the reader answered nothing} | missing: not read"
fi
if [ -z "$SETUP" ]; then
  echo "[ProjectStatus] devloop: not set up here"
  exit 0
fi

BRANCH=$(git branch --show-current 2>/dev/null)
[ -n "$BRANCH" ] || BRANCH="none"
DIRTY=$(git status --porcelain 2>/dev/null | wc -l | tr -d ' ')
echo "[ProjectStatus] branch: $BRANCH | uncommitted changes: $DIRTY | devloop: $SETUP"

# The language the setup recorded: the section "## Language" of
# docs/agents/environment.md, read through libexec/devloop-record with
# --language --line, off the default branch as last fetched, so that a session
# takes the person's language from the record where nothing they have written
# and no instructions file of theirs shows it - no document of the project
# counts, whoever wrote it -, as the opening block of every skill says; where
# the project is not set up nothing of it is printed, the exit above. The line
# reaches the run as context and not the person. Two forms, both the
# program's: the line with the language and the date, and the none line with
# the reader's cause, a value that is no name of a language among the causes.
"$HERE/../libexec/devloop-record" --language --line "$PROJECT_DIR"

# What the person is there for in this project, as the setup stored their
# answer on this machine, so that a session knows it without a question and
# takes a word of theirs that changes it, in whatever session it falls. A
# value that is none of the three counts as none.
case "$(git config devloop.presence 2>/dev/null)" in
  idea) echo "[Presence] idea | the person settles the idea; planning, build and merge run without them" ;;
  design) echo "[Presence] design | the person settles the idea and, where the work gets drafts, chooses the design; build and merge run without them" ;;
  every) echo "[Presence] every | the person is asked at every decision and releases every task" ;;
  *) echo "[Presence] none | not recorded on this machine; /devloop:start-work asks for it" ;;
esac
echo "[Presence] where the person says they want to decide more or less from now on, and no run is going alone, run setup-project for \"Changing what the person is there for\" alone"

exit 0
