# zed-goland

[Zed](https://zed.dev) set up to feel like GoLand, for working on `voodoo-nakama`.
One script installs everything: GoLand keymap and look, run and debug, databases, the console, worktrees, PR review and proto support.

I use it with Herdr to run coding agents. Zed is where I read code, review diffs and PRs, and run or debug the server.

## Install

```bash
git clone git@github.com:khsn0w/zed-goland.git ~/pro_workspace/zed-goland
~/pro_workspace/zed-goland/setup.sh
```

`setup.sh` installs:

- Zed, JetBrains Mono, and the JetBrains Mono Nerd Font (for terminal prompt icons)
- `gopls`, `dlv` (Delve, the Go debugger) and `buf` 1.76 (proto language server)
- the Zed config in `~/.config/zed/`: settings, keymap, tasks, debug configs. Files already there are backed up as `*.bak.<timestamp>`

It expects `voodoo-nakama` in `~/pro_workspace/voodoo-nakama`. Pass another path as the first argument if yours is elsewhere.

## Keys

Zed uses its JetBrains keymap as the base, so most GoLand shortcuts already work (`⌘B` go to definition, `⌘⌥B` / `⌘U` go to implementation, ...). Added on top:

| Key | Does |
|---|---|
| `⌃⇧D` | Pick a debug config and start it |
| `⌃D` | Rerun the last debug session |
| `⌘F2` | Stop the debugger |
| `⌃⇧S` | Run nakama (no debugger) |
| `⌃⇧C` | Run the console (frontend) on http://localhost:8080 |
| `⌃R` | Rerun the last task |
| `⌃⇧R` | Run the test under the cursor |
| `⌃⌥W` | Switch git worktree |
| `⌘⌥D` | Full diff of the branch against master |
| `⌃⌥⇧↓` / `⌃⌥⇧↑` | Next / previous changed block |
| `⌘⇧A` | Command palette (Find Action) |
| `⌥F12` | Terminal |
| `⌘9` | Git panel |

`⌥` is the Option key. If a key clashes with a window manager such as Rectangle, change it in `~/.config/zed/keymap.json`.

## Run and debug

The databases start by themselves: every debug config first runs `ensure-dbs.sh`. It opens Docker Desktop if it is not running, then runs `go tool task db:up` (start Postgres, Redis, MemoryDB and MinIO, then run migrations).

The debug build needs the generated proto code. Run `go tool task proto` once on a fresh checkout.

### Debug one test

1. Put a breakpoint: click left of the line number.
2. Click ▶ next to a test function or a Gwen suite method (`func (s *MyTest) TestSomething()`), then pick **Debug**.

It works for testify suites too: Zed runs only that method.
The first debug build takes about a minute; later ones are faster.

To debug every test in a package, use `⌃⇧D` and pick **nakama: debug tests in current file's package**.

### Debug the server

1. `⌃⇧D`, pick **nakama: debug server (local config)**.
2. Put a breakpoint in a manager or handler.
3. Call an rpc: from the console (http://localhost:7351, `admin` / `password`), the frontend, or a client.

The debug panel shows the stack, variables, and a console to evaluate expressions (`userID`, `req.Keys`, ...).
After the first run, `⌃D` restarts the same session.

### Run without the debugger

- `⌃⇧S` runs `go tool task run` in a terminal tab
- `⌃⇧C` runs the console dev server (`go tool task console:run`)
- `⌘⇧A`, then `task: spawn`, lists every task: build, proto, test package, lint, deadcode, ...

## Worktrees and agents

Agents work best in their own git worktree, one per task. All the Zed config is global, so every worktree gets the same tasks, debug configs and keys, whoever created it (Zed, Herdr, `git worktree add`).

- `⌃⌥W` switches the window to another worktree
- All worktrees share the same local databases (`docker-compose-dbs.yml` pins the project name `nakama-dbs`)

## PR review

- Task **PR: review a PR**: pick a PR with fzf. It is checked out in a dedicated review worktree (`~/pro_workspace/.worktrees/voodoo-nakama-review`) and opened in Zed. Needs `gh` and `fzf`.
- `⌘⌥D` shows the full diff of the branch against master
- The gutter marks every change against master, not only uncommitted ones (`git.diff_base: default_branch`)
- Tasks **PR: show description and comments**, **PR: show CI checks**, **PR: open in browser**

## Proto files

Only the `buf` language server runs on `.proto` files. It reads `buf.yaml`, so imports such as `extensions.proto` and `google/api/annotations.proto` resolve, and `⌘B` jumps into them.

- The proto extension's other servers (`protols`, `protobuf-language-server`) are turned off: they ignore `buf.yaml` and show "failed to find proto file" on imports
- Use buf 1.76 or newer for the language server: 1.59 shows thousands of warnings from googleapis files on the file you have open. The repo's codegen keeps its own pinned buf, so `task proto` is not affected

## Troubleshooting

| Problem | Fix |
|---|---|
| `?` boxes in the terminal prompt | Terminal font must be `JetBrainsMono Nerd Font` (set by `setup.sh`) |
| Debug build fails on missing packages | `go tool task proto` |
| Server panics at startup | Run `go tool task run`. If it panics too, it is the app, not Zed. Often a stale config stored in the local database |
| Proto imports red or many yellow warnings | `buf --version` should be 1.76+, then `editor: restart language server` |
| A breakpoint in a test file shows "Failed to set breakpoints" while debugging the server | Expected: test files are not in the server binary |

## Change the config

Edit the live files in `~/.config/zed/` (Zed reloads them right away), then copy them back to this repo:

```bash
./capture.sh
```

It replaces your home and repo paths with `$HOME` and `$ZED_GOLAND`, which `setup.sh` fills in on install.

Do not symlink `~/.config/zed` files to this repo: Zed does not reload a file changed through a symlink.
