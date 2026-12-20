# Troubleshooting

| Problem | Fix |
|---|---|
| `?` boxes in the terminal prompt | The terminal font must be `JetBrainsMono Nerd Font` (installed by `setup.sh`) |
| A debug config fails with "no such file or directory: $HOME/..." | Zed does not expand `$HOME` in a debug `build` command. Use an absolute path, or install through `setup.sh` |
| The debug session ends right away with a panic | Run the same program from a terminal. If it panics there too, the problem is the program, not Zed |
| "Failed to set breakpoints for ..._test.go" while debugging a server | Expected: test files are not part of the server binary |
| Proto imports in red, "failed to find proto file" | Only the `buf` language server must run on proto files (see [Languages](languages.md)) |
| Thousands of yellow "unused import" warnings in a proto file | `bin/buf --version` in this repo must be 1.76 or newer (rerun `setup.sh`), then `editor: restart language server` |
| A key does nothing, or moves a window | Another app owns it (Rectangle, Raycast, ...). Change the key in `~/.config/zed/keymap.json` |
| An edit of a config file is ignored | The file is a symlink. Zed does not reload symlinked config files: use real files and `./capture.sh` |

Logs: `~/Library/Logs/Zed/Zed.log`. Command palette: `zed: open log`.
