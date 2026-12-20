# Run and debug

Zed uses Delve to debug Go. `setup.sh` installs it.

## Tests from the gutter

Zed shows a ▶ next to every test function, subtest, table test case, benchmark and `main`. It also shows one next to testify suite methods (`func (s *MySuite) TestSomething()`), and runs only that method.

- Click ▶ and pick **Run** or **Debug**
- `⌃⇧R` runs the test under the cursor
- `⌃R` reruns the last one

## Debug

1. Toggle a breakpoint: click left of the line number, or `⌃F8`.
2. Start: ▶ → **Debug** on a test, or `⌃⇧D` to pick a debug config.
3. When it stops, the debug panel shows the threads, the stack, the variables, and a console where you can evaluate expressions (`userID`, `len(req.Keys)`, ...).

![The debugger stopped at a breakpoint in a repository method, reached from a console rpc: call stack, inline value of userID, and an evaluated expression in the debug console](img/debug-server-breakpoint.png)

Then: `F8` step over, `F7` step into, `⇧F8` step out, `F9` resume, `⌘F2` stop, `⌃D` rerun the last session.

To debug a process that is already running: `⌃⇧D`, then the **Attach** tab, then pick the process.

## Debug configs

Debug configs live in `~/.config/zed/debug.json`, so every project and worktree gets them. The core has two:

- **go: debug tests in current package**: all tests of the open file's package
- **go: debug main package (project root)**: `go run .` from the project root, under Delve

A config for your own server:

```json
{
  "label": "my-service: debug server",
  "adapter": "Delve",
  "request": "launch",
  "mode": "debug",
  "program": "$ZED_WORKTREE_ROOT",
  "cwd": "$ZED_WORKTREE_ROOT",
  "args": ["--config", "./config/local.yml"],
  "env": { "LOG_LEVEL": "debug" },
  "build": {
    "command": "/absolute/path/to/start-databases.sh",
    "args": [],
    "cwd": "$ZED_WORKTREE_ROOT"
  }
}
```

- `build` is a command Zed runs before the debug session starts, like "Before launch" in GoLand. Use it to start Docker and the databases. If it fails, the session does not start.
- Write the `build` command as an absolute path. Zed does not expand `$HOME` or `~` there. This repo writes `$HOME` and `$ZED_GOLAND` in its files, and `setup.sh` replaces them with real paths.
- Variables you can use: `$ZED_WORKTREE_ROOT` (project root), `$ZED_DIRNAME` (folder of the open file), `$ZED_FILE`, `$ZED_RELATIVE_FILE`.

The [nakama example](../examples/nakama/README.md) does this for a server that needs Postgres and Redis. Its script also starts Docker Desktop when it is not running.

## Tasks

Tasks are commands Zed runs in a terminal tab. They live in `~/.config/zed/tasks.json`.

- `⌃⌥R` or `⇧F10` lists them
- `⌃R` reruns the last one
- give a task its own key in `keymap.json`:

```json
{
  "context": "Workspace",
  "bindings": {
    "ctrl-shift-s": ["task::Spawn", { "task_name": "my-service: run" }]
  }
}
```

A task:

```json
{ "label": "go: test current package", "command": "go test -count 1 ./$(dirname \"$ZED_RELATIVE_FILE\")", "cwd": "$ZED_WORKTREE_ROOT" }
```

Add `"use_new_terminal": true` for long-running commands such as a server, so each run gets its own tab.
