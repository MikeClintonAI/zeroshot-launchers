#!/usr/bin/env bash
# Alfred Script Filter: search 996 Zero Shot lenses and return Alfred JSON items.
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.zeroshot/bin:$HOME/.local/bin:$PATH"
QUERY="${1:-}"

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

resolve_zs

if [ -n "$QUERY" ]; then
  RAW="$("${ZS_CMD[@]}" search "$QUERY" --json --limit 15 2>/dev/null || echo '[]')"
else
  RAW="$("${ZS_CMD[@]}" lenses --json --limit 15 2>/dev/null || echo '[]')"
fi

printf '%s' "$RAW" | node -e '
const fs = require("fs");
let data = [];
try {
  const parsed = JSON.parse(fs.readFileSync(0, "utf8"));
  data = Array.isArray(parsed) ? parsed : (parsed.results || parsed.lenses || parsed.suggestions || []);
} catch {
  data = [];
}

const defaults = [
  { id: "polish", label: "Polish", category: "Editing", description: "Make writing crisp, clear, and publication-ready" },
  { id: "diplomat", label: "Diplomat", category: "Professional", description: "Soften blunt text into constructive, diplomatic wording" },
  { id: "concise", label: "Concise", category: "Editing", description: "Trim fluff while keeping exact meaning" },
  { id: "pr-description", label: "PR Description", category: "Software Engineering", description: "Turn diffs or notes into a clean GitHub PR description" },
  { id: "code-reviewer", label: "Code Reviewer", category: "Software Engineering", description: "Structured, constructive code review feedback" },
];

const list = data.length > 0 ? data : defaults;
const items = list.map((l) => {
  const id = l.id || l.lens_id || "polish";
  const label = l.label || l.name || id;
  const cat = l.category ? `[${l.category}] ` : "";
  const desc = l.description || "Rewrite clipboard with Zero Shot";
  return {
    uid: `zeroshot-${id}`,
    title: `${label} (${id})`,
    subtitle: `${cat}${desc}`,
    arg: id,
    autocomplete: id,
    text: { copy: id, largetype: `${label}: ${desc}` },
  };
});

process.stdout.write(JSON.stringify({ items }, null, 2));
'
