# `mise patrons`

- **Usage:** `mise patrons [-J --json] [--refresh]`
- **Effect:** read-only
- **Source code:** [`src/cli/patrons.rs`](https://github.com/jdx/mise/blob/main/src/cli/patrons.rs)

Show the individuals supporting mise as Patron-tier members

Fetches the list from <https://jdx.dev/patrons.json> and caches it for a day;
pass `--refresh` to fetch it now. If the fetch fails, the cached list is used.
Terminals that support OSC 8 hyperlinks show each name as a link.

To appear here, become a patron at <https://jdx.dev/sponsors.html>.

## Flags
- **`-J --json`** — Output in JSON format
- **`--refresh`** — Fetch the list now instead of using the cached copy
- **`-h --help`** — Print help

## Examples

List the patrons

```
mise patrons
```

Fetch the list now and print it as JSON

```
mise patrons --refresh -J
```

## Related documentation

- [Supporting mise](../about.md#supporting-mise).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
