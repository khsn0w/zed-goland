# Languages

## Go

gopls, the Go language server, gives completion, navigation, rename, code actions and diagnostics. The config:

- runs the gopls installed by `setup.sh` (`$HOME/go/bin/gopls`) with an empty `GOROOT`, so gopls uses the Go version of the project
- formats and organizes imports on save
- shows inlay hints for parameter names, struct fields and constant values
- turns on gopls code lenses for `go generate`, `go mod tidy` and tests
- skips `node_modules` folders

## Proto

Only the `buf` language server runs on `.proto` files:

```json
"Proto": { "language_servers": ["buf", "!protols", "!protobuf-language-server"] }
```

- buf reads `buf.yaml`, so imports from your other modules and from buf registry dependencies (such as `google/api/annotations.proto`) resolve, and `⌘B` jumps into them.
- The proto extension's other servers are turned off. They do not read `buf.yaml` and show "failed to find proto file" on those imports.
- The language server uses its own buf 1.76, in `bin/buf` of this repo (`setup.sh` downloads it). Older versions (1.59) show thousands of warnings from dependency files (googleapis "unused import") on the file you have open.
- The language server is started through `core/buf-lsp.sh`, which writes its log to `~/Library/Logs/Zed/buf-lsp.log`.

Your project can still pin another buf version for code generation. Only the editor uses this one.

## Other languages

Zed has built-in support for most languages. The config installs these extensions on first start: proto, Go templates, Dockerfile, Make, C#.
