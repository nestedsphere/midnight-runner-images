<a id="daemons-settings-in-mise-toml"></a>
# `daemons_settings` in mise.toml

Part of the [mise.toml reference](../reference.md), generated from https://mise.jdx.dev/schema/mise.json. Names in angle brackets, such as `tasks.<name>`, stand for a key you choose,
and `<list>[].<key>` is a key of each table in a list.

Type: `table`, experimental

Project-wide daemon options.

- `daemons_settings.namespace` (`string`): Fixed pitchfork namespace for this project, replacing the hashed default so other projects can refer to its daemons by qualified ID.
- `daemons_settings.namespace_per_worktree` (`boolean`): Append a worktree-specific suffix to an explicit namespace when the project root is a linked git worktree. Default: `true`.

## Examples

<a id="daemons-settings"></a>
### `daemons_settings`

```toml
[daemons_settings]
namespace = "my-app"
namespace_per_worktree = true
```
