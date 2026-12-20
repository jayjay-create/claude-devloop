#!/bin/bash
# No pipefail: grep -q ends at its first match, and the stage before it,
# cut off then, would turn a match in a long command into a pass.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)

# Blocks a call of libexec/devloop-mark with check or build, the program
# that reads whether a run with nobody there may go and writes its mark, in
# every permission mode but auto, the mode that could not be read included,
# since such a run begins only where the classifier of auto mode answers the
# prompts nobody is there to answer.
# The mode stands in the field permission_mode of a hook's input (hooks
# reference, "Common input fields") and in no file and no environment
# variable; the program reads everything else itself. The call is found in
# the text of the command, of the Bash tool and of the PowerShell tool alike,
# read off the input through libexec/devloop-field, in every directory; every
# other command passes without a word, a deletion or a read of the mark among
# them. The block is a text to the model on stderr at exit 2: it says that
# such a run begins only in auto mode and which mode the session is in, with
# the label the status bar shows for it, or that the mode could not be read,
# and that the mark is not written another way.
INPUT=$(cat)
MODE=$(printf '%s' "$INPUT" | "$HERE/../libexec/devloop-field" permission_mode)
COMMAND=$(printf '%s' "$INPUT" | "$HERE/../libexec/devloop-field" command)
# The label the status bar shows for each value: the page "Choose a permission
# mode", "Switch permission modes", the CLI tab, without the characters before
# it. A value that is none of the six is its own label, and another mode than
# auto.
case "$MODE" in
  default) LABEL="manual mode on" ;;
  acceptEdits) LABEL="accept edits on" ;;
  plan) LABEL="plan mode on" ;;
  auto) LABEL="auto mode on" ;;
  dontAsk) LABEL="don't ask on" ;;
  bypassPermissions) LABEL="bypass permissions on" ;;
  *) LABEL="$MODE" ;;
esac

# A name is a call where no letter, digit, dot, hyphen or underscore stands
# right before it, so that a path in front of it, / or \, and a quote count;
# the program's argument may stand in quotes and must end there.
Q="[\"']"
if printf '%s\n' "$COMMAND" | grep -qE "(^|[^A-Za-z0-9_.-])devloop-mark$Q?[[:space:]]+$Q?(check|build)([^A-Za-z0-9_.-]|\$)"; then
  if [ -n "$MODE" ] && [ "$MODE" != auto ]; then
    echo "Blocked by devloop: a run with nobody there begins only in auto mode, and this session is in $MODE, shown in the status bar as $LABEL. Do not write its mark another way. Tell the person what the skill says for this case." >&2
    exit 2
  elif [ -z "$MODE" ]; then
    echo "Blocked by devloop: a run with nobody there begins only in auto mode, and the permission mode of this session could not be read: the hook input carried no permission_mode. Do not write its mark another way. Tell the person that the mode could not be read, with this message, and carry on with them." >&2
    exit 2
  fi
fi
exit 0
