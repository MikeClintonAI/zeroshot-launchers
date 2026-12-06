#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
for f in "$ROOT_DIR"/raycast/*.sh "$ROOT_DIR"/alfred/*.sh "$ROOT_DIR"/scripts/*.sh; do
  bash -n "$f"
done

if command -v plutil >/dev/null 2>&1; then
  plutil -lint "$ROOT_DIR/alfred/info.plist"
fi

# Build workflow zip and inspect contents
"$ROOT_DIR/scripts/build-alfred-workflow.sh"
unzip -l "$ROOT_DIR/ZeroShot.alfredworkflow" | grep -q "info.plist"
unzip -l "$ROOT_DIR/ZeroShot.alfredworkflow" | grep -q "search-lenses.sh"
unzip -l "$ROOT_DIR/ZeroShot.alfredworkflow" | grep -q "rewrite.sh"

# Test Alfred Script Filter JSON with mock zs
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
MOCK_ZS="$TMP_DIR/mock-zs"
cat <<'MOCK' > "$MOCK_ZS"
#!/usr/bin/env bash
if [ "$1" = "search" ] || [ "$1" = "lenses" ]; then
  echo '[{"id":"diplomat","label":"Diplomat","category":"Professional","description":"Soften blunt drafts"}]'
else
  printf 'REWRITTEN(%s): %s\n' "$*" "$(cat)"
fi
MOCK
chmod +x "$MOCK_ZS"

JSON_OUT="$(ZS_BIN="$MOCK_ZS" "$ROOT_DIR/alfred/search-lenses.sh" diplomat)"
printf '%s' "$JSON_OUT" | jq -e '.items[0].arg == "diplomat"' >/dev/null

# Test Raycast pr-description script with mock zs
PR_OUT="$(ZS_BIN="$MOCK_ZS" "$ROOT_DIR/raycast/pr-description.sh" "added caching")"
echo "$PR_OUT" | grep -q "pr-description"

echo "PASS: all zeroshot-launchers tests passed"
