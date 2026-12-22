# `mise doctor`

- **Usage:** `mise doctor [-J --json] [SUBCOMMAND]`
- **Aliases:** `dr`
- **Effect:** read-only
- **Source code:** [`src/cli/doctor/mod.rs`](https://github.com/jdx/mise/blob/main/src/cli/doctor/mod.rs)

Check your mise setup for problems

Prints mise's version, whether shell activation and shims are set up, its
directories, the config files, tools, and environment in use, and its settings,
then lists any problems and warnings with a suggested fix. Exits with status 1
when it finds a problem. Include this output when you report a bug.

With the experimental `verify_installs` setting on, it also checks each
installed version in the current toolset against the `tree` digest mise.lock
records for it, without reinstalling anything. A tool whose files differ is
a problem; one whose files differ from a digest from mise-versions that no
install has confirmed is only a warning. See
[../dev-tools/mise-lock.md#verifying-installed-tools](../dev-tools/mise-lock.md#verifying-installed-tools).

## Flags
- **`-J --json`** — Output in JSON format
- **`-h --help`** — Print help

## Examples

Check the setup and list problems

```
mise doctor
```

Print the report as JSON

```
mise doctor --json
```

## Subcommands

- [`mise doctor path [-f --full]`](doctor/path.md)
- [`mise doctor project [-J --json]`](doctor/project.md)

## Related documentation

- [Troubleshooting](../troubleshooting.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
