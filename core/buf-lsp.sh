#!/bin/sh
exec "$(dirname "$0")/../bin/buf" "$@" 2>>"$HOME/Library/Logs/Zed/buf-lsp.log"
