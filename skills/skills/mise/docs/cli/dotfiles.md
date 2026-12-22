# `mise dotfiles`

- **Usage:** `mise dotfiles [--local] <SUBCOMMAND>`
- **Aliases:** `dot`
- **Effect:** read-only
- **Source code:** [`src/cli/dotfiles/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/dotfiles/mod.rs)

Deploy, track, and sync dotfiles

A `[dotfiles]` entry deploys a file (from a source with `symlink`, `symlink-each`, `copy`, or `template`, or from inline `content`), removes one (`mode = "absent"`), sets an existing path's `permissions`, edits part of a file, or tracks a live file where it is (`mode = "track"`). mise saves tracked files to a local Git history that you can browse and roll back, and syncs it with other machines through an origin repository. `mise dot` is a shorter alias.

Deploy files with `add`, `apply`, `diff`, `status`, and `unapply`. Track and restore files with `track`, `save`, `history`, `rollback`, and `undo`. Sync them with `origin`, `sync`, and `pull`.

See [../dotfiles.md](../dotfiles.md) and [../dotfiles/history.md](../dotfiles/history.md)

## Flags
- **`--local`** — Work on this machine's local-only history (`mode = "track-local"`), which is never shared
- **`-h --help`** — Print help

## Examples

Start managing ~/.zshrc from your dotfiles directory

```
mise dot add ~/.zshrc
```

Deploy every [dotfiles] entry

```
mise dot apply
```

Show the state of your dotfiles and their history

```
mise dot status
```

Save the history of a directory in place

```
mise dot track ~/.config/nvim
```

List saved checkpoints

```
mise dot history
```

## Subcommands

- [`mise dotfiles add [FLAGS] [TARGET]…`](dotfiles/add.md)
- [`mise dotfiles apply [FLAGS] [TARGET]…`](dotfiles/apply.md)
- [`mise dotfiles capture [--label <LABEL>] <-- COMMAND>…`](dotfiles/capture.md)
- [`mise dotfiles conflicts [--difftool] [--tool <TOOL>] [PATH]…`](dotfiles/conflicts.md)
- [`mise dotfiles diff [--prompt-secrets] [TARGET]…`](dotfiles/diff.md)
- [`mise dotfiles edit [FLAGS] <TARGET>`](dotfiles/edit.md)
- [`mise dotfiles exclude <GLOB>`](dotfiles/exclude.md)
- [`mise dotfiles files [FLAGS] [PATH]`](dotfiles/files.md)
- [`mise dotfiles history [FLAGS] [SUBCOMMAND]`](dotfiles/history.md)
- [`mise dotfiles include <GLOB>`](dotfiles/include.md)
- [`mise dotfiles notify`](dotfiles/notify.md)
- [`mise dotfiles origin [--remove] [SUBCOMMAND]`](dotfiles/origin.md)
- [`mise dotfiles paths [FLAGS]`](dotfiles/paths.md)
- [`mise dotfiles pull [FLAGS]`](dotfiles/pull.md)
- [`mise dotfiles recover [--keep-current] [-y --yes] [OPERATION]`](dotfiles/recover.md)
- [`mise dotfiles rollback [FLAGS] [PATH]…`](dotfiles/rollback.md)
- [`mise dotfiles save [FLAGS] [PATH]…`](dotfiles/save.md)
- [`mise dotfiles status [FLAGS] [TARGET]…`](dotfiles/status.md)
- [`mise dotfiles sync [FLAGS]`](dotfiles/sync.md)
- [`mise dotfiles track [FLAGS] <PATH>…`](dotfiles/track.md)
- [`mise dotfiles unapply [FLAGS] [TARGET]…`](dotfiles/unapply.md)
- [`mise dotfiles undo [-n --dry-run] [-y --yes] [REF]`](dotfiles/undo.md)
- [`mise dotfiles untrack <PATH>…`](dotfiles/untrack.md)
- [`mise dotfiles watch [--once] [-J --json]`](dotfiles/watch.md)

## Related documentation

- [Dotfiles](../dotfiles.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
