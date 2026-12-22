<a id="tool-config-in-mise-toml"></a>
# `tool_config` in mise.toml

Part of the [mise.toml reference](../reference.md), generated from https://mise.jdx.dev/schema/mise.json. Names in angle brackets, such as `tasks.<name>`, stand for a key you choose,
and `<list>[].<key>` is a key of each table in a list.

Type: `table`

policy for tools declared by this config root.

- `tool_config.locked` (`boolean`): require tools declared by this config root to resolve and install from their lockfiles. Default: `false`.

## Examples

<a id="tool-config"></a>
### `tool_config`

```toml
[tool_config]
locked = true
```

<a id="tool-config-locked"></a>
### `tool_config.locked`

```toml
# Only install the versions pinned in mise.lock
[tool_config]
locked = true
```
