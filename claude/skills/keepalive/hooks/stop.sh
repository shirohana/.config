#!/bin/bash
# keepalive — Stop hook, registered with asyncRewake: waits in the background
# until this session's next ping is due, then exits 2 so Claude wakes and
# answers it. Every decision is ../bin/keepalive's; this file only waits and wakes.
# The hook's `timeout` in settings.json must stay above the seconds `arm`
# prints, or the sleeper is killed before it fires. Design: ./README.md.
# Requires: jq. macOS /bin/bash 3.2.
set -u

KEEPALIVE="$(cd "$(dirname "$0")/../bin" && pwd)/keepalive"
PING="Keepalive ping, sent by a hook and not by the user, to keep this session's prompt cache warm. If you are idle, reply with only the word ok: no tools, no safe-stop line. If you are in the middle of work, ignore this and carry on."

input=$(cat)
session_id=$(printf '%s' "$input" | jq -r '.session_id // empty')
armed=$(printf '%s' "$input" | bash "$KEEPALIVE" arm)
[ -n "$armed" ] || exit 0
seconds=${armed%% *}
token=${armed#* }

sleep "$seconds"
bash "$KEEPALIVE" due "$session_id" "$token" || exit 0
printf '%s\n' "$PING" >&2
exit 2
