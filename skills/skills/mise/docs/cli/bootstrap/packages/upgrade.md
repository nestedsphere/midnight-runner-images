# `mise bootstrap packages upgrade`

- **Usage:** `mise bootstrap packages upgrade [FLAGS] [PACKAGE]…`
- **Aliases:** `up`
- **Effect:** modifies state
- **Source code:** [`src/cli/system/upgrade.rs`](https://github.com/jdx/mise/blob/main/src/cli/system/upgrade.rs)

Upgrade installed packages from `[bootstrap.packages]`

Refreshes package manager metadata, then upgrades the configured packages
that are already installed. Each manager decides which version is current.
Version pins in config are honored where the manager can install them;
other pinned entries are skipped with a warning. Packages that are not
installed yet are skipped; install them with `mise bootstrap packages apply`.
See [../../../bootstrap/packages/index.md](../../../bootstrap/packages/index.md) for what each manager does.

Name packages as `manager:package` to upgrade only those.

## Arguments
- **`[PACKAGE]…`** — Packages as `manager:package`; defaults to every package in `[bootstrap.packages]`

## Flags
- **`-m --manager <MANAGER>`** — Only upgrade packages for this built-in or plugin manager
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`-h --help`** — Print help

## Examples

Show what would be upgraded

```
mise bootstrap packages upgrade --dry-run
```

Upgrade every configured package that is already installed

```
mise bootstrap packages upgrade
```

Upgrade only apt packages, without a prompt

```
mise bootstrap packages upgrade --manager apt --yes
```

Upgrade one Homebrew formula

```
mise bootstrap packages upgrade brew:postgresql@17
```

## Related documentation

- [Bootstrap packages](../../../bootstrap/packages/index.md).
- [`mise bootstrap packages <SUBCOMMAND>`](../packages.md).
- [Global flags and argument syntax](../../index.md#global-flags).
