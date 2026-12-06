#!/usr/bin/env bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Zero Shot: Concise
# @raycast.mode silent
#
# Optional parameters:
# @raycast.icon ✂️
# @raycast.packageName Zero Shot
# @raycast.argument1 { "type": "text", "placeholder": "Verbose text (optional — defaults to clipboard)", "optional": true }
#
# Documentation:
# @raycast.description Cut fluff and tighten clipboard or input text while preserving exact meaning.
# @raycast.author MikeClintonAI
# @raycast.authorURL https://zeroshot.now

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=_zs-common.sh
source "$SCRIPT_DIR/_zs-common.sh"

zs_rewrite "concise" "${1:-}" 1 >/dev/null
echo "Concise rewrite copied to clipboard"
