# search-driven-development

A coding-agent skill that stops agents from hand-rolling code whose cases the outside world
defines.

Before each new function or class the agent asks who defines its cases. If the repo does, it
checks for an existing helper and writes the code, however long. If a format, protocol,
standard, published algorithm, human input, timing, or an irreversible mistake does, it calls a
function it can name or searches installed packages, the registry and GitHub before the first
edit, verifies source and tests at a pinned version, respects licences, and logs each decision
with its evidence level. Proposals are checked against what already exists before any work.

Files: [SKILL.md](SKILL.md), [references/evaluation.md](references/evaluation.md).

## Always-on rule

A description alone does not load the skill for small tasks such as "add p95 latency". Put this
rule in `AGENTS.md` and in every subagent brief:

```text
SEARCH BEFORE BUILDING: who defines the cases?
Before writing a new function or class, decide from the task text. Size is not the test.
YOURS: every case follows from the task and this repo's own types and conventions. Reuse this repo's helper if one exists, otherwise write it now. Nothing outside the repo, nothing to log.
THE OUTSIDE WORLD'S (do not hand-roll) if any holds: (a) behaviour fixed by a format, protocol, standard, published algorithm or statistic, or another program; (b) inputs from humans or other systems: text, names, dates, paths, URLs, versions, units, currency; (c) depends on time or order: concurrency, retries, timeouts, expiry, shutdown, partial failure; (d) a mistake would pass the tests and cannot be undone: security checks, deleting or overwriting files and records, stored or versioned data, exact arithmetic such as rounding and currency; (e) a known mechanism with its own name; (f) third special case in the same code.
Then: call the stdlib or installed function you can name and read its docs once. If (d) holds or you cannot name one, read .agents/skills/search-driven-development/SKILL.md and search before the first edit.
```

## Installation

```bash
npx skills add Lu1sDV/skillsmd search-driven-development
# or manually
cp -r search-driven-development ~/.claude/skills/
```
