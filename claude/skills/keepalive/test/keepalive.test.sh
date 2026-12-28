#!/bin/bash
# keepalive.test.sh — runs ../bin/keepalive (or $KEEPALIVE_BIN) against a temp folder
# and a fixed clock. Fails on: any row below whose result differs from the spec in
# ../hooks/README.md; prints "FAIL <row>: expected … got …" and exits with the count.
# Leaves open: ../hooks/stop.sh, the settings entries and the statusline, which nothing
# here runs, and `date`/`stat` on systems other than macOS.
set -u

BIN="${KEEPALIVE_BIN:-$(cd "$(dirname "$0")/../bin" && pwd)/keepalive}"
export TZ=UTC
NOW=1700000000   # 2023-11-14 22:13:20 UTC, in the past so fresh files are never "old"
export KEEPALIVE_NOW=$NOW
MAIN_DIR=$(mktemp -d); KEEPALIVE_DIR=$MAIN_DIR; export KEEPALIVE_DIR
OUTSIDE=$(mktemp -d)
trap 'rm -rf "$MAIN_DIR" "$OUTSIDE"' EXIT
FAILS=0
S=sess-1
SAFE_MSG=$'hi\n\nSafe to drop: nothing was changed or started this turn.'
UNSAFE_MSG=$'hi\n\nNot safe to drop: a build is still running.'

# ---- helpers ----

fail() { printf 'FAIL %s: expected %s got %s\n' "$1" "$2" "$3"; FAILS=$((FAILS + 1)); }
expect() { [ "$2" = "$3" ] || fail "$1" "[$2]" "[$3]"; }
expect_match() { [[ $3 =~ $2 ]] || fail "$1" "match /$2/" "[$3]"; }

