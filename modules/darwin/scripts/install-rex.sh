#!/usr/bin/env bash
# Install Rex.app (Superlogical) from the official stable DMG into /Applications.
# Skips when already installed; REX_FORCE=1 reinstalls the latest. Rex updates
# itself via Sparkle afterwards. Network required on first install.
set -euo pipefail

export PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH"

APP="/Applications/Rex.app"
URL="https://blob.superlogical.com/download/rex-app/stable/latest.dmg"

if [[ -d "$APP" && "${REX_FORCE:-0}" != "1" ]]; then
  echo "[rex] already installed at $APP"
  exit 0
fi

work="$(mktemp -d)"
mnt="$work/mnt"
cleanup() {
  hdiutil detach "$mnt" -quiet 2>/dev/null || true
  rm -rf "$work"
}
trap cleanup EXIT

if ! curl -fsSL "$URL" -o "$work/rex.dmg"; then
  echo "[rex] warning: download failed (offline?)" >&2
  exit 0
fi

mkdir -p "$mnt"
if ! hdiutil attach "$work/rex.dmg" -mountpoint "$mnt" -nobrowse -readonly -quiet; then
  echo "[rex] warning: could not mount DMG" >&2
  exit 0
fi

src="$(find "$mnt" -maxdepth 1 -name 'Rex*.app' -print -quit)"
if [[ -z "$src" ]]; then
  echo "[rex] warning: no Rex app found in DMG" >&2
  exit 0
fi

if [[ -d "$APP" ]]; then
  osascript -e 'quit app "Rex"' 2>/dev/null || true
  rm -rf "$APP"
fi
ditto "$src" "$APP"
echo "[rex] installed $APP"
