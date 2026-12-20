# Example: nakama

Run, debug and review [`voodoo-nakama`](https://github.com/VoodooTeam/voodoo-nakama) from Zed.

```bash
./setup.sh nakama
```

It expects the repo in `~/pro_workspace/voodoo-nakama`. Set `NAKAMA_REPO` for another place: the PR review script reads it.

## What it adds

| Key | Does |
|---|---|
| `⌃⇧D` → **nakama: debug server (local config)** | Debug the server with `tests/resources/nakama-config-local.yml` |
| `⌃⇧D` → **nakama: debug tests in current file's package** | Debug the package's tests, databases started first |
| `⌃⇧S` | Run nakama without the debugger (`go tool task run`) |
| `⌃⇧C` | Run the console frontend on http://localhost:8080 (`go tool task console:run`) |

Tasks (`⌃⌥R`): build, build all, proto, test current package, test affected, vet, lint, deadcode, start the databases, run, dev (hot reload), console check, and **PR: review a PR**.

## Databases start first

Both debug configs run `ensure-dbs.sh` before the session starts:

1. If Docker is not running, it opens Docker Desktop and waits up to 90 seconds.
2. It runs `go tool task db:up`: start Postgres, Redis, MemoryDB and MinIO, then run the migrations.

All worktrees share the same containers: `docker-compose-dbs.yml` pins the Compose project name `nakama-dbs`.

The debug build needs the generated proto code. Run `go tool task proto` once on a fresh checkout or worktree.

## Debug the server

1. `⌃⇧D` → **nakama: debug server (local config)**.
2. Put a breakpoint in a manager, for example `PlayerProfileRepo.GetPlayerProfile`.
3. Call an rpc that reaches it, for example open a player in the console (http://localhost:7351, `admin` / `password`).

The debugger stops with the full stack: gRPC handler, interceptors, manager.

## Debug a Gwen test

Click ▶ next to a suite method, for example `func (s *SyncedStorageDeleteTest) TestMasterCanDeleteObjects()`, and pick **Debug**. A breakpoint in the manager stops there, with the request sent by the test.

## Review a PR

Task **PR: review a PR**:

1. pick a PR with fzf (needs `gh` and `fzf`)
2. it is checked out in a dedicated worktree, `~/pro_workspace/.worktrees/voodoo-nakama-review`
3. Zed opens it. `⌘⌥D` shows the whole PR diff

## Server panics at startup?

Check `go tool task run` first. If it panics too, it is the app, not Zed.

One case seen: `item "X" is not an item of the economy configuration`. A config stored in the local database, from an older test, replaced the game's seed. It was stored twice:

- the Postgres row `economy.main` in `storagefeatureinstanceactiveconfig`
- a cached copy in Redis, key `<prefix>_economy.main`

Delete both, or reset the local databases.
