# Plan: a skill for handing a session over

This is a proposal. Nothing in it is built, and every point can change.

1. **What Hana asked for**: the request, in Hana's words. Read it first.
2. **What exists today**: the rules and skills that already do part of it.
3. **The gap**: what none of them does.
4. **Decisions for Hana**: seven open points. Settle them before any edit.
5. **The first case**: what was done by hand on 2026-12-30.

## What Hana asked for

Said on 2026-12-30, at the end of a working day:

> I want to have a new skill for handover that do the things like now. I might want to press
> `/handover off work, resume tomorrow`. and then start looking for a safe checkpoint to break if
> there's something running, and gives me a prompt to resume it in the next session.

So the skill takes a reason and a time to come back, and does three things:

1. It finds a safe checkpoint to stop at, when something is still running.
2. It hands over the state, as was done by hand that day.
3. It gives Hana a prompt that resumes the work in the next session.

## What exists today

- **Safe-stop line**: the rule `CALL THE SAFE STOP` in [CLAUDE.md](claude/CLAUDE.md) ends every turn with safe or not.
- **Memory at checkpoints**: the rule `MEMORY IS REWRITTEN AT EVERY CHECKPOINT` keeps the backlog memory current.
- **`/save`**: the `save` skill writes one short row per folder into `~/.claude/saves/`.
- **`/keepalive`**: the `keepalive` skill keeps a session's prompt cache warm while Hana is away.

## The gap

- **No reason, no return time**: nothing takes "off work, resume tomorrow" and acts on it.
- **No search for a checkpoint**: the safe-stop line reports; it does not bring running work to a stop.
- **No resume prompt**: a save row is state for an agent, never a prompt for Hana to paste.
- **Nothing travels**: memory and save rows stay on the laptop they were written on.

## Decisions for Hana

1. **New skill or a mode of `save`.** Both end a session; `save` is the one the Stop hook reads.
2. **The argument.** Whether the free text changes what the skill does, or is only recorded.
3. **Another laptop.** Where the state file goes, its name, and whether it is always a temporary commit.
4. **What the file may hold.** This repo is public on GitHub, and a backlog can name people and tickets.
5. **Running work.** Wait for its checkpoint or stop it, how long to wait, and who decides.
6. **The resume prompt.** Whether it is only shown in the reply, or also kept where the next session finds it.
7. **`/keepalive`.** Whether a handover that ends the day turns it off.

## The first case

On 2026-12-30 Hana left the work laptop to continue at home. Done by hand, in this order:

1. The backlog memory was rewritten to current truth.
2. The two plans were committed, so they travel with the repo.
3. The backlog was written to `HANDOVER.md` at the repo root and committed alone, as a temporary commit.
4. Hana pushes, picks the work up at home, and force-pushes to drop the temporary commit.
5. The reply gave a resume prompt.

Nothing was running that day, so no checkpoint had to be found. That part has no case yet.
