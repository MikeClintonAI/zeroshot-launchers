#!/usr/bin/env bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Zero Shot: Search Lenses
# @raycast.mode fullOutput
#
# Optional parameters:
# @raycast.icon 🔍
# @raycast.packageName Zero Shot
# @raycast.argument1 { "type": "text", "placeholder": "Search 996 lenses (e.g. code review, email, sql)", "optional": false }
#
# Documentation:
# @raycast.description Search all 996 Zero Shot writing & engineering lenses from Raycast.
# @raycast.author MikeClintonAI
# @raycast.authorURL https://zeroshot.now

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=_zs-common.sh
source "$SCRIPT_DIR/_zs-common.sh"

QUERY="${1:-}"
resolve_zs_cmd
if [ -n "$QUERY" ]; then
  "${ZS_CMD[@]}" search "$QUERY" --limit 20
else
  "${ZS_CMD[@]}" lenses --limit 25
fi
