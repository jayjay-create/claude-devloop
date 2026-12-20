**A finding that no written rule would have caught is a gap in the documents,
not only a defect in this code.** For each finding that is repaired, made a
task or handed to the check setup, read whether the rule it breaks is already
written: in `docs/agents/standards.md`, in a command `docs/agents/checks.md`
runs, or in the task's own issue, which is the case named above. Where one of
them carries it, nothing is added to them: the documents are not what
failed. Where none does, and a sentence can be written that names a situation
this project's code will meet again and what is done in it, write it as one
rule into `docs/agents/standards.md`, in the change in hand, so that the next
review reads a breach of a written rule rather than judging it again. Two
sentences fail that test and are not written: the fix restated — this file,
this function, this line — which holds for nothing but this diff; and a
sentence naming no situation of this project — handle every error, no dead
code — which the standards lens reads for without being told. What is written
is a sentence a later diff can be held against and answered yes or no. A
reason the rule needs stands after it; the story of how it was found does
not, it is in the change that carried the fix. A finding whose repair goes
against a decision of the person writes no rule: the sentence would settle
the question that is theirs. Nor does one handed to the check setup: its
object is the check table, which that skill writes under rules of its own.

**Unattended this does not fall away.** With nobody there it is the only way a
rule ever reaches the file, and the judgement that a finding is too small to be
worth a rule is made by the run that produced it.

**Writing into that file is also reading the whole of it.** Every rule there is
read again on every review, so before adding, take out a rule a command now
enforces and a rule about code that no longer exists, and say what came out,
which one and by which of the two; where nothing did, nothing is said. Where
the file still carries the line written at setup saying no rules have been
recorded yet, that line goes with the first rule written. The file keeps the
language it is already written in, whatever language the user writes in: the
lens that reads it is handed the file and not this conversation.

**Where `docs/agents/standards.md` does not exist, nothing is written and
nothing is created.** Say that the project has not been set up; the finding
goes as the rule on findings says. A rule written into a file nobody reads is
worse than a rule not written.

None of this goes into the report of the lenses, which stops at the last lens.
It is said per finding where the findings reach the person — at the close of
the task with them, and with nobody there in the pull request that carries the
rule — and not as the findings are sorted.
