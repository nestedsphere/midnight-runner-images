# `mise bootstrap services apply`

- **Usage:** `mise bootstrap services apply [FLAGS] [NAME]…`
- **Effect:** destructive — may delete or irreversibly overwrite
- **Source code:** [`src/cli/bootstrap.rs`](https://github.com/jdx/mise/blob/main/src/cli/bootstrap.rs)

Apply the service state declared in `[bootstrap.services]`

With no name, applies every declared service. With names, applies only
those and leaves every other declared service as it is.

## Arguments
- **`[NAME]…`** — Names of the services to apply, as declared in `[bootstrap.services]` (default: all)

## Flags
- **`-n --dry-run`** — Show what would change without changing anything
- **`-y --yes`** — Skip the confirmation prompt
- **`--force-restart`** — Skip `restart_when` checks: restart services that need it without waiting
- **`-h --help`** — Print help

## Examples

Show what would change

```
mise bootstrap services apply --dry-run
```

Apply one service and leave the others as they are

```
mise bootstrap services apply mise-history --yes
```

## Related documentation

- [Services](../../../bootstrap/services.md).
- [`mise bootstrap services <SUBCOMMAND>`](../services.md).
- [Global flags and argument syntax](../../index.md#global-flags).
