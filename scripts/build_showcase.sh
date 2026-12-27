#!/usr/bin/env bash
# Render scripts/showcase.html to assets/token-monitor-{dark,light}.png (macOS + Chrome).
# Usage: bash scripts/build_showcase.sh
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
raw="https://raw.githubusercontent.com/ZC-TigerRoot/token-monitor-android/main/docs/images"

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir "$work/screens"
cp "$here/showcase.html" "$work/"
for s in overview history quotas; do
  curl -fsSL "$raw/$s.png" -o "$work/screens/$s.png"
done

for theme in dark light; do
  "$chrome" --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$work/chrome" \
    --window-size=1200,460 --force-device-scale-factor=2 \
    --screenshot="$here/../assets/token-monitor-$theme.png" \
    "file://$work/showcase.html?theme=$theme" 2>/dev/null
  echo "wrote assets/token-monitor-$theme.png"
done
