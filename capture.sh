#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ZED_CONFIG="$HOME/.config/zed"

capture() {
  local name="$1"
  sed -e "s|$HERE|\$ZED_GOLAND|g" -e "s|$HOME|\$HOME|g" "$ZED_CONFIG/$name" > "$HERE/$name"
}

for name in settings.json keymap.json tasks.json debug.json; do
  capture "$name"
done
echo "captured live Zed config into $HERE"
