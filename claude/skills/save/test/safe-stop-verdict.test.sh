#!/bin/bash
# Rows for ../bin/safe-stop-verdict. Fails on: a real safe-stop wording judged
# wrong, in English or Chinese, under a UTF-8 or a C locale (hooks run with
# either). Leaves open: wordings nobody has written yet, which print "?".
# Run: bash safe-stop-verdict.test.sh   (exit 0 = all rows pass)
set -u
VERDICT="$(cd "$(dirname "$0")/../bin" && pwd)/safe-stop-verdict"
fails=0

row() { # row <expected> <name> <message>
  local got loc
  for loc in en_US.UTF-8 C; do
    got=$(printf '%s\n' "$3" | LC_ALL=$loc bash "$VERDICT")
    [ "$got" = "$1" ] || { printf 'FAIL [%s] %s: expected %s, got %s\n' "$loc" "$2" "$1" "$got"; fails=$((fails + 1)); }
  done
}

row safe   'english safe'            'Done.

Safe to drop: nothing was changed or started this turn.'
row unsafe 'english not safe'        'Not safe to drop: the rebase is half done.'
row unsafe 'english unsafe'          'Unsafe to drop: one agent is still running.'
row safe   'chinese safe, 結束'      '可以安全結束：都已經 commit。'
row safe   'chinese safe, 中斷'      '可以安全中斷：沒有背景程序。'
row safe   'chinese safe, 離開'      '可以安全離開。'
row unsafe 'chinese not safe'        '不能直接結束：yazi 和 zsh 的 hand check 還要你確認。'
row '?'    'no safe-stop line'       'ok'
row safe   'prose says unsafe, line says safe' 'That flag is unsafe in production.

Safe to drop: committed.'
row unsafe 'recap line is not the verdict' 'Not safe to drop: push is pending.
recap(~/x): safe to drop once pushed'

[ "$fails" -eq 0 ] && echo 'safe-stop-verdict: all rows pass'
exit "$fails"
