# `mise plugins`

- **Usage:** `mise plugins [FLAGS] [SUBCOMMAND]`
- **Aliases:** `p`, `plugin`, `plugin-list`
- **Effect:** read-only
- **Source code:** [`src/cli/plugins/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/plugins/mod.rs)

Manage plugins

Plugins add tools, backends, environment directives, or bootstrap package
managers to mise. Most tools need no plugin because most registry tools use
built-in backends, and mise installs a missing plugin when a configured tool
needs it.

With no subcommand, lists installed plugins (same as `mise plugins ls`; the
flags below are passed to it). See [../plugins.md](../plugins.md)

## Flags
- **`-c --core`** — List the core tools built into mise instead of installed plugins
- **`-u --urls`** — Show each plugin's Git URL, ref, and commit
- **`--user`** — List installed plugins

  This is the default behavior but can be used with --core
  to show core and user plugins
- **`-h --help`** — Print help

## Subcommands

- [`mise plugins install [FLAGS] [NEW_PLUGIN] [GIT_URL]`](plugins/install.md)
- [`mise plugins link [-f --force] <NAME> [DIR]`](plugins/link.md)
- [`mise plugins ls [FLAGS]`](plugins/ls.md)
- [`mise plugins ls-remote [-u --urls] [--only-names]`](plugins/ls-remote.md)
- [`mise plugins uninstall [-a --all] [-p --purge] [PLUGIN]…`](plugins/uninstall.md)
- [`mise plugins update [-j --jobs <JOBS>] [PLUGIN]…`](plugins/update.md)

## Related documentation

- [Plugins](../plugins.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
