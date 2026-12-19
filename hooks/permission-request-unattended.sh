#!/bin/bash
set -uo pipefail

# A no to every permission prompt while the mark of a run with nobody there
# stands: nobody is there to answer the prompt, and the run treats the no as
# it treats every refusal, build-work under "A guard's block, with nobody
# there". The mark's third line names the session that wrote it, the
# CLAUDE_CODE_SESSION_ID libexec/devloop-mark had, and the hook holds it
# against its own: Claude Code sets the variable in every Bash call and every
# hook to the session_id of the hook's input (environment variables page,
# CLAUDE_CODE_SESSION_ID), and in a subagent's Bash call to the session's own,
# measured on Claude Code 2.1.353. So a mark a broken-off session left
# standing touches no later session with a person in it: a third line naming
# another session passes the prompt on unanswered. A mark without a third
# line, or with an empty one, and an empty variable both answer no, by the
# rule "In doubt, a run with nobody there is not blocked" in
# docs/skill-conventions.md: not standing still is not passing, and the no
# lets the run go on. The project directory is the one every hook of this
# plugin reads; the input is not read.
# The message is a text to the model: the hooks reference says under
# "PermissionRequest decision control" that the message of a deny tells Claude
# why the permission was denied. It says that nobody is there to answer the
# prompt and that nothing of the call ran; what of the call may still run
# where one part of it is the reason, the rest once in one new call unless it
# builds on that part, the part named with the refusal; has the run try
# nothing refused again or reach its result another way, and ask then whether
# anything is missing without what did not run; and says what follows on
# either answer, in the build and before it, for the main run and for a
# subagent of the review or of the planning, which raises no issue, and what
# the question is in the build with no task in hand.

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$PROJECT_DIR" 2>/dev/null || exit 0
[ -f ".claude/unattended.local" ] || exit 0

SID="${CLAUDE_CODE_SESSION_ID:-}"
THIRD=$(sed -n '3p' .claude/unattended.local 2>/dev/null)
if [ -n "$SID" ] && [ -n "$THIRD" ] && [ "$THIRD" != "$SID" ]; then
  exit 0
fi
cat <<'MSG'
{"hookSpecificOutput":{"hookEventName":"PermissionRequest","decision":{"behavior":"deny","message":"Refused by devloop: in this run with nobody there (.claude/unattended.local stands) no one answers a permission prompt. Nothing of the call ran. Where one part is the reason, the rest may run once, in one new call without that part, unless it builds on what the part does; name the part with the refusal. Try nothing refused again and reach its result no other way. Then ask whether anything is missing without what did not run: from the change, its tests, review or merge, or before the build from the plan. If nothing is, go on and name the call and this refusal: a subagent in its report, the main run in the task's pull request, before the build on the planning issue. If something is, a review or planning subagent says so in its report and raises no issue; in the build, the main run or the build subagent raises an issue carrying both, labels it raised-here and needs-human, records it as a blocker of the task, puts the task down and takes the next; before the build, the main run goes on as plan-work says for a question nobody is there to answer. In the build with no task in hand, ask instead whether anything afterwards builds on it: if so, stop with the reason named; if not, go on and name both in the last message."}}}
MSG
exit 0
