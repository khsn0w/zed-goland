#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
ZED_CONFIG="$HOME/.config/zed"
NAKAMA_REPO="${1:-$HOME/pro_workspace/voodoo-nakama}"

install_apps() {
  brew list --cask zed >/dev/null 2>&1 || brew install --cask zed
  brew list --cask font-jetbrains-mono >/dev/null 2>&1 || brew install --cask font-jetbrains-mono
  brew list --cask font-jetbrains-mono-nerd-font >/dev/null 2>&1 || brew install --cask font-jetbrains-mono-nerd-font
}

install_go_tools() {
  go install golang.org/x/tools/gopls@latest
  go install github.com/go-delve/delve/cmd/dlv@latest
  go install github.com/bufbuild/buf/cmd/buf@v1.76.0
}

install_with_backup() {
  local src="$1" dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.bak.$(date +%s)"
  fi
  cp -R "$src" "$dst"
}

install_expanded() {
  local src="$1" dst="$2"
  install_with_backup "$src" "$dst"
  sed -i '' -e "s|\$ZED_GOLAND|$HERE|g" -e "s|\$HOME|$HOME|g" "$dst"
}

install_global_config() {
  mkdir -p "$ZED_CONFIG"
  install_expanded "$HERE/settings.json" "$ZED_CONFIG/settings.json"
  install_with_backup "$HERE/keymap.json" "$ZED_CONFIG/keymap.json"
  install_expanded "$HERE/tasks.json" "$ZED_CONFIG/tasks.json"
  install_expanded "$HERE/debug.json" "$ZED_CONFIG/debug.json"
}

install_apps
install_go_tools
install_global_config
echo "done. open with: zed $NAKAMA_REPO"
