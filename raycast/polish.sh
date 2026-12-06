#!/usr/bin/env bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Zero Shot: Polish
# @raycast.mode silent
#
# Optional parameters:
# @raycast.icon ✨
# @raycast.packageName Zero Shot
# @raycast.argument1 { "type": "text", "placeholder": "Text (optional — defaults to clipboard)", "optional": true }
#
# Documentation:
# @raycast.description Polish clipboard or input text into crisp, publication-ready prose and copy back.
# @raycast.author MikeClintonAI
# @raycast.authorURL https://zeroshot.now

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=_zs-common.sh
source "$SCRIPT_DIR/_zs-common.sh"

zs_rewrite "polish" "${1:-}" 1 >/dev/null
echo "Polished with Zero Shot and copied to clipboard"
