#!/usr/bin/env bash
# Tests for pr-checker-guard.sh. Run: bash plugins/engineering-standards/hooks/pr-checker-guard.test.sh
dir="$(cd "$(dirname "$0")" && pwd)"
failed=0

check() { # expected-exit agent_type json-escaped-command
  local input status
  input='{"hook_event_name":"PreToolUse","tool_name":"Bash"'
  [ -n "$2" ] && input="$input,\"agent_type\":\"$2\""
  input="$input,\"tool_input\":{\"command\":\"$3\",\"description\":\"test\"}}"
  printf '%s' "$input" | bash "$dir/pr-checker-guard.sh" 2>/dev/null
  status=$?
  if [ "$status" = "$1" ]; then echo "ok   $1 [$2] $3"; else echo "FAIL want $1 got $status [$2] $3"; failed=1; fi
}

a=engineering-standards:pr-checker
# allowed: read-only gh
check 0 $a 'gh pr list --state open --json number,title,author,url'
check 0 $a 'gh pr view 12 --json body,commits,files'
check 0 $a 'gh pr checks 12'
check 0 $a 'gh pr diff 12'
check 0 $a 'gh release view v7.0.1 -R actions/checkout'
check 0 pr-checker 'gh pr diff 12'
# blocked: writes
check 2 $a 'gh pr merge 12'
check 2 $a 'gh pr review 12 --approve'
check 2 $a 'gh pr comment 12 --body hi'
check 2 $a 'gh pr checkout 12'
check 2 $a 'git push origin main'
check 2 $a 'gh api -X DELETE repos/o/r'
check 2 pr-checker 'gh pr close 12'
# blocked: smuggling a second command or a write
check 2 $a 'gh pr view 12 && gh pr merge 12'
check 2 $a 'gh pr view 12; rm -rf .'
check 2 $a 'gh pr view 12\ngh pr merge 12'
check 2 $a 'gh pr diff 12 | sh'
check 2 $a 'gh pr diff 12 > AGENTS.md'
check 2 $a 'gh pr view $(touch pwned)'
check 2 $a 'gh pr view `touch pwned`'
check 2 $a 'gh pr view \"12\"'
check 2 $a ''
# untouched: main session and other agents
check 0 '' 'git push origin main'
check 0 general-purpose 'npm test'
check 0 engineering-standards:docs-sync 'git diff HEAD'

exit $failed
