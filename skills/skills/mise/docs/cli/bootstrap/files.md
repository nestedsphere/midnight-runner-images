# `mise bootstrap files`

- **Usage:** `mise bootstrap files <SUBCOMMAND>`
- **Effect:** read-only
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Manage system files and directories declared in `[bootstrap]`

Applies `[bootstrap.files]` and `[bootstrap.directories]`: paths that need a
specific owner, group, or mode, or that must exist or be absent system-wide,
such as configuration under /etc. For files in your home directory that you
edit, use `[dotfiles]` and `mise dotfiles`.

## Flags
- **`-h --help`** — Print help

## Examples

Exit with status 1 if any file or directory differs from the config

```
mise bootstrap files status --missing
```

Show what would change

```
mise bootstrap files apply --dry-run
```

Apply without a prompt

```
mise bootstrap files apply --yes
```

## Subcommands

- [`mise bootstrap files apply [FLAGS]`](files/apply.md)
- [`mise bootstrap files status [FLAGS]`](files/status.md)

## Related documentation

- [System files and directories](../../bootstrap/files.md).
- [`mise bootstrap [FLAGS] [SUBCOMMAND]`](../bootstrap.md).
- [Global flags and argument syntax](../index.md#global-flags).
