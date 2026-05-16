#!/usr/bin/env bash
# claw-onboarding: verify.sh
# Validates that the four identity files exist and contain required sections.
# Prints a JSON report. Exit 0 if all pass, 1 otherwise. Read-only.

set -uo pipefail

if [ -n "${OPENCLAW_PROFILE:-}" ]; then
  WS="${HOME}/.openclaw/workspace-${OPENCLAW_PROFILE}"
else
  WS="${HOME}/.openclaw/workspace"
fi

pass=0
fail=0
results=""

add() {
  # add <id> <pass|fail> <detail>
  local id="$1" status="$2" detail="$3"
  if [ "$status" = "pass" ]; then pass=$((pass+1)); else fail=$((fail+1)); fi
  if [ -n "$results" ]; then results="${results},"; fi
  results="${results}{\"id\":\"${id}\",\"pass\":$( [ "$status" = pass ] && echo true || echo false ),\"detail\":\"${detail}\"}"
}

has() {
  # has <file> <literal-string>
  [ -f "${WS}/$1" ] && grep -qF -- "$2" "${WS}/$1"
}

# --- SOUL.md
if [ -f "${WS}/SOUL.md" ]; then
  has SOUL.md "## Identity"   && add soul-identity pass "## Identity present"   || add soul-identity fail "SOUL.md missing ## Identity"
  has SOUL.md "## Hard Limits" && add soul-hardlimits pass "## Hard Limits present" || add soul-hardlimits fail "SOUL.md missing ## Hard Limits"
else
  add soul-exists fail "SOUL.md not found"
fi

# --- AGENTS.md
if [ -f "${WS}/AGENTS.md" ]; then
  has AGENTS.md "## Reading Order" && add agents-readingorder pass "## Reading Order present" || add agents-readingorder fail "AGENTS.md missing ## Reading Order"
  has AGENTS.md "claw-onboarding:security:v1" && add agents-security pass "security clauses present" || add agents-security fail "AGENTS.md missing security sentinel"
else
  add agents-exists fail "AGENTS.md not found"
fi

# --- USER.md
if [ -f "${WS}/USER.md" ]; then
  has USER.md "## Focus" && add user-focus pass "## Focus present" || add user-focus fail "USER.md missing ## Focus"
else
  add user-exists fail "USER.md not found"
fi

# --- MEMORY.md
if [ -f "${WS}/MEMORY.md" ]; then
  has MEMORY.md "## Decisions"   && add mem-decisions pass "## Decisions present"   || add mem-decisions fail "MEMORY.md missing ## Decisions"
  has MEMORY.md "## Preferences" && add mem-prefs pass "## Preferences present" || add mem-prefs fail "MEMORY.md missing ## Preferences"
  has MEMORY.md "## Open Loops"  && add mem-loops pass "## Open Loops present"  || add mem-loops fail "MEMORY.md missing ## Open Loops"
else
  add mem-exists fail "MEMORY.md not found"
fi

# --- permissions (best-effort, non-fatal on platforms without stat -c)
perm_ok=true
for f in SOUL.md AGENTS.md USER.md MEMORY.md; do
  if [ -f "${WS}/${f}" ]; then
    mode="$(stat -c '%a' "${WS}/${f}" 2>/dev/null || stat -f '%Lp' "${WS}/${f}" 2>/dev/null || echo '?')"
    [ "$mode" = "600" ] || perm_ok=false
  fi
done
$perm_ok && add perms pass "identity files are 600" || add perms fail "one or more identity files not 600 (run finalize.sh)"

ok=$( [ "$fail" -eq 0 ] && echo true || echo false )
echo "{\"tool\":\"claw-onboarding.verify\",\"schema\":1,\"workspace\":\"${WS}\",\"pass\":${pass},\"fail\":${fail},\"ok\":${ok},\"checks\":[${results}]}"

[ "$fail" -eq 0 ] && exit 0 || exit 1
