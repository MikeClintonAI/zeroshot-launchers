#!/usr/bin/env bash
# Alfred Run Script: rewrite clipboard text with the selected Zero Shot lens.
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.zeroshot/bin:$HOME/.local/bin:$PATH"
LENS="${1:-polish}"

ZS_DOWNLOAD_URL="https://zeroshot.now/download/zs.mjs"
ZS_CACHE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zeroshot-launchers"
ZS_CACHED_SCRIPT="$ZS_CACHE_DIR/zs.mjs"

resolve_zs() {
  if [ -n "${ZS_BIN:-}" ] && [ -x "$ZS_BIN" ]; then
    ZS_CMD=("$ZS_BIN")
    return 0
  fi
  if command -v zs >/dev/null 2>&1; then
    ZS_CMD=("$(command -v zs)")
    return 0
  fi
  if [ ! -f "$ZS_CACHED_SCRIPT" ]; then
    mkdir -p "$ZS_CACHE_DIR"
    curl -fsSL "$ZS_DOWNLOAD_URL" -o "${ZS_CACHED_SCRIPT}.tmp"
    mv "${ZS_CACHED_SCRIPT}.tmp" "$ZS_CACHED_SCRIPT"
  fi
  ZS_CMD=("node" "$ZS_CACHED_SCRIPT")
}

INPUT="$(pbpaste 2>/dev/null || true)"
if [ -z "$INPUT" ]; then
  echo "Clipboard is empty" >&2
  exit 1
fi

resolve_zs
ARGS=("-l" "$LENS" "--app" "alfred")
if [ "${ZS_LOCAL:-0}" = "1" ]; then
  ARGS+=("--local")
  [ -n "${ZS_MODEL:-}" ] && ARGS+=("--model" "$ZS_MODEL")
fi

RESULT="$(printf '%s' "$INPUT" | "${ZS_CMD[@]}" "${ARGS[@]}")"
printf '%s' "$RESULT" | pbcopy
printf '%s' "$RESULT"
