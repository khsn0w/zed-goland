#!/bin/sh
exec "$HOME/go/bin/buf" "$@" 2>>"$HOME/Library/Logs/Zed/buf-lsp.log"
