#!/bin/bash
# Save this Mac's current settings to the repo.
set -euo pipefail
cd "$(dirname "$0")"

KARABINER_DIR="$HOME/.config/karabiner"
RULES_KEY="profiles.0.complex_modifications.rules"
MOUSE_MODE_MARKER="mouse_mode"

# These change on their own and would show up in every diff.
NOISY_KEYS=(
  activation-count
  SULastCheckTime
  SUUpdateGroupIdentifier
  "NSWindow Frame SUUpdateAlert"
  "NSWindow Frame SUUpdateAlert2"
)

export_defaults() {
  # Without this check, a missing app would replace its saved settings with an empty file.
  if ! defaults read "$1" >/dev/null 2>&1; then
    echo "$1: no settings on this Mac, skipped"
    return
  fi
  defaults export "$1" "defaults/$1.plist"
  plutil -convert xml1 "defaults/$1.plist"
  for key in "${NOISY_KEYS[@]}"; do
    plutil -remove "$key" "defaults/$1.plist" >/dev/null 2>&1 || true
  done
}

find_mouse_mode_rule_key() {
  local config="$1" rule_count index key js
  rule_count=$(plutil -extract "$RULES_KEY" raw -o - "$config")
  for ((index = 0; index < rule_count; index++)); do
    key="$RULES_KEY.$index.eval_js"
    js=$(plutil -extract "$key" raw -o - "$config" 2>/dev/null) || continue
    [[ "$js" == *"$MOUSE_MODE_MARKER"* ]] || continue
    echo "$key"
    return
  done
  echo "Karabiner: no rule mentions $MOUSE_MODE_MARKER, nothing exported" >&2
  return 1
}

mouse_mode_rule_key=$(find_mouse_mode_rule_key "$KARABINER_DIR/karabiner.json")
cp "$KARABINER_DIR/karabiner.json" karabiner/karabiner.json
plutil -extract "$mouse_mode_rule_key" raw -o karabiner/mouse-mode.js karabiner/karabiner.json

export_defaults com.knollsoft.Rectangle
export_defaults com.superultra.Homerow
export_defaults com.hocussfocuss.app

echo "Exported. Review the changes with: git diff"