reset() { rm -rf "${KEEPALIVE_DIR:?}"/*; KEEPALIVE_NOW=$NOW; }
at() { KEEPALIVE_NOW=$1; }
stop_json() { # <id> <stop_hook_active> <message>
  jq -n --arg id "$1" --argjson a "$2" --arg m "$3" \
    '{session_id:$id,cwd:"/Users/x/proj",stop_hook_active:$a,hook_event_name:"Stop",last_assistant_message:$m}'
}
arm_real() { stop_json "${2:-$S}" false "$1" | "$BIN" arm; }
arm_ping() { stop_json "${2:-$S}" true "${1:-ok}" | "$BIN" arm; }
busy() { jq -n --arg id "${1:-$S}" '{session_id:$id,cwd:"/x"}' | "$BIN" busy; }
row() { cat "$KEEPALIVE_DIR/${1:-$S}" 2>/dev/null || echo NOROW; }
field() { row "${2:-$S}" | cut -f"$1"; }   # 1 mode 2 until 3 next 4 pings 5 token 6 cwd

switch() { "$BIN" "$@" >/dev/null; }   # on / off / auto, without their one-line reply
# an unsafe real turn at the current clock; row becomes auto, pending
arm_auto() { arm_real "$UNSAFE_MSG" >/dev/null; }

# ---- rows ----

reset; out=$(arm_real "$UNSAFE_MSG"); tok=$(field 5)
expect 'unsafe real turn arms auto: output' "3000 $tok" "$out"
expect 'unsafe real turn arms auto: row' "auto	$((NOW + 10800))	$((NOW + 3000))	0	$tok	/Users/x/proj" "$(row)"

reset; out=$(arm_real "$SAFE_MSG")
expect 'safe real turn leaves no row: output' "" "$out"
expect 'safe real turn leaves no row: row' NOROW "$(row)"

reset; out=$(arm_real "just an answer")
expect 'real turn with no safe-stop line leaves no row: output' "" "$out"
expect 'real turn with no safe-stop line leaves no row: row' NOROW "$(row)"

reset; out=$(arm_real '不能直接結束：還有一項要確認。')
expect_match 'chinese not-safe line arms auto: output' '^3000 ' "$out"
expect 'chinese not-safe line arms auto: mode' auto "$(field 1)"

reset; arm_auto; arm_real "$SAFE_MSG" >/dev/null
expect 'safe turn removes an auto row' NOROW "$(row)"

reset; arm_auto; old=$(field 5); at $((NOW + 3000)); out=$(arm_ping)
expect 'ping turn counts and re-arms: pings' 1 "$(field 4)"
expect 'ping turn counts and re-arms: token changes' yes "$([ "$(field 5)" != "$old" ] && echo yes)"
expect 'ping turn counts and re-arms: output' "3000 $(field 5)" "$out"
expect 'ping turn counts and re-arms: until unchanged' $((NOW + 10800)) "$(field 2)"
expect 'ping turn counts and re-arms: next' $((NOW + 6000)) "$(field 3)"

reset; out=$(arm_ping)
expect 'ping turn with no row arms nothing: output' "" "$out"
expect 'ping turn with no row arms nothing: row' NOROW "$(row)"

reset; arm_auto
o1=$(at $((NOW + 3000)); arm_ping); o2=$(at $((NOW + 6000)); arm_ping)
at $((NOW + 9000)); o3=$(arm_ping)
expect_match 'auto gives three pings then ends: ping 1' '^3000 ' "$o1"
expect_match 'auto gives three pings then ends: ping 2' '^3000 ' "$o2"
expect 'auto gives three pings then ends: third turn prints nothing' "" "$o3"
expect 'auto gives three pings then ends: row gone' NOROW "$(row)"

reset; arm_auto; at $((NOW + 3000)); "$BIN" due "$S" "$(field 5)"
expect 'due accepts the pending token on time' 0 $?

reset; arm_auto; "$BIN" due "$S" other-token
expect 'due refuses another token' 1 $?

reset; arm_auto; tok=$(field 5); busy; "$BIN" due "$S" "$tok"; rc=$?
expect 'due refuses after busy: exit' 1 $rc
expect 'due refuses after busy: row' "auto	$((NOW + 10800))	0	0	-	/Users/x/proj" "$(row)"

reset; arm_auto; tok=$(field 5); at $((NOW + 3000 + 481)); "$BIN" due "$S" "$tok"; rc=$?
expect 'due refuses a late sleeper and removes the row: exit' 1 $rc
expect 'due refuses a late sleeper and removes the row: row' NOROW "$(row)"

reset; arm_auto; tok=$(field 5); at $((NOW + 3000 + 480)); "$BIN" due "$S" "$tok"
expect 'due accepts at the edge of the grace' 0 $?

reset; switch on "$S"
expect 'on defaults to two hours: row' "manual	$((NOW + 7200))	0	0	-	-" "$(row)"

reset; switch on "$S" 90m; m=$(field 2); switch on "$S" 3h
expect 'on takes minutes and hours: 90m' $((NOW + 5400)) "$m"
expect 'on takes minutes and hours: 3h' $((NOW + 10800)) "$(field 2)"

reset; switch on "$S" 1h; before=$(row)
switch on "$S" 9h 2>/dev/null; rc=$?
expect 'on refuses more than eight hours: exit' 1 $rc
expect 'on refuses more than eight hours: row unchanged' "$before" "$(row)"
switch on "$S" 8h; expect 'on accepts exactly eight hours' $((NOW + 28800)) "$(field 2)"
switch on "$S" 1h
for bad in abc 2d 0h; do
  before=$(row); switch on "$S" "$bad" 2>/dev/null; rc=$?
  expect "on refuses a duration it cannot read: $bad exit" 1 $rc
  expect "on refuses a duration it cannot read: $bad row" "$before" "$(row)"
done

reset; switch on "$S" 3h; out=$(arm_real "$SAFE_MSG")
expect_match 'manual arms on a safe turn: output' '^3000 ' "$out"
expect 'manual arms on a safe turn: mode' manual "$(field 1)"

reset; switch on "$S" 3h; arm_real "$UNSAFE_MSG" >/dev/null
expect 'manual keeps its stop time on an unsafe turn' $((NOW + 10800)) "$(field 2)"

reset; switch on "$S" 30m; at $((NOW + 1801)); arm_real "$SAFE_MSG" >/dev/null
expect 'manual past its stop time is judged by the line: safe' NOROW "$(row)"
reset; switch on "$S" 30m; at $((NOW + 1801)); arm_real "$UNSAFE_MSG" >/dev/null
expect 'manual past its stop time is judged by the line: unsafe mode' auto "$(field 1)"
expect 'manual past its stop time is judged by the line: unsafe until' $((NOW + 1801 + 10800)) "$(field 2)"

reset; switch on "$S" 30m; out=$(arm_real "$UNSAFE_MSG")
expect 'manual ends when the next ping would pass the stop time: output' "" "$out"
expect 'manual ends when the next ping would pass the stop time: row' NOROW "$(row)"

reset; switch off "$S"; out=$(arm_real "$UNSAFE_MSG")
expect 'off arms nothing on an unsafe turn: output' "" "$out"
expect 'off arms nothing on an unsafe turn: row' "off	0	0	0	-	-" "$(row)"
out=$(arm_ping)
expect 'off arms nothing on a ping turn' "" "$out"

reset; switch off "$S"; before=$(row); busy
expect 'busy leaves an off row alone' "$before" "$(row)"

reset; arm_auto; switch auto "$S"; expect 'auto removes the row' NOROW "$(row)"
out=$(arm_real "$UNSAFE_MSG")
expect_match 'auto removes the row, then an unsafe turn arms' '^3000 ' "$out"

reset; arm_auto; jq -n --arg id "$S" '{session_id:$id,cwd:"/x"}' | "$BIN" end
expect 'end removes the row' NOROW "$(row)"

reset; expect 'segment with no row prints nothing' "" "$("$BIN" segment "$S")"
arm_auto
expect 'segment armed' "♥ auto →$(date -r $((NOW + 3000)) +%H:%M) ≤$(date -r $((NOW + 10800)) +%H:%M)" "$("$BIN" segment "$S")"
expect 'segment armed: literal clock' '♥ auto →23:03 ≤01:13' "$("$BIN" segment "$S")"
busy
expect 'segment during a turn' '♥ auto ≤01:13' "$("$BIN" segment "$S")"
switch on "$S" 2h
expect_match 'segment manual' '^♥ manual ≤00:13$' "$("$BIN" segment "$S")"
arm_real "$SAFE_MSG" >/dev/null
expect_match 'segment manual armed says manual' '^♥ manual →' "$("$BIN" segment "$S")"
switch off "$S"
expect 'segment off' '♡ off' "$("$BIN" segment "$S")"

reset; arm_auto; at $((NOW + 100))
expect_match 'list shows a row: fields' "^$S	auto	next 23:03	stop 01:13	pings 0	/Users/x/proj$" "$("$BIN" list)"
at $((NOW + 3000 + 481))
expect_match 'list marks an overdue one missed' "next missed" "$("$BIN" list)"

age_file() { touch -t "$(date -r $((NOW - $2)) +%Y%m%d%H%M.%S)" "$KEEPALIVE_DIR/$1"; }
reset; arm_auto; age_file "$S" 86401; "$BIN" list >/dev/null
expect 'list prunes a row not written for 24 hours' NOROW "$(row)"
reset; arm_auto; age_file "$S" 86000; "$BIN" list >/dev/null
expect 'list keeps a row written within 24 hours' auto "$(field 1)"
reset; switch off "$S"; age_file "$S" $((86400 * 29)); "$BIN" list >/dev/null
expect 'list keeps an off row for 30 days' off "$(field 1)"
age_file "$S" $((86400 * 31)); "$BIN" list >/dev/null
expect 'list prunes an off row after 30 days' NOROW "$(row)"

mkdir -p "$OUTSIDE/in/keep"; KEEPALIVE_DIR="$OUTSIDE/in/keep"   # '../x' would land in $OUTSIDE/in
switch on '../x' 2>/dev/null; rc=$?
expect 'a session id with a slash is refused: on exit' 1 $rc
expect 'a session id with a slash is refused: on created no file' "keep" "$(ls -A "$OUTSIDE/in")"
out=$(stop_json '../x' false "$UNSAFE_MSG" | "$BIN" arm 2>/dev/null); rc=$?
expect 'a session id with a slash is refused: arm silent' "" "$out"
expect 'a session id with a slash is refused: arm exit' 1 $rc
expect 'a session id with a slash is refused: arm created no file' "keep" "$(ls -A "$OUTSIDE/in")"
for bad in '' 'a b' 'a/b'; do
  switch off "$bad" 2>/dev/null
  expect "a bad session id is refused: [$bad]" "keep" "$(ls -A "$OUTSIDE/in")"
done
expect 'a bad session id is refused: folder stays empty' "" "$(ls -A "$OUTSIDE/in/keep")"

# ---- what the switch commands say ----
reset
expect 'on says until when' 'keepalive: on until 00:13, pings start when this turn ends' "$("$BIN" on "$S")"
expect 'off says off' 'keepalive: off for this session' "$("$BIN" off "$S")"
expect 'auto says the line decides' 'keepalive: the safe-stop line decides again' "$("$BIN" auto "$S")"
expect 'a refused on says nothing on stdout' '' "$("$BIN" on "$S" 9h 2>/dev/null)"

# ---- run through a link, as /usr/local/bin/keepalive is ----
reset
ln -s "$BIN" "$OUTSIDE/keepalive"
expect 'through a link: list prints no error' '' "$("$OUTSIDE/keepalive" list 2>&1)"
stop_json "$S" false "$UNSAFE_MSG" | "$OUTSIDE/keepalive" arm >/dev/null 2>&1
expect 'through a link: an unsafe turn is armed' auto "$(field 1)"

exit "$FAILS"
