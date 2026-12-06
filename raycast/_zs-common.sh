#!/usr/bin/env bash
# Shared Zero Shot CLI resolver & clipboard helper for Raycast Script Commands.
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.zeroshot/bin:$HOME/.local/bin:$PATH"

ZS_DOWNLOAD_URL="https://zeroshot.now/download/zs.mjs"
ZS_CACHE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zeroshot-launchers"
ZS_CACHED_SCRIPT="$ZS_CACHE_DIR/zs.mjs"

resolve_zs_cmd() {
  if [ -n "${ZS_BIN:-}" ] && [ -x "$ZS_BIN" ]; then
    ZS_CMD=("$ZS_BIN")
    return 0
  fi
  if command -v zs >/dev/null 2>&1; then
    ZS_CMD=("$(command -v zs)")
    return 0
  fi
  for candidate in "$HOME/.zeroshot/bin/zs" "$HOME/.local/bin/zs"; do
    if [ -x "$candidate" ]; then
      ZS_CMD=("$candidate")
      return 0
    fi
  done
  if ! command -v node >/dev/null 2>&1; then
    echo "Node.js (>=18) is required. Install Node or run: curl -fsSL https://zeroshot.now/install.sh | ZEROSHOT_CLI_ONLY=1 sh" >&2
    exit 1
  fi
  if [ ! -f "$ZS_CACHED_SCRIPT" ]; then
    mkdir -p "$ZS_CACHE_DIR"
    curl -fsSL "$ZS_DOWNLOAD_URL" -o "${ZS_CACHED_SCRIPT}.tmp"
    mv "${ZS_CACHED_SCRIPT}.tmp" "$ZS_CACHED_SCRIPT"
  fi
  ZS_CMD=("node" "$ZS_CACHED_SCRIPT")
}

zs_rewrite() {
  local lens="$1"
  local input="${2:-}"
  local copy_back="${3:-1}"

  if [ -z "$input" ]; then
    if command -v pbpaste >/dev/null 2>&1; then
      input="$(pbpaste)"
    else
      echo "No input provided and clipboard unavailable." >&2
      exit 1
    fi
  fi

  if [ -z "$input" ]; then
    echo "Clipboard is empty — copy text or pass an argument." >&2
    exit 1
  fi

  resolve_zs_cmd
  local args=("-l" "$lens" "--app" "raycast")
  if [ "${ZS_LOCAL:-0}" = "1" ]; then
    args+=("--local")
    [ -n "${ZS_MODEL:-}" ] && args+=("--model" "$ZS_MODEL")
  fi

  local output
  output="$(printf '%s' "$input" | "${ZS_CMD[@]}" "${args[@]}")"

  if [ "$copy_back" = "1" ] && command -v pbcopy >/dev/null 2>&1; then
    printf '%s' "$output" | pbcopy
  fi

  printf '%s\n' "$output"
}
