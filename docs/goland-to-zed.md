# GoLand to Zed

The config sets `"base_keymap": "JetBrains"`, so Zed uses its built-in JetBrains keymap. This repo adds a few keys on top, marked *(added)*.

## Find and navigate

| GoLand | Zed key | Zed action |
|---|---|---|
| Search everywhere / Find action | `⇧⇧`, `⌘⇧A` | Command palette |
| Go to file | `⌘⇧O`, `⌘E` | File finder (also recent files) |
| Go to symbol / class | `⌘O`, `⌘⌥O` | Project symbols |
| File structure | `⌘F12` | Outline |
| Go to line | `⌘L` | Go to line |
| Go to definition | `⌘B` | |
| Go to implementation | `⌘⌥B`, `⌘U` *(added)* | |
| Go to type definition | `⌘⇧B` | |
| Find usages | `⌥F7` | Find all references |
| Call hierarchy | `⌃⌥H` | Incoming calls |
| Back / forward | `⌘[` / `⌘]` | |
| Find in path | `⌘⇧F` | Project search |
| Replace in path | `⌘⇧R` | Project search with replace |
| Next / previous error | `F2` / `⇧F2` | |

## Edit

| GoLand | Zed key |
|---|---|
| Show intention actions | `⌥⏎` |
| Rename | `⇧F6` |
| Reformat code | `⌘⌥L` |
| Optimize imports | `⌃⌥O` |
| Duplicate line | `⌘D` |
| Delete line | `⌘⌫` |
| Move line up / down | `⌥⇧↑` / `⌥⇧↓` |
| Extend / shrink selection | `⌥↑` / `⌥↓` |
| Comment line | `⌘/` |
| Quick documentation | `⌘J` |
| Parameter info | `⌘P` |

Saving also formats and organizes imports.

## Run and debug

| GoLand | Zed key |
|---|---|
| Run test under cursor | `⌃⇧R` *(added)*, or the ▶ in the gutter |
| Rerun | `⌃R` *(added)* |
| Run configurations | `⌃⌥R`, `⇧F10` (pick a task) |
| Debug | `⌃⇧D` *(added)*, `⇧F9` (pick a debug config) |
| Rerun debug session | `⌃D` *(added)* |
| Stop | `⌘F2` *(added)*, `⌃F2` |
| Toggle breakpoint | `⌃F8` |
| Step over / into / out | `F8` / `F7` / `⇧F8` |
| Resume | `F9` |
| Pause | `F6` |

## Tool windows

| GoLand | Zed key |
|---|---|
| Project | `⌘1` |
| Debug | `⌘5` |
| Problems | `⌘6` |
| Structure | `⌘7` |
| Git / Commit | `⌘0`, `⌘9` *(added)* |
| Terminal | `⌥F12` |
| Hide all tool windows | `⌘⇧F12` |

## Git

| GoLand | Zed key |
|---|---|
| Branches | `⌘~` |
| Push | `⌘⇧K` |
| Next / previous change | `⌃⌥⇧↓` / `⌃⌥⇧↑` |
| Show diff of a change | `⌘⌥⇧D` *(added)* |
| Rollback a change | `⌘⌥Z` *(added)* |
| Diff of the branch against master | `⌘⌥D` *(added)* |
| Compare against master vs HEAD | `⌘⌥⇧G` *(added)* |

## What is different

Things I used in GoLand that Zed does differently, as of Zed 1.33:

- **Run configurations** are JSON files, not a form: `tasks.json` for commands, `debug.json` for debug sessions. See [Run and debug](run-and-debug.md).
- **Refactoring** comes from gopls: rename, extract function or variable, inline, fill struct, add missing imports. All of them are behind `⌥⏎`. GoLand has more of its own refactorings.
- **Database and HTTP client** are not built in. I use a separate tool (TablePlus, `psql`, Postman).
- **Local history** does not exist. Commit often, or use git stash.
- **Code coverage** is not shown in the editor. Use `go test -coverprofile` and `go tool cover -html`.
- **Plugins** are much more limited. Zed extensions can add languages, language servers, debug adapters, themes, snippets and MCP servers, but no custom panels.
