# Work laptop additions

Rules the work laptop appends to `CLAUDE.md`; the home laptop never loads this file.
A rule lives here only while it is wrong for home. Reason: a rule inside the shared
file is read on both machines even when marked "work only".

# Execution

**PIN THE UPSTREAM, FINISH THE UNIT** – Depending on something under active change? Pin a version, finish the unit against it, then re-sync and diff — never chase upstream mid-unit. Before a finding goes outward, re-check it against your pinned build; drift is co-work, so report the drift, not a culprit.

**AN ABSENCE NAMES ITS SEARCH** *(pending rule)* – "None", "no MR" and "not found" are written with the place that was searched; a search scoped to one group, repo or token's access is not the whole instance. Reason: a group-scoped GitLab search said "no MR" for a ticket merged in a repo outside the group, and only the ticket's robot comments caught it before the message went out (2026-12-01). Sibling of the pending A COUNT IS MEASURED in `CLAUDE.md`; fold the two when both are confirmed, and move it there if it proves right at home too.
