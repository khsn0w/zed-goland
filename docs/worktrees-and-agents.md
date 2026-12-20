# Worktrees and agents

Coding agents work best with one git worktree per task. Each agent gets its own checkout and branch, and your own checkout stays untouched.

## Same config everywhere

All the config is global, in `~/.config/zed/`: no project `.zed/` folder. So every worktree gets the same tasks, debug configs and keys, whoever created it: Zed, an agent tool, or `git worktree add`.

A project `.zed/` folder is usually git-ignored, so new worktrees would not get it. That is why this repo keeps nothing there.

## Switch worktree

`⌃⌥W` opens the worktree picker: switch the window to another worktree, or open one in a new window.

## Set up a new worktree automatically

Zed can run a task after it creates a worktree. Add `"hooks": ["create_worktree"]` to a task:

```json
{
  "label": "set up new worktree",
  "command": "cp .env \"$ZED_WORKTREE_ROOT\"/",
  "cwd": "$ZED_MAIN_GIT_WORKTREE",
  "hooks": ["create_worktree"]
}
```

`$ZED_MAIN_GIT_WORKTREE` is the main checkout, `$ZED_WORKTREE_ROOT` the new worktree. It runs only for worktrees Zed creates.

## Shared local services

If your project starts databases with Docker Compose, give the compose file a fixed `name:`. Otherwise Compose takes the project name from the folder, and a second worktree tries to start a second set of containers on the same ports.
