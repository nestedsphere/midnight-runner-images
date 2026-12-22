<a id="shell-alias-in-mise-toml"></a>
# `shell_alias` in mise.toml

Part of the [mise.toml reference](../reference.md), generated from https://mise.jdx.dev/schema/mise.json. Names in angle brackets, such as `tasks.<name>`, stand for a key you choose,
and `<list>[].<key>` is a key of each table in a list.

Type: `table`

shell aliases.

- `shell_alias.<name>` (`string`): command to run.

## Examples

<a id="shell-alias"></a>
### `shell_alias`

```toml
[shell_alias]
ll = "ls -la"
gs = "git status"
```

<a id="shell-alias-name"></a>
### `shell_alias.<name>`

```toml
[shell_alias]
ll = "ls -la"
```
