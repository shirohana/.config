# keepalive hooks

A session left idle for an hour loses its prompt cache, and the next turn pays to read the
whole conversation again. These hooks make an idle session answer one short ping every 50
minutes, so the cache stays warm until I am back.

1. [How it works](#how-it-works): the chain from one Stop to the next ping.
2. [The row](#the-row): what the state file of a session holds.
3. [Commands](#commands): what each `keepalive` command does.
4. [Wiring](#wiring): the settings entries and the two links.
5. [Limits](#limits): where a session still goes cold.
6. [Why](#why): what was tested, and the reasons behind the numbers.

## How it works

```text
Stop, real turn    keepalive arm     reads the safe-stop line, writes the row,
                                     prints "3000 <token>" when a ping is due
                   stop.sh           sleeps 3000 s in the background
                   keepalive due     is this sleeper still the pending one, and on time?
                   exit 2            Claude wakes and replies "ok": one cache read
Stop, ping turn    keepalive arm     counts the ping, arms the next one or ends at the cap
UserPromptSubmit   keepalive busy    the pending sleeper stands down
SessionEnd         keepalive end     the row is removed
```

`arm` decides from the row it finds and the turn that just ended. A ping turn is a Stop whose
`stop_hook_active` is true.

| Row before          | Turn that ended           | Row after                     |
| ------------------- | ------------------------- | ----------------------------- |
| none or `auto`      | real, line says not safe  | `auto`, stops 3 h from now    |
| none or `auto`      | real, safe or no line     | removed                       |
| `manual`, in time   | real, any line            | `manual`, stop time unchanged |
| `manual`, past stop | real                      | judged as if there was no row |
| `off`               | any                       | unchanged, nothing armed      |
| `auto` or `manual`  | ping                      | same mode, one more ping      |
| none                | ping                      | none, nothing armed           |

- **Arming:** a ping is armed only when it would fire at or before the stop time. Otherwise the row is removed.
- **Pings per cap:** `auto` gives three pings, at 50, 100 and 150 minutes after the last real turn.
- **Late ping:** `due` refuses a sleeper that wakes more than 8 minutes late and removes the row.
- **Safe-stop line:** `arm` asks `../../save/bin/safe-stop-verdict`, the parser the save hook uses.

## The row

One file per session, `~/.claude/keepalive/<session id>`, holding one TSV line. `KEEPALIVE_DIR`
overrides the folder, and `KEEPALIVE_NOW` overrides the clock with an epoch, for tests.

| Field   | Holds                                                          |
| ------- | -------------------------------------------------------------- |
| `mode`  | `auto`, `manual` or `off`                                      |
| `until` | epoch after which no ping is armed, `0` for `off`              |
| `next`  | epoch of the pending ping, `0` when none is pending            |
| `pings` | pings answered since the last real turn                        |
| `token` | names the pending sleeper, `-` when none is pending            |
| `cwd`   | the session's folder, for `list`                               |

## Commands

| Command                       | Does                                                    |
| ----------------------------- | ------------------------------------------------------- |
| `keepalive arm`               | Stop hook JSON on stdin, prints `<seconds> <token>`     |
| `keepalive due <id> <token>`  | exits 0 when that sleeper should ping now               |
| `keepalive busy`              | UserPromptSubmit JSON on stdin, clears the pending ping |
| `keepalive end`               | SessionEnd JSON on stdin, removes the row               |
| `keepalive on <id> [time]`    | `manual` for `90m` or `2h`, default `2h`, at most `8h`  |
| `keepalive off <id>`          | `off`: this session is never armed                      |
| `keepalive auto <id>`         | removes the row, the safe-stop line decides again       |
| `keepalive list`              | every row: mode, next ping, stop time, pings, folder    |
| `keepalive segment <id>`      | the statusline text of one session, empty with no row   |

- **`on`, `off`, `auto`:** they write the row and print one line. The Stop that ends the turn arms or disarms.
- **`busy`:** it leaves `off` rows alone and keeps the mode and stop time of the others.
- **`list`:** a row whose ping is more than 8 minutes overdue is shown as `missed`.
- **Pruning:** `list` removes rows not written for 24 hours, and `off` rows after 30 days.
- **`segment`:** `♥ auto →15:40 ≤17:05` when armed, `♥ auto ≤17:05` during a turn, `♡ off` for `off`.

## Wiring

Three entries in `settings.json`. The Stop entry sits beside the save hook, in its own group.

```json
"Stop": [{ "hooks": [{ "type": "command", "asyncRewake": true, "timeout": 3300,
  "command": "bash ~/.claude/skills/keepalive/hooks/stop.sh" }] }],
"UserPromptSubmit": [{ "hooks": [{ "type": "command", "timeout": 5,
  "command": "bash ~/.claude/skills/keepalive/bin/keepalive busy" }] }],
"SessionEnd": [{ "hooks": [{ "type": "command", "timeout": 5,
  "command": "bash ~/.claude/skills/keepalive/bin/keepalive end" }] }]
```

- **Skill link:** `claude/skills/keepalive` is linked to `~/.claude/skills/keepalive`.
- **Statusline:** `statusline-command.sh` calls `keepalive segment` when the skill is linked.
- **Timeout:** keep the Stop `timeout` above the 3000 s sleep, or the sleeper is killed first.
- **Depends on:** the save skill, for `safe-stop-verdict`, and `jq`.

## Limits

- **Lid closed:** the sleeper pauses with the Mac. It wakes late, stands down, and the session is cold.
- **Waiting on a prompt:** a session stopped at a permission prompt or a question has not reached Stop, so nothing is armed.
- **Usage credits:** the cache then lives 5 minutes, and a 50-minute ping keeps nothing warm.
- **Unseen wording:** a Chinese safe-stop line in a wording the parser does not list reads as no line.
- **Cost:** every ping reads the whole conversation from the cache, for every armed session.

## Why

- **`asyncRewake`:** on Claude Code 2.1.353 a Stop hook that exits 2 after a background sleep woke an idle session, twice in a row. The docs do not promise this for an idle session.
- **Ping, not a model-made schedule:** the hook chains from Stop to Stop, so the model schedules nothing and a ping costs one `ok`.
- **50 minutes:** the cache lives 60 on a subscription. The 10 minutes left cover a slow wake.
- **Late pings stand down:** a ping after the cache is gone pays the full read it was meant to avoid.
- **`busy`:** a ping that lands in the middle of a turn is a stray instruction to a working model.
- **Caps:** a session left not safe on a Friday would otherwise ping until Monday.
- **One parser:** the save hook and this one read the same line. Two copies would judge one reply two ways as soon as a Chinese wording is added to one of them.
