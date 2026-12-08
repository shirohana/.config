#!/usr/bin/env bash
# Token spend of a session per transcript and model: the lead's and each subagent's.
# Usage: model-watch.sh [session-dir|jsonl ...]
#   no args     → every session with subagents under the project dir of the current cwd
#   session-dir → <dir>.jsonl (the lead) and <dir>/subagents/agent-*.jsonl
# One API response is one message.id. Its rows repeat one usage; the last row is the one read.
# input, cache_wr and cache_rd are three prices, so they are three columns.
# advisor is the advisor tool an agent called by itself: calls/tokens in/tokens out. Those
# tokens are in usage.iterations and in no other column.
set -euo pipefail
command -v jq >/dev/null || { echo "jq required" >&2; exit 1; }

session_files() {
  local dir="${1%/}"
  if [ -f "$dir.jsonl" ]; then printf '%s\n' "$dir.jsonl"; fi
  find "$dir" -path '*subagents/agent-*.jsonl' 2>/dev/null | sort
}

row_name() {
  local base
  base=$(basename "$1" .jsonl)
  case "$1" in
    */subagents/*) printf '%s' "${base#agent-}" ;;
    *) printf 'lead:%s' "${base:0:8}" ;;
  esac
}

files=()
if [ $# -eq 0 ]; then
  proj="$HOME/.claude/projects/$(pwd | sed 's#[^A-Za-z0-9]#-#g')"
  for sub in "$proj"/*/subagents; do
    if [ -d "$sub" ]; then
      while IFS= read -r f; do files+=("$f"); done < <(session_files "${sub%/subagents}")
    fi
  done
else
  for a in "$@"; do
    if [ -d "$a" ]; then while IFS= read -r f; do files+=("$f"); done < <(session_files "$a")
    else files+=("$a"); fi
  done
fi
[ ${#files[@]} -gt 0 ] || { echo "no transcripts found" >&2; exit 1; }

format='%-18s %-18s %5s %7s %10s %12s %8s %-18s %s\n'
# shellcheck disable=SC2059
printf "$format" agent model msgs input cache_wr cache_rd output advisor brief
for f in "${files[@]}"; do
  jq -r --arg name "$(row_name "$f")" '
    [inputs] as $all
    | ($all | map(select(.type=="user")) | first | .message.content // ""
       | if type=="string" then . else (map(select(.type=="text")|.text)|join(" ")) end
       | gsub("\\s+";" ") | .[0:50]) as $brief
    | $all | map(select(.type=="assistant" and .message.usage != null and .message.model != "<synthetic>"))
    | group_by(.message.model)[]
    | .[0].message.model as $model
    | (group_by(.message.id) | map(.[-1].message.usage)) as $usage
    | ($usage | map((.iterations // [])[] | select(.type != "message"))) as $advisor
    | [$name, $model, ($usage|length),
       ($usage|map(.input_tokens // 0)|add),
       ($usage|map(.cache_creation_input_tokens // 0)|add),
       ($usage|map(.cache_read_input_tokens // 0)|add),
       ($usage|map(.output_tokens // 0)|add),
       "\($advisor|length)/\($advisor|map((.input_tokens // 0) + (.cache_creation_input_tokens // 0) + (.cache_read_input_tokens // 0))|add // 0)/\($advisor|map(.output_tokens // 0)|add // 0)",
       $brief]
    | @tsv' -n "$f" | awk -F'\t' -v format="$format" '{printf format,$1,$2,$3,$4,$5,$6,$7,$8,$9}'
done
