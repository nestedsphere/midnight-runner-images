# `mise installs`

- **Usage:** `mise installs [SUBCOMMAND]`
- **Effect:** read-only
- **Source code:** [`src/cli/installs/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/installs/mod.rs)

[experimental] Inspect and choose identity-layout installations

With `install_layout = "identity"`, each installation lives in its own
`<label>-<hash>` directory, and several installations of one version can
exist side by side (different options, platforms, pinned artifacts, or a
refreshed copy). These commands list them, choose which one mise uses when
no lockfile pins one, and move installations made before you turned the
layout on into it. With no subcommand, runs `mise installs ls`. See
[../dev-tools/install-layout.md](../dev-tools/install-layout.md).

## Flags
- **`-h --help`** — Print help

## Subcommands

- [`mise installs ls [-J --json] [--no-header] [TOOL]…`](installs/ls.md)
- [`mise installs migrate [-n --dry-run] [TOOL@VERSION]…`](installs/migrate.md)
- [`mise installs select <INSTALLATION>`](installs/select.md)

## Related documentation

- [Identity install layout](../dev-tools/install-layout.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
