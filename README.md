# zed-goland

[Zed](https://zed.dev) set up to feel like GoLand.

Zed is a fast native editor. With the JetBrains keymap, a JetBrains theme and icons, gopls, Delve and a few tasks, it covers what I used GoLand for every day: navigation, running and debugging tests and servers, git and PR review. It also handles the agent workflow: one git worktree per task.

I use it next to Herdr, which runs my coding agents. Zed is where I read code, review diffs and PRs, and run or debug.

## Install

```bash
git clone git@github.com:khsn0w/zed-goland.git ~/pro_workspace/zed-goland
~/pro_workspace/zed-goland/setup.sh
```

`setup.sh` installs:

- Zed, JetBrains Mono, and the JetBrains Mono Nerd Font (for terminal prompt icons)
- `gopls` and `dlv` (Delve, the Go debugger) with `go install`
- `buf` 1.76 (proto language server), the prebuilt binary, into `bin/` of this repo. It does not replace a `buf` you already have
- the Zed config in `~/.config/zed/`: settings, keymap, tasks, debug configs. Files already there are backed up as `*.bak.<timestamp>`

To add a project example, name it: `./setup.sh nakama`. See [examples](#examples).

## Most used keys

| Key | Does |
|---|---|
| `⇧⇧` or `⌘⇧A` | Find action |
| `⌘O` / `⌘⇧O` | Go to symbol / file |
| `⌘B` / `⌘⌥B` | Go to definition / implementation |
| `⌥F7` | Find usages |
| `⇧F6` | Rename |
| `⌥⏎` | Show code actions |
| `⌃⇧R` | Run the test under the cursor |
| `⌃⇧D` / `⇧F9` | Start debugging (pick a config) |
| `⌃F8` | Toggle breakpoint |
| `F8` / `F7` / `F9` | Step over / step into / resume |
| `⌘⌥D` | Diff of the branch against master |
| `⌃⌥W` | Switch git worktree |

`⌥` is the Option key. The full list is in [GoLand to Zed](docs/goland-to-zed.md).

## Docs

- [GoLand to Zed](docs/goland-to-zed.md): key cheat sheet, and what is different or missing
- [Run and debug](docs/run-and-debug.md): tests from the gutter, debug configs, tasks, start a database before a debug run
- [Git and PR review](docs/git-and-review.md): diff against master, changed blocks, blame, PR tasks
- [Worktrees and agents](docs/worktrees-and-agents.md): one worktree per agent, same config everywhere
- [Languages](docs/languages.md): gopls settings, proto files with buf
- [Troubleshooting](docs/troubleshooting.md)

## Examples

Project-specific tasks, debug configs and keys, built on the core. Each example is a folder in `examples/`.

- [nakama](examples/nakama/README.md): debug the `voodoo-nakama` server with its databases started first, run the console frontend, review a PR in a dedicated worktree

## Change the config

Edit the live files in `~/.config/zed/` (Zed reloads them right away), then copy them back into the repo:

```bash
./capture.sh
```

It splits the live config back into `core/` and `examples/<name>/`: an entry that names an example (a label such as `nakama: ...`, or a script path) goes to that example. Your home and repo paths become `$HOME` and `$ZED_GOLAND`, which `setup.sh` fills in on install.

Do not symlink `~/.config/zed` files to this repo: Zed does not reload a file changed through a symlink.
