#!/bin/bash
# No pipefail: grep -q ends at its first match, and the stage before it,
# cut off then, would turn a match in a long command into a pass.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)

# Two duties, both on the permission mode of the session, which only a hook's
# input carries, in the field permission_mode (hooks reference, "Common input
# fields"): no file and no environment variable carries it. Beside a call of
# libexec/devloop-permission-mode the hook states the mode as additionalContext
# (hooks reference, "Add context for Claude") where the command goes through;
# that is how a skill reads start condition 4 of the mode with nobody there.
# And it blocks a call of libexec/devloop-mark with build or plan, the program
# that writes the mark of a run with nobody there, in every mode but auto,
# the mode that could not be read included, since such a run begins only
# where the classifier of auto mode answers the prompts nobody is there to
# answer; the program reads the record of the mode and the other start
# conditions itself. Both calls are found in the text of the command, of the
# Bash tool and of the PowerShell tool alike, read off the input through
# libexec/devloop-field, in every directory; every other command passes
# without a word, a deletion or a read of the mark among them. A command that
# calls both is blocked outside auto, with no statement beside the block, and
# goes through in auto with the statement. The statement and the blocks are
# texts to the model, the statement as additionalContext and a block on
# stderr at exit 2: the statement names the mode and the label the status bar
# shows for it, or says that the mode could not be read; a block says that
# the mark is written only in auto mode and which mode the session is in, or
# that the mode could not be read, that the mark is not written another way
# and that the run with nobody there does not start, and has the run say so
# to the user in the next message with which it ends its turn with text.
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
if printf '%s\n' "$COMMAND" | grep -qE "(^|[^A-Za-z0-9_.-])devloop-mark$Q?[[:space:]]+$Q?(build|plan)([^A-Za-z0-9_.-]|\$)"; then
  if [ -n "$MODE" ] && [ "$MODE" != auto ]; then
    echo "Blocked by devloop: the mark for a run with nobody there is written only in auto mode, and this session is in $MODE, shown in the status bar as $LABEL. Do not write the mark another way. The run with nobody there does not start: tell the user so with the sentence the skill gives for start condition 4, in the next message with which you end your turn with text, and carry on with them." >&2
    exit 2
  elif [ -z "$MODE" ]; then
    echo "Blocked by devloop: the mark for a run with nobody there is written only in auto mode, and the permission mode of this session could not be read: the hook input carried no permission_mode. Do not write the mark another way. The run with nobody there does not start: say that the mode could not be read, with this message, in the next message with which you end your turn with text, and carry on with the user." >&2
    exit 2
  fi
fi
if printf '%s\n' "$COMMAND" | grep -qE '(^|[^A-Za-z0-9_.-])devloop-permission-mode([^A-Za-z0-9_.-]|$)'; then
  if [ -n "$MODE" ]; then
    TEXT="devloop: the permission mode of this session is $MODE, shown in the status bar as $LABEL."
  else
    TEXT="devloop: the permission mode of this session could not be read: the hook input carried no permission_mode."
  fi
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","additionalContext":"%s"}}\n' "$TEXT"
fi
exit 0
