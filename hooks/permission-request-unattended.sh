#!/bin/bash
set -uo pipefail

# A no to every permission prompt while the mark of a run with nobody there
# stands: nobody is there to answer the prompt, and the run treats the no as
# it treats every refusal, build-work under "A guard's block, with nobody
# there". The mark's one line names the session that wrote it, the
# CLAUDE_CODE_SESSION_ID libexec/devloop-mark had, and the hook holds it
# against its own: Claude Code sets the variable in every Bash call and every
# hook to the session_id of the hook's input (environment variables page,
# CLAUDE_CODE_SESSION_ID), and in a subagent's Bash call to the session's own,
# measured on Claude Code 2.1.353. So a mark a broken-off session left
# standing touches no later session with a person in it: a line naming
# another session passes the prompt on unanswered. An empty mark and an
# empty variable both answer no, by the
# rule "In doubt, a run with nobody there is not blocked" in
# docs/skill-conventions.md: not standing still is not passing, and the no
# lets the run go on. The project directory is the one every hook of this
# plugin reads; the input is not read.
# The message is a text to the model: the hooks reference says under
# "PermissionRequest decision control" that the message of a deny tells Claude
# why the permission was denied. It says what of the call may still run and what
# is asked then, and leaves what follows on the answer to the running skill,
# which says it under its own section on a refusal with nobody there; a subagent
# of the review or the planning reads no such section, so its duty stands here.

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$PROJECT_DIR" 2>/dev/null || exit 0
[ -f ".claude/unattended.local" ] || exit 0

SID="${CLAUDE_CODE_SESSION_ID:-}"
OWNER=$(sed -n '1p' .claude/unattended.local 2>/dev/null)
if [ -n "$SID" ] && [ -n "$OWNER" ] && [ "$OWNER" != "$SID" ]; then
  exit 0
fi
cat <<'MSG'
{"hookSpecificOutput":{"hookEventName":"PermissionRequest","decision":{"behavior":"deny","message":"Refused by devloop: nobody is there to answer a permission prompt in this run, and nothing of the call ran. Where one part is the reason, the rest may run once, in one new call without that part, unless it builds on it. Try nothing refused again and reach its result no other way. Then ask whether anything is missing without what did not run, and name the call and this message where the running skill says for a refusal with nobody there: where nothing is missing, go on; where something is, do what the skill says for that. A subagent of the review or the planning puts both in its report and raises no issue."}}}
MSG
exit 0
