# Git and PR review

## The gutter shows the whole branch

The config sets `"git": { "diff_base": "default_branch" }`. The colored marks in the gutter show every change against master, not only uncommitted ones. On a PR branch, that is the whole PR, right in the code.

- `⌘⌥⇧G` switches the gutter between "against master" and "against HEAD" (uncommitted only)
- `⌃⌥⇧↓` / `⌃⌥⇧↑` jump to the next or previous changed block
- `⌘⌥⇧D` shows the diff of the block under the cursor
- `⌘⌥Z` rolls the block back

## Branch diff

`⌘⌥D` opens the diff of the whole branch against master in one scrollable view. You can edit, navigate and use language features from it.

## Blame

Inline blame shows the author and date of the current line after a short delay.

## Git panel

`⌘0` or `⌘9` opens the git panel: stage, commit, push (`⌘⇧K`), switch branch (`⌘~`).

## PR tasks

These tasks use the GitHub CLI (`gh`) on the branch you have open:

- **PR: show description and comments**
- **PR: show CI checks**
- **PR: open in browser**

To review someone's PR without touching your own branch, check it out in a separate worktree. The [nakama example](../examples/nakama/README.md) has a script for that: pick a PR with fzf, it is checked out in a review worktree and opened in Zed.
