#!/usr/bin/env bash
# claw-onboarding: finalize.sh
# Locks down identity-file permissions and prints a verification report.
# Safe to re-run. Never deletes anything.

set -euo pipefail

# Resolve workspace (honors OPENCLAW_PROFILE like OpenClaw does)
if [ -n "${OPENCLAW_PROFILE:-}" ]; then
  WS="${HOME}/.openclaw/workspace-${OPENCLAW_PROFILE}"
else
  WS="${HOME}/.openclaw/workspace"
fi

echo "claw-onboarding finalize"
echo "workspace: ${WS}"

if [ ! -d "${WS}" ]; then
  echo "ERROR: workspace does not exist: ${WS}" >&2
  exit 1
fi

mkdir -p "${WS}/memory"

# Lock permissions: identity files 600, memory dir 700
for f in SOUL.md AGENTS.md USER.md MEMORY.md; do
  if [ -f "${WS}/${f}" ]; then
    chmod 600 "${WS}/${f}"
    printf '  set 600  %s\n' "${f}"
  else
    printf '  MISSING  %s\n' "${f}"
  fi
done

chmod 700 "${WS}/memory"
echo "  set 700  memory/"

echo
echo "Running verification..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec bash "${SCRIPT_DIR}/verify.sh"
