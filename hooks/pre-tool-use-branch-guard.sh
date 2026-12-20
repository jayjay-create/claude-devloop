#!/bin/bash
# No pipefail: grep -q ends at its first match, and the stage before it,
# cut off then, would turn a match in a long command into a pass.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)

# Blocks, on the default branch of a project set up with devloop, a write of
# the editing tool to a file of the project and a call of the Bash or the
# PowerShell tool that runs git commit: the work is done on a branch cut from
# it, and a push to it GitHub's protection of the branch holds. The command is
# searched line by line, a line ending in a backslash joined to the next and
# every text in quotes taken out of its line, for git, git's own options and
# commit, so that git log --grep commit, git commit-graph and a title naming
# git commit pass. What the text does not show passes: a commit through a git
# alias, inside bash -c "...", or a file written through the shell.

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$PROJECT_DIR" 2>/dev/null || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
[ -d "docs/agents" ] || exit 0

BRANCH=$(git branch --show-current 2>/dev/null)
[ -n "$BRANCH" ] || exit 0

DEFAULT=$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)
DEFAULT="${DEFAULT#origin/}"
if [ -z "$DEFAULT" ]; then
  for c in main master; do
    if git show-ref --verify --quiet "refs/heads/$c"; then DEFAULT="$c"; break; fi
  done
fi
[ -n "$DEFAULT" ] || exit 0
[ "$BRANCH" = "$DEFAULT" ] || exit 0

INPUT=$(cat)
TOOL=$(printf '%s' "$INPUT" | "$HERE/../libexec/devloop-field" tool_name)
case "$TOOL" in
  Edit|Write|MultiEdit)
    FILE=$(printf '%s' "$INPUT" | "$HERE/../libexec/devloop-field" file_path)
    case "$FILE" in
      /*) case "$FILE" in "$PROJECT_DIR"/*) ;; *) exit 0;; esac;;
    esac
    MSG="Blocked: writing files on the $DEFAULT branch. This workflow requires a branch cut from $DEFAULT, and the change you are about to make would land on $DEFAULT itself. Cut a branch, then do this again. If the user asked for this on $DEFAULT deliberately, say that this is blocked and why, and let them decide — do not work around it."
    ;;
  Bash|PowerShell)
    COMMAND=$(printf '%s' "$INPUT" | "$HERE/../libexec/devloop-field" command)
    JOINED=$(printf '%s\n' "$COMMAND" | LC_ALL=C awk '{ if (sub(/\\$/, " ")) printf "%s", $0; else print }')
    # A value of one of git's own options: no blank and none of ; | & ( ).
    V="[^[:space:];|&()]+"
    printf '%s\n' "$JOINED" | LC_ALL=C sed -E "s/\"([^\"\\\\]|\\\\.)*\"|'[^']*'/Q/g" |
      grep -qE "(^|[^A-Za-z0-9_.-])git(\.exe)?([[:space:]]+(-[Cc][[:space:]]*$V|--(git-dir|work-tree|namespace|super-prefix|config-env|exec-path)[[:space:]]+$V|--?[A-Za-z-]+(=$V)?))*[[:space:]]+commit([^A-Za-z0-9_-]|\$)" || exit 0
    MSG="Blocked: committing on the $DEFAULT branch. This workflow requires a branch cut from $DEFAULT, and the commit you are about to make would land on $DEFAULT itself. Cut a branch, then do this again. If the user asked for this on $DEFAULT deliberately, say that this is blocked and why, and let them decide — do not work around it."
    ;;
  *)
    exit 0
    ;;
esac

echo "$MSG" >&2
exit 2
