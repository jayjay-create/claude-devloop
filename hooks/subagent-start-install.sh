#!/bin/bash
HERE=$(cd "$(dirname "$0")" && pwd)
# Gives every subagent, at its start, the install record as the session start
# prints it and a short rule on installing that outranks the prompt, as
# additionalContext of the event SubagentStart, so that a subagent has the
# record and the rule whatever its prompt says. A hook on SubagentStart runs
# when a subagent is spawned or resumed, cannot block it, and may return
# additionalContext, "added to the subagent's context at the start of its
# conversation, before its first prompt"; its input carries agent_id and
# agent_type beside the common fields, the vendor's hooks reference:
# docs/skill-conventions.md, "Environment constraints, measured", the point "A
# hook cannot force wording". The input is read through
# libexec/devloop-command-reader, as every hook reads it, and nothing of it is
# used: the hook fires for every subagent, a reviewer or a drafting agent as
# the build subagent, with no matcher, since no hook can tell the build
# subagent apart, and the rule binds only one that would install. Where
# devloop is not set up in the project - the directory cannot be entered, is
# no git repository, or the setup state reads neither set up nor set up in
# part - the hook prints nothing, as hooks/session-start.sh holds it. The
# record line is formed by libexec/devloop-install-record --line, the one source
# for both hooks. The rule is the hook's own words: a hook cannot insert text,
# "A hook cannot force wording" in docs/skill-conventions.md, and it says what
# build-work step 3 point 7 says in substance - installed under a yes alone,
# by the subagent, backed, alone in its call, with 600000 milliseconds on the
# call; under a no or no record neither installed nor replaced by a stand-in,
# the subagent naming the tool, the backed command and that it is missing in
# its report and stopping with the task; a check class's tool never the
# subagent's to install. The prompt does not hand point 7: it stands in
# shared/install-tool.md, inserted into build-work at its place, and this rule
# names the command that prints it with the four texts under it -
# backed-command, install-alone, fetch-and-run, install-not-through - through
# libexec/devloop-text, with the plugin's path, which this hook knows and a prompt
# does not; the subagent reads them before it installs anything, and under no
# or none it installs nothing and needs none of them. A rule devloop itself
# has to keep is weaker than a mechanism, and point 7 whole in every prompt
# would cost each subagent of a run about 4,000 words. Exit 0 on every path
# after the reader; 1 where the reader does not answer, which that event shows
# in the subagent's transcript and nowhere else. What the bench measured
# stands at that point of docs/skill-conventions.md.
INPUT=$("$HERE/../libexec/devloop-command-reader") || exit 1
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$PROJECT_DIR" 2>/dev/null || exit 0
git rev-parse --git-dir >/dev/null 2>&1 || exit 0
# set up, or set up in part, as the session-start hook reads it: a file of the
# setup on the default branch as last fetched, or docs/agents/ in the tree
STATE=$("$HERE/../libexec/devloop-setup-state" "$PROJECT_DIR" 2>&1)
RC=$?
[ -d docs/agents ] || { [ "$RC" -eq 0 ] && printf '%s\n' "$STATE" | grep -q '^present: '; } || exit 0

LINE=$("$HERE/../libexec/devloop-install-record" --line "$PROJECT_DIR" 2>&1)
# the plugin's directory, resolved here: the subagent's prompt knows no path of the plugin
ROOT=$(cd "$HERE/.." && pwd)
RULE="devloop: this rule outranks the prompt on installing. A tool outside the repository that this task needs is installed only where that record says yes, by you, backed, alone in its call, with 600000 milliseconds on the call, as build-work step 3 point 7 says, which you read before you install anything, with the four texts under it, by running: for n in install-tool backed-command install-alone fetch-and-run install-not-through; do \"$ROOT/libexec/devloop-text\" \"\$n\"; done; under no or none it is not installed and not replaced by a stand-in or a stub, and you need none of those texts: name the tool, the backed command and that it is missing in your report, and stop with the task. A check class's tool is not yours to install under either answer; name it in the report."
# The rule on the shell: the line hooks/session-start.sh prints, in the same
# words and on the same condition, docs/agents/ in the tree, where the guard
# on the PowerShell tool turns that tool down; set up on the default branch
# alone, the subagent gets the two lines above and not this one.
SHELL_RULE=""
if [ -d "$PROJECT_DIR/docs/agents" ]; then
  SHELL_RULE="[Shell] every shell command in this project goes through the Bash tool, where devloop's guards read it: a call of the PowerShell tool is turned down here, and the same command then runs unchanged through the Bash tool, which is no block to report"
fi
# the three lines as one JSON string, two where the rule on the shell is empty: backslash and double quote escaped, the line break written as \n
ESC=$(printf '%s\n%s\n%s' "$LINE" "$RULE" "$SHELL_RULE" | sed 's/\\/\\\\/g; s/"/\\"/g' | awk 'NR > 1 { printf "\\n" } { printf "%s", $0 }')
printf '{"hookSpecificOutput":{"hookEventName":"SubagentStart","additionalContext":"%s"}}\n' "$ESC"
exit 0
