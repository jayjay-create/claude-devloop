**The unattended mode is set up in this repository only where three things
hold together**, each read and none remembered: the record of the answer to
whether work may run here with nobody there says yes; a failing gate blocks a
merge on the main branch and binds the account this runs as; and auto-merge is
on, with that gate for it to wait on. The last two are
start conditions 2 and 5 of the list in `build-work` under "Unattended
mode", and the gate, its binding and auto-merge are read off the platform as
that list spells out. The record is a section of
`docs/agents/environment.md`, one key and one value per line, read off the
main branch as last fetched and never off the working tree, which a run may
have written a moment ago, the carriage returns taken off, so that a file
committed with CRLF reads as the same file with LF:

    git fetch -q origin main && git show origin/main:docs/agents/environment.md | tr -d '\r'

`unattended-mode:` under `## Unattended mode`. A section that is not there,
a line that is missing and a value
that is neither `yes` nor `no` are none of them a yes. For this one the
record on the main branch is the state itself and not an account of it:
nothing on the platform says what the user allowed. The program that writes
the mark, `libexec/devloop-mark`, reads all three and start condition 1 again,
the same way, and writes the mark only where they hold; otherwise it names
every cause and writes nothing, and the mark is not written another way.
