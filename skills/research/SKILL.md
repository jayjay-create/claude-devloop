---
name: research
description: Answer a question from primary sources
shell: bash
---

# Answer a question from primary sources

You are already the background agent: whatever reached this skill put you here so
the session it came from keeps moving. Do not spin up another one — do the work.

Your job:

1. Investigate the question against **primary sources** (official docs, source code, specs, first-party APIs), not a secondary write-up of them. Follow every claim back to the source that owns it.
2. Write the findings to a single Markdown file, in English, citing each claim's
   source and naming neither the home directory, which is written `~`, nor the
   user name on this machine.
3. Save it where the caller told you to. If it named nowhere, match whatever
   convention the repository already has for such notes, and say where you put
   it. Never leave the findings only in your own reply — the session that asked
   is not the session that reads.
4. Name in your result every call that did not answer or that a hook or Claude
   Code turned down, with the message that came back. Conclude nothing from it,
   and reach what was turned down in no other way.
