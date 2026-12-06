#!/usr/bin/env bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Zero Shot: Diplomat
# @raycast.mode silent
#
# Optional parameters:
# @raycast.icon 🤝
# @raycast.packageName Zero Shot
# @raycast.argument1 { "type": "text", "placeholder": "Blunt draft (optional — defaults to clipboard)", "optional": true }
#
# Documentation:
# @raycast.description Soften blunt messages into warm, constructive, diplomatic wording and copy back.
# @raycast.author MikeClintonAI
# @raycast.authorURL https://zeroshot.now

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=_zs-common.sh
source "$SCRIPT_DIR/_zs-common.sh"

zs_rewrite "diplomat" "${1:-}" 1 >/dev/null
echo "Diplomatic rewrite copied to clipboard"
