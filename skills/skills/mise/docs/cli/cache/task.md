# `mise cache task`

- **Usage:** `mise cache task [-J --json] <TASK>`
- **Effect:** read-only
- **Source code:** [`src/cli/cache/task.rs`](https://github.com/jdx/mise/blob/main/src/cli/cache/task.rs)

[experimental] Inspect artifact cache entries for a task

Lists the artifact cache entries of the tasks matching TASK with their key,
size, run time, last access, and outputs, and marks the entry that matches the
task's current inputs. Remove entries with `mise cache clear --task TASK`. See
[../../tasks/caching.md#enable-artifact-caching](../../tasks/caching.md#enable-artifact-caching).

## Arguments
- **`<TASK>`** — Task name or pattern to inspect

## Flags
- **`-J --json`** — Output in JSON format
- **`-h --help`** — Print help

## Examples

List the build task's cache entries

```
mise cache task build
```

## Related documentation

- [Task caching](../../tasks/caching.md).
- [`mise cache [SUBCOMMAND]`](../cache.md).
- [Global flags and argument syntax](../index.md#global-flags).
