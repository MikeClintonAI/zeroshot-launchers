#!/usr/bin/env bash
# Package alfred/ into ZeroShot.alfredworkflow (standard zip archive).
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT_DIR/ZeroShot.alfredworkflow"

rm -f "$OUT"
(
  cd "$ROOT_DIR/alfred"
  zip -q -r "$OUT" info.plist search-lenses.sh rewrite.sh
)
echo "Built $OUT"
