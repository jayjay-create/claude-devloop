#!/bin/bash
# No pipefail: grep -q ends at its first match, and the stage before it,
# cut off then, would turn a match in a long command into a pass.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)

# Blocks, in a project set up with devloop, a call of the Bash or the
# PowerShell tool that sets the identity of a commit itself: a commit carries
# the identity git config gives and no other, and an address taken from the
# session's context becomes public with the push. Read in any mixture of upper
# and lower case, as git reads the keys user.name, user.email, author.name,
# author.email, committer.name and committer.email: -c or --config-env on a
# key; --author behind git and commit; GIT_AUTHOR_NAME, GIT_AUTHOR_EMAIL,
# GIT_COMMITTER_NAME or GIT_COMMITTER_EMAIL set, in the form of bash and of
# PowerShell; GIT_CONFIG_KEY_<n> set to a key; EMAIL set before git; git
# config given a key and a value, or adding, replacing or removing a key. The
# command is read without its comment lines, a line ending in a backslash
# joined to the next, and with every text in quotes taken out over the whole
# command, line breaks included, so that a message over several lines that
# names git -c user.email is no command; then line by line. Passes: reading a
# key, git log --author, --reset-author, a configuration file written another
# way, include.path, a variable that points git at another file, an alias, a
# key held in a variable, and what the text does not show, a command inside
# bash -c "..." or EMAIL set before a ;. The message is a text to the model, on
# stderr at exit 2: it has the run commit with the identity git config gives
# and, where git config gives none, hand the user the one line that sets both,
# carrying every duty of "Where the person types a command devloop hands them"
# in shared/every-skill.md itself, since this hook also fires in a session that
# has loaded no skill; what the run says with the line, it says in the wording
# docs/rationale.md holds under "## `hooks/pre-tool-use-identity-guard.sh`".

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$PWD}"
cd "$PROJECT_DIR" 2>/dev/null || exit 0
[ -d "docs/agents" ] || exit 0

COMMAND=$("$HERE/../libexec/devloop-field" command)
K='(user|author|committer)\.(name|email)'
R="git_(author|committer)_(name|email)[[:space:]]*=|git_config_key_[0-9]+[[:space:]]*=[[:space:]]*$K|[[:space:]](-c|--config-env)[ =]*$K=|git(\.exe)?[[:space:]][^;|&]*commit[[:space:]][^;|&]*--author|git(\.exe)?[[:space:]][^;|&]*config([[:space:]]+(--?[a-z-]+|set))*[[:space:]]+$K[[:space:]]+([^[:space:];|&)>#0-9]|[0-9]+[^[:space:]>0-9])|git(\.exe)?[[:space:]][^;|&]*config[[:space:]][^;|&]*(unset|--add|--replace-all)[^;|&]*$K|(^|[[:space:];&|(])email=[^;|&]*[[:space:]]git[[:space:]]"
# Lower case; a key in quotes and a key=value in quotes kept as a key, every
# other text in quotes q, read as one line with the line breaks as \002.
printf '%s\n' "$COMMAND" | LC_ALL=C sed -E '/^[[:space:]]*#/d' |
  LC_ALL=C awk '{ if (sub(/\\$/, " ")) printf "%s", $0; else print }' |
  LC_ALL=C tr 'A-Z\n' 'a-z\002' |
  LC_ALL=C sed -E -e "s/[\"']($K)[\"']/\1/g" -e "s/\"($K=)[^\"]*\"/\1q/g" -e "s/'($K=)[^']*'/\1q/g" -e "s/\"([^\"\\\\]|\\\\.)*\"|'[^']*'/q/g" |
  LC_ALL=C tr '\002' '\n' | grep -qE -- "$R" || exit 0

echo "Blocked by devloop: this command sets the identity of a commit itself instead of using the one git config gives. Commit with that identity, and do not set another one another way: not with git -c, --author, the variables GIT_AUTHOR_…, GIT_COMMITTER_…, EMAIL or GIT_CONFIG_…, and not with git config user.name or user.email. Not with an address from your session's context either: what stands in a commit becomes public with the push. Where git config gives no identity, git takes one from the machine or refuses to commit; then hand the user the one line that sets both, the two commands joined by &&, to type in a terminal window of its own and not here in Claude Code - under Windows in Git Bash, the terminal that comes with Git for Windows, which the text has them open - in a code block of its own without a ! in front: git config --global user.name \"NAME\" && git config --global user.email \"ADDRESS\", with NAME theirs to fill in and ADDRESS the noreply address GitHub gives their account, built from gh api user as ID+LOGIN@users.noreply.github.com. Say with it, before the line, that their commits need a name and an email address and git knows none on this machine yet, that what stands in a commit becomes public with the push, which is why you propose the address GitHub provides for that, and that this address does not reveal their own; with the line, that they put their name in and that the line holds for every project on this machine; after the line, the note that they may put their own address there instead and that it then stands public in every commit; where created_at of that same call lies before 18 July 2017, say after that note that their account is older than that day and that GitHub gives an account that old this address only once its email privacy is switched off and on again, as GitHub's email addresses reference says, https://docs.github.com/en/account-and-profile/reference/email-addresses-reference, giving that link, which you read first and whose own words you give where they now say otherwise; and last, the request to say here once the command is through and to send the error message along should one come, without that request where nobody is there, and that you then check that git knows both and commit again. After their word read whether git config gives both and commit again once it does; where it does not, say so and ask what stood in the terminal after the command." >&2
exit 2
