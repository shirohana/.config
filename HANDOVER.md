# Handover, 2026-12-30: work laptop to home laptop

This file is temporary. It carries the backlog that lives in the work laptop's memory, which does
not travel. Its commit is dropped once the home session has taken it in.

1. **Resume prompt**: what to paste into the first session at home.
2. **Before starting**: three checks on the home laptop.
3. **Open work**: what is next and what waits for Hana.
4. **Settled on 2026-12-30**: decisions already made, with their commits.
5. **For the home laptop's memory**: two things to write there.
6. **Dropping this file**: how the temporary commit goes away.

## Resume prompt

```text
Read HANDOVER.md at the repo root, then reader-skill-plan.md and handover-skill-plan.md.
Do the checks in "Before starting" and write the two memories it asks for.
Then tell me what is open and wait for my go. Reply in Traditional Chinese with the clear-zh-tw skill.
```

## Before starting

1. **Both repos are pulled**: this one and `~/@shirohana/claude-private`. Hana pushed both from work.
2. **The skills resolve**: `write-doc`, `slack-reply`, `clear-zh-tw` and `write-rule` under `~/.claude/skills/`.
3. **`keepalive` is linked**: `claude/skills/keepalive` into `~/.claude/skills/`, or every Stop calls a missing script.

A skill that is not there is reported to Hana, never searched for or installed.

## Open work

### Reader skill

The plan is [reader-skill-plan.md](reader-skill-plan.md). Nothing is built.

- **Next, on Hana's go**: read the three skills whole and rebuild the plan's Inventory by reason. Read-only.
- **Why whole**: the Inventory was made from rule leads, and its line numbers are from 2026-12-08.
- **Checked 2026-12-30**: all five `write-doc` numbers point at other rules now.
- **Also checked**: of the seven `slack-reply` numbers past line 280, only 308 still starts a rule.
- **Then**: Hana settles the six decisions in reader-skill-plan.md, with the agent's view on each.

The agent proposed a change to the plan's Steps, and Hana has not agreed to it yet. The new skill
would be designed with Hana from the collected reasons. Only after it is final would the sentences it
replaces be removed from the three skills, one commit each. Step 4 of the plan still says to move
one reason at a time.

### Handover skill

The plan is [handover-skill-plan.md](handover-skill-plan.md). Nothing is built, and seven decisions are open.

### `write-rule`

- **Pending rule added**: "A wrong default is rewritten, never patched", commit `40352b3`. It waits for an audit.

### `keepalive`

Built 2026-12-21. Design and limits are in `claude/skills/keepalive/hooks/README.md`.

1. **Proposed, waits for Hana's go**: a ping missed under a closed lid leaves a stale row.
2. **Hand check, Hana's**: the 50-minute ping in a session of their own.
3. **Not decided**: whether the safe-stop rule requires a fixed English marker in Chinese replies.
4. **Home laptop**: check 3 of "Before starting".

The stale row, as seen on the work laptop: the sleeper ended without running `due`. The row kept a
`next` time in the past until the session ended, and the README says it is removed. The cause is
not proven. The proposal is that `segment` shows a missed ping as missed, and that the README's
Limits line says what really happens.

## Settled on 2026-12-30

1. **The `write-doc` gate**: three scripts, plus a formatter check only where the project's own formatter covers the file.
2. **Its commits**: `b09bc3a`, `c5c8289` and `123c1aa` in `claude-private`.
3. **Step 3 of the reader plan**: may be more than one commit.
4. **`THE READER HOLDS NONE OF YOUR SOURCES`**: stays in `CLAUDE.md`. The reason is in reader-skill-plan.md.

## For the home laptop's memory

1. **A backlog memory**: the "Open work" section above, as the one place status lives for this repo.
2. **A knowledge memory**: the three skills are collections, as written below.

`write-doc`, `clear-zh-tw` and `slack-reply` are "collect rules first" skills. Hana said on
2026-12-30 that they have not reviewed them in detail and have confirmed nothing in them. The
reader skill is the first one built on a finished collection, and everything in its plan can
change. `write-rule` is also a skill with weak points to improve.

So an agent working on these skills treats each rule as a candidate. It questions whether the rule
should exist, rewrites it from the right default, and says what looks wrong. It still follows them
in ordinary work, and still changes a rule file only on Hana's word.

## Dropping this file

This file is alone in its commit, whose subject starts with `handover: temporary`. Remove that one
commit and force-push. The two plans are in the commit before it and stay.
