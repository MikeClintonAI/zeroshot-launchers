#!/usr/bin/env bash
# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Zero Shot: PR Description
# @raycast.mode fullOutput
#
# Optional parameters:
# @raycast.icon 🔀
# @raycast.packageName Zero Shot
# @raycast.argument1 { "type": "text", "placeholder": "Notes or diff (optional — defaults to clipboard)", "optional": true }
#
# Documentation:
# @raycast.description Turn rough notes or a copied git diff into a structured GitHub PR description.
# @raycast.author MikeClintonAI
# @raycast.authorURL https://zeroshot.now

set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# shellcheck source=_zs-common.sh
source "$SCRIPT_DIR/_zs-common.sh"

zs_rewrite "pr-description" "${1:-}" 1
