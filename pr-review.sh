#!/usr/bin/env bash
set -euo pipefail

MAIN_REPO="${NAKAMA_REPO:-$HOME/pro_workspace/voodoo-nakama}"
REVIEW_DIR="${REVIEW_DIR:-$HOME/pro_workspace/.worktrees/voodoo-nakama-review}"

pick_pr() {
  gh pr list --limit 200 --json number,title,author,isDraft \
    --template '{{range .}}{{.number}}{{"\t"}}{{.author.login}}{{"\t"}}{{if .isDraft}}[draft] {{end}}{{.title}}{{"\n"}}{{end}}' \
    | fzf --prompt "PR> " --delimiter '\t' \
    | cut -f1
}

ensure_review_worktree() {
  if [ ! -d "$REVIEW_DIR" ]; then
    git -C "$MAIN_REPO" worktree add --detach "$REVIEW_DIR" origin/master
  fi
}

checkout_pr() {
  local number="$1"
  git -C "$REVIEW_DIR" fetch --quiet origin master
  (cd "$REVIEW_DIR" && gh pr checkout "$number" --detach --force)
}

main() {
  local number="${1:-}"
  if [ -z "$number" ]; then
    number="$(cd "$MAIN_REPO" && pick_pr)"
  fi
  [ -n "$number" ] || { echo "no PR picked"; exit 1; }
  ensure_review_worktree
  checkout_pr "$number"
  zed "$REVIEW_DIR"
  echo "PR #$number open in Zed. Press cmd-alt-d for the full branch diff."
}

main "$@"
