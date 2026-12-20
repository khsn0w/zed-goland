#!/usr/bin/env bash
set -euo pipefail

# Usage: ./setup.sh [example ...]    e.g. ./setup.sh nakama

HERE="$(cd "$(dirname "$0")" && pwd)"

font_present() {
  local dir
  for dir in "$HOME/Library/Fonts" /Library/Fonts; do
    compgen -G "$dir/$1*" >/dev/null && return 0
  done
  return 1
}

install_font() {
  local cask="$1" file_prefix="$2"
  font_present "$file_prefix" || brew list --cask "$cask" >/dev/null 2>&1 || brew install --cask "$cask"
}

install_apps() {
  [ -d /Applications/Zed.app ] || brew list --cask zed >/dev/null 2>&1 || brew install --cask zed
  install_font font-jetbrains-mono JetBrainsMono-
  install_font font-jetbrains-mono-nerd-font JetBrainsMonoNerdFont-
}

install_go_tools() {
  go install golang.org/x/tools/gopls@latest
  go install github.com/go-delve/delve/cmd/dlv@latest
}

install_buf() {
  local version="v1.76.0" target="$HERE/bin/buf"
  if [ -x "$target" ] && "$target" --version 2>/dev/null | grep -qx "${version#v}"; then
    return
  fi
  mkdir -p "$HERE/bin"
  rm -f "$target"
  curl -fsSL "https://github.com/bufbuild/buf/releases/download/$version/buf-$(uname -s)-$(uname -m)" -o "$target"
  chmod +x "$target"
}

install_apps
install_go_tools
install_buf
python3 "$HERE/scripts/zedcfg.py" install "$@"
echo "done. open a project with: zed <path>"
