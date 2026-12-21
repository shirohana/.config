---
name: keepalive
description: Keep this session's prompt cache warm while I am away, stop doing so, or list the sessions being kept alive — `/keepalive [90m|2h|off|auto|list]`. Use when I invoke /keepalive, or ask to keep this session alive, to stop keeping it alive, or which sessions are kept alive. A session whose safe-stop line says not safe is kept alive by a Stop hook with no invocation; this skill is the manual switch.
---

# Keepalive

Run one command, chosen by what I asked. `K` is `~/.claude/skills/keepalive/bin/keepalive`.

| I asked                           | Run                                      |
| --------------------------------- | ---------------------------------------- |
| `/keepalive`, or to keep it alive | `$K on ${CLAUDE_SESSION_ID}`             |
| a length, such as `90m` or `2h`   | `$K on ${CLAUDE_SESSION_ID} <length>`    |
| `off`, or to stop                 | `$K off ${CLAUDE_SESSION_ID}`            |
| `auto`                            | `$K auto ${CLAUDE_SESSION_ID}`           |
| `list`, `status`, or which ones   | `$K list`                                |

Then reply with what the command printed, in one line, and end the turn.

- **Do not schedule anything.** The Stop hook at the end of this turn starts the pings. No `CronCreate`, no `/loop`, no background sleep.
- **A ping is a hook message.** It asks for `ok`. Reply with only that word, unless you are in the middle of work.
- **`off` holds for the whole session.** Only `on` or `auto` lifts it.
- **`on` is at most `8h`.** Past that the command refuses; tell me, do not retry with less.

How the hooks work, the row format and the limits: [hooks/README.md](./hooks/README.md).
