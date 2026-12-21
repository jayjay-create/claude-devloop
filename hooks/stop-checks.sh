#!/bin/bash
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
cat >/dev/null

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
CHECKS="$PROJECT_DIR/docs/agents/checks.md"
STATE="$PROJECT_DIR/.claude/check-attempts.local"
MAX=3

[ -f "$CHECKS" ] || exit 0
RUNNER=$(grep -m1 '^runner:' "$CHECKS" | sed 's/^runner:[[:space:]]*//')
# A carriage return at the line's end is taken off: where git checked the
# table out with CRLF, or it was committed so, the runner's last word would
# carry it and no check would run.
RUNNER="${RUNNER%$'\r'}"

FAILED=""
# A status in none of its four forms, read through libexec/devloop-check-table:
# one red entry beside the red classes, counted with them, since a class
# whose status is not filled runs in no hook and setup-checks alone writes the
# table.
CELLS=$("$HERE/../libexec/devloop-check-table" "$CHECKS" 2>/dev/null)
if [ -n "$CELLS" ]; then
  FAILED="
--- docs/agents/checks.md: a status in none of its four forms ---
$CELLS
Call setup-checks for each row named here; nobody else writes this table."
fi
[ -n "$RUNNER" ] && while IFS='|' read -r _ class _ target _ _ blocking status _; do
  class=$(echo "$class" | sed -e "s/^[[:space:]]*//" -e "s/[[:space:]]*$//" -e "s/\`//g")
  target=$(echo "$target" | sed -e "s/^[[:space:]]*//" -e "s/[[:space:]]*$//" -e "s/\`//g")
  blocking=$(echo "$blocking" | sed -e "s/^[[:space:]]*//" -e "s/[[:space:]]*$//" -e "s/\`//g")
  status=$(echo "$status" | sed -e "s/^[[:space:]]*//" -e "s/[[:space:]]*$//" -e "s/\`//g")
  [ "$blocking" = "yes" ] || continue
  [ "$status" = "filled" ] || continue
  [ -n "$target" ] && [ "$target" != "-" ] || continue
  OUT=$(cd "$PROJECT_DIR" && $RUNNER "$target" 2>&1); RC=$?
  if [ "$RC" -ne 0 ]; then
    # A tool of the chain not found on the search path the chain runs under,
    # read through libexec/devloop-missing-tool: the check did not run and found
    # nothing, the tool is named, and what closes it belongs in the
    # repository.
    if MISSING=$(printf '%s\n' "$OUT" | "$HERE/../libexec/devloop-missing-tool" "$RC"); then
      OUT="This check did not run and found nothing: $MISSING is not found on the search path the chain runs under. What closes that belongs in the repository and not in this session - the directory of $MISSING on the PATH the runner uses, or the target calling $MISSING by the path the installer wrote to - so that the next shell and the next person meet it; docs/agents/environment.md says where it stands. The output:
$OUT"
    fi
    FAILED="$FAILED
--- $class ($RUNNER $target) ---
$OUT"
  fi
done < <(grep '^|' "$CHECKS" | grep -v '^|[[:space:]]*-' | tail -n +2)

if [ -z "$FAILED" ]; then
  rm -f "$STATE"
  exit 0
fi

SIG=$(echo "$FAILED" | grep '^--- ' | cksum | cut -d' ' -f1)
PREV=""; COUNT=0
[ -f "$STATE" ] && { PREV=$(cut -d' ' -f1 "$STATE"); COUNT=$(cut -d' ' -f2 "$STATE"); }
if [ "$SIG" = "$PREV" ]; then COUNT=$((COUNT+1)); else COUNT=1; fi
mkdir -p "$(dirname "$STATE")"
echo "$SIG $COUNT" > "$STATE"

if [ "$COUNT" -gt "$MAX" ]; then
  exit 0
fi

if [ "$COUNT" -eq "$MAX" ]; then
  # Where a command is typed is the same on every surface and every system, as
  # "Where the person types a command devloop hands them" in
  # shared/every-skill.md has it, and the message carries every duty of that
  # rule itself, since this hook also fires in a session that has loaded no
  # skill. What the run says to the user there, it says in the wording
  # docs/rationale.md holds under "## `shared/every-skill.md`", the point "Where
  # the person types a command devloop hands them".
  WHERE="in a terminal window of its own and not in Claude Code - under Windows in Git Bash, the terminal that comes with Git for Windows, which they open - in a code block of its own without a !, several commands as one line joined by &&, the noun where a pronoun could point at two things; under it what it asks where it asks something, in doubt what it can ask, and where it does not end by itself that it runs until they end it and how; then the request to say here once it is through and to send the error message along should one come, without that request where nobody is there; last what you do then. What the command was to bring about you read yourself and never off their word; where it is not there, say so and ask what stood in the terminal after the command"
  echo "Still failing after $MAX attempts. Stop trying. Do not run another variation of what already failed.

Hand this to the human in a form they can act on in one step. Pick whichever fits:
  - a command, as it runs from wherever they are, and what to look for in the output, with where they type it: $WHERE
  - a small script that gathers the versions, paths and environment this needs, ready to run
  - a smaller case that reproduces the failure away from the rest of the project
  - a named question only they can answer, with what each answer would change

Say what you were trying to do, what you tried, and what the failure actually
says. Name the candidate causes a diagnosis already ruled out, so nobody spends
the time again. Then wait for them. A run with nobody there does not wait: it
does what build-work says for it under \"When the turn-end hook hands the
problem over\". Failing checks:$FAILED" >&2
  exit 2
fi

echo "Checks are failing (attempt $COUNT of $MAX). Fix this before reporting done.
A failure in the unit, integration or end-to-end class does not name its cause.
Run diagnose-bug on it rather than another guess. The other six classes print
their cause in the output below and are fixed directly. A class whose output
opens on \"This check did not run\" is not red from the code: put what closes
it into the repository, as that line says, and run it again.$FAILED" >&2
exit 2
