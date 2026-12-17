#!/usr/bin/env bash
# PreToolUse hook for Bash. The pr-checker agent reads untrusted PR text, so its read-only
# rule is enforced here rather than left to its prompt. Other callers are not affected.
# Exit 2 blocks the call and shows stderr to the agent.
input="$(cat)"

agent="$(printf '%s' "$input" | grep -oE '"agent_type"[[:space:]]*:[[:space:]]*"[^"]*"' | head -n 1 | sed -E 's/.*"([^"]*)"$/\1/')"
case "$agent" in
  pr-checker | *:pr-checker) ;;
  *) exit 0 ;;
esac

# Fails closed: a command containing quotes, backslashes or newlines is JSON-escaped, so it
# won't match here, and the allow-list excludes ; & | < > $ ( ) and backticks.
allowed='"command"[[:space:]]*:[[:space:]]*"gh (pr (list|view|checks|diff)|release view)( [A-Za-z0-9_.,:/@=+-]+)*"'
printf '%s' "$input" | grep -qE "$allowed" && exit 0

echo "pr-checker is read-only. Allowed: a single 'gh pr list|view|checks|diff' or 'gh release view', without quotes, pipes, redirects or chaining. Use Read, Grep or Glob for files." >&2
exit 2
