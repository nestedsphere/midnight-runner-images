# `mise mcp`

- **Usage:** `mise mcp`
- **Source code:** [`src/cli/mcp.rs`](https://github.com/jdx/mise/blob/main/src/cli/mcp.rs)

Run the Model Context Protocol server over stdin/stdout

Exposes project tools, tasks, environment, and configuration to an MCP client.
The client, such as an AI coding assistant, starts this command and exchanges
messages with it. Start it in the project directory or pass `--cd`: the
resources describe that project.

Resources (JSON):
- mise://tools: active tool versions (?include_inactive=true adds the rest)
- mise://tasks: task definitions, including monorepo subproject tasks
- mise://env: environment variables
- mise://config: loaded config files and the project root

Environment resources contain real values, including secrets.

Tools:
- list_commands: every mise command and its declared effect
- run_task: run a task with your permissions; it can change files and call
  external services
- install_tool: install a tool version, as `mise install` does

run_task and install_tool refuse a project whose config files are not
trusted; run `mise trust` there after reviewing them.

See [../mcp.md](../mcp.md) for client configuration and access controls.

## Flags
- **`-h --help`** — Print help

## Examples

Serve a project from another directory, as an MCP client config does

```
mise --cd /path/to/project mcp
```

## Related documentation

- [AI assistants (MCP)](../mcp.md).
- [All commands](index.md).
- [Global flags and argument syntax](index.md#global-flags).
