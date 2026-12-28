#!/bin/bash
# Apply the settings in this repo to this Mac.
set -euo pipefail
cd "$(dirname "$0")"

KARABINER_DIR="$HOME/.config/karabiner"
BACKUP_DIR="$HOME/.no-mouse-no-cry-backup/$(date +%Y%m%d-%H%M%S)"

install_karabiner() {
  mkdir -p "$KARABINER_DIR"
  if [[ -f "$KARABINER_DIR/karabiner.json" ]]; then
    cp "$KARABINER_DIR/karabiner.json" "$BACKUP_DIR/karabiner.json"
  fi
  cp karabiner/karabiner.json "$KARABINER_DIR/karabiner.json"
  echo "Karabiner: copied"
}

import_defaults() {
  local app="$1" domain="$2"
  if [[ ! -d "/Applications/$app.app" ]]; then
    echo "$app: not installed, skipped"
    return
  fi
  if [[ ! -f "defaults/$domain.plist" ]]; then
    echo "$app: no saved settings in this repo, skipped"
    return
  fi
  defaults export "$domain" "$BACKUP_DIR/$domain.plist"
  # A running app can overwrite imported settings when it quits.
  if ! osascript -e "quit app id \"$domain\"" >/dev/null; then
    echo "$app: could not quit it. Quit it yourself, then run this again"
    return
  fi
  sleep 1
  defaults import "$domain" "defaults/$domain.plist"
  open -b "$domain"
  echo "$app: imported"
}

mkdir -p "$BACKUP_DIR"
install_karabiner
import_defaults Rectangle com.knollsoft.Rectangle
import_defaults Homerow com.superultra.Homerow
import_defaults HocusFocusApp com.hocussfocuss.app

echo "Done. Previous settings are in $BACKUP_DIR"
echo "Next: set the input source shortcut (see README)."
