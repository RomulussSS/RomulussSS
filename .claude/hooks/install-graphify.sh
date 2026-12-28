#!/bin/bash
# Cloud sessions start without graphify, which the hooks in settings.json call.
# A failed install must not disturb the session: those hooks then do nothing.
[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || exit 0

export PATH="$HOME/.local/bin:$PATH"
version="$(cat "${CLAUDE_PROJECT_DIR:-.}/.claude/skills/graphify/.graphify_version")" || exit 0

if ! command -v graphify >/dev/null; then
  uv tool install -q "graphifyy==$version" >&2 || echo "graphify: install failed, its hooks stay inactive" >&2
fi
exit 0
