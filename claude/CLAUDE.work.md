# Work laptop additions

Rules the work laptop appends to `CLAUDE.md`; the home laptop never loads this file.
A rule lives here only while it is wrong for home. Reason: a rule inside the shared
file is read on both machines even when marked "work only".

# Execution

**PIN THE UPSTREAM, FINISH THE UNIT** – Depending on something under active change? Pin a version, finish the unit against it, then re-sync and diff — never chase upstream mid-unit. Before a finding goes outward, re-check it against your pinned build; drift is co-work, so report the drift, not a culprit.

# Subagents

**PUBLISH ONE FILE PER SUBAGENT** *(pending rule)* – To publish or republish local files as Artifacts, an Opus coordinator spawns one Sonnet subagent per file; each reads its whole file and publishes it (a republish reads the live URL first, then `force: true`), and the coordinator only collects `file URL` lines. Reason: the Artifact tool refuses a file the session has not read in full, and one session could not read six 150 KB pages (2026-11-13).
