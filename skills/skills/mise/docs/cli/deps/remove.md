# `mise deps remove`

- **Usage:** `mise deps remove <PACKAGES>…`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/deps/remove.rs`](https://github.com/jdx/mise/blob/main/src/cli/deps/remove.rs)

Remove packages from the project's dependencies

Runs the package manager's remove command, which updates the project's manifest
and its lockfile, not mise.toml. Name each package as `<ecosystem>:<package>`,
such as `npm:lodash`.

## Arguments
- **`<PACKAGES>…`** — Packages to remove, such as `npm:lodash`

## Flags
- **`-h --help`** — Print help

## Examples

Remove lodash from package.json

```
mise deps remove npm:lodash
```

## Related documentation

- [Project dependencies](../../dev-tools/deps.md).
- [`mise deps [FLAGS] [PROVIDER] [SUBCOMMAND]`](../deps.md).
- [Global flags and argument syntax](../index.md#global-flags).
