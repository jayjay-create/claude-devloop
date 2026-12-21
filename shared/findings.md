**What a finding is, the reviewer who found it says, and never the run that
wrote the code.** Every finding is of one of three kinds, and the reviewer
names the kind:

1. **Harm**, one of five:
   a. a wrong result, a crash or lost data in ordinary use;
   b. a security hole an attacker can use without first controlling the
      machine, the settings or a service the project uses;
   c. a requirement of the person, or a condition the task had when its build
      began, that is not met; the reviewer quotes it;
   d. a rule of `docs/agents/standards.md`, or a sentence the run has added to
      the spec or the task since, that the change breaks. A rule the change
      itself wrote into that file does not count here;
   e. a test that stays green when the condition it is there for falls away,
      or that is skipped on GitHub. A test that only misses a variation of
      the condition, and goes red when the condition falls away, is harmless.

   The reviewer names the case of every harm: the input, the situation or the
   lines, and what goes wrong there. Under a, and under d where the rule is
   about what the program does, it says in one sentence how a user gets into
   the case in ordinary use; where it cannot, the finding is harmless.
2. **Unneeded code in the change**: what can be deleted, or replaced by
   something the project, the standard library or a dependency already there
   has, without the behaviour changing. Before calling anything unused, the
   reviewer searches the whole repository for it. Tests, security, checks of
   input and protection against data loss are never of this kind.
3. **Harmless**: everything else, code that would only have to be rebuilt
   among it, a message that stands in two places say.

**No finding** is what another open task of the same spec already covers,
except under b and where data is lost; what the person has decided for
exactly this case, in the spec or in an answer; and what an open issue for
the person carries already.

**What follows is the run's to do, never the reviewer's:**

- **Harm in the change** is repaired before the merge, however large, and
  only once every reviewer of the round has reported: a commit before that
  changes what the others read. What is repaired is the cause, at the one
  place all its cases pass, and not the reviewer's case alone. Where it is
  wrong behaviour, a test shows the case first and is red. Where that test is
  green, a second reviewer, one who did not find it, holds the test against
  the case. Where the test shows the case, the finding was wrong:
  nothing is repaired, the test stays, and the pull request names both.
  Where it does not show it, the test is written anew. Where the case cannot
  be tested, such a second reviewer holds it against the code; where the
  code does not bear it out, it falls the same way.
- **Unneeded code** is removed before the merge, and the tests stay green.
- **Harm in code already merged** is first held against the code by such a
  second reviewer. Where a task of this spec brought the code in, read off
  the pull request its lines landed with, it becomes a task of this spec that
  comes next: created under the spec and blocking every other open task not
  yet begun. Otherwise, and in the build of an issue that has no spec, it
  becomes an issue for the person.
- **Where every repair goes against a decision of the person**, they are
  asked where they are there. With nobody there the run builds what they
  decided and raises an issue for the person that names the consequence.
  Only where the merge would lose data for good or make something private
  public is the task not merged: the issue is recorded as its blocker, and
  the run takes the next.
- **Harmless** is repaired where it lies in the lines of the change, is small
  and has one right solution. Otherwise it stands in the pull request under
  the heading `Harmless findings`, one line each, the five that matter most
  at most.

**A decision of the person** is a user story or an exclusion from Stage 1,
and the design they chose themselves, in its basic idea. An interface, a name
or a message that devloop set is none: where the repair needs it changed, the
run changes it and brings the spec and the open tasks in line.

**Where a finding that is repaired, or an open question in the task, allows
several solutions and the person has decided nothing on it**, they are asked
where they are there. With nobody there the run takes the solution most
easily taken back and names it in the pull request and in the last message.

**From the second review round of a task on, one reviewer reads the commits
added since the round before, and only harm counts.** Commits that build what
the person asked for at the gate are the exception: they get a first round.
The one reviewer is handed the harm the earlier rounds found and answers two
questions. Is each of them gone, in its case and in the others of the same
cause? And does everything that worked before the repair still work? For the
second it runs the same input on the state before and after: the values just
below, at and just above every limit the repair sets, and what the callers of
the changed code pass.
Where the same harm comes back after the third repair, the task is not
merged: with the person there the run tells them so, in the message that ends
the turn; with nobody there an issue for the person is recorded as the
blocker of the task, and the run takes the next.

**Every finding is named with its kind where the findings reach the person**:
in the pull request body, and with them there what stays as it is at the
close of the task as well, and never as mechanical, small or routine. None is left in the
conversation, and none is explained away as it is named. What the build finds
beside its task is a finding too: its report names it, and a reviewer says
what it is.

**A reviewer reads this text itself, before it reads the diff, by a command
its prompt carries as it stands here:**

    ${CLAUDE_PLUGIN_ROOT}/libexec/devloop-text findings
