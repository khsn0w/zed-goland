#!/usr/bin/env bash
set -euo pipefail

# Usage: ./setup.sh [example ...]    e.g. ./setup.sh nakama

HERE="$(cd "$(dirname "$0")" && pwd)"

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

install_apps
install_go_tools
python3 "$HERE/scripts/zedcfg.py" install "$@"
echo "done. open a project with: zed <path>"
