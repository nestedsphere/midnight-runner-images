<a id="daemon-groups-in-mise-toml"></a>
# `daemon_groups` in mise.toml

Part of the [mise.toml reference](../reference.md), generated from https://mise.jdx.dev/schema/mise.json. Names in angle brackets, such as `tasks.<name>`, stand for a key you choose,
and `<list>[].<key>` is a key of each table in a list.

Type: `table`, experimental

Named groups of project daemons. Members are daemon names or other group names declared in the same project.

- `daemon_groups.<name>` (`string[] | table`): Daemon or group names in this project.
- `daemon_groups.<name>.daemons` (`string[]`): Daemon or group names in this project.

## Examples

<a id="daemon-groups"></a>
### `daemon_groups`

```toml
[daemons]
postgres = "18"
redis = "7"

[daemon_groups]
default = ["postgres", "redis"]
```

<a id="daemon-groups-name"></a>
### `daemon_groups.<name>`

```toml
[daemon_groups]
default = ["postgres", "redis"]
full = ["default", "worker"]
```
