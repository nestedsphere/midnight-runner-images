# Cookbook overview

Each recipe gives the config and commands for one kind of project or workflow.
Start from the closest one and change its versions, paths and commands to match
your project.

| Recipe                                                   | What it sets up                                                                  |
| -------------------------------------------------------- | -------------------------------------------------------------------------------- |
| [Tips and tricks](../tips-and-tricks.md)                 | Short recipes for everyday commands, scripts, configuration and the shell prompt |
| [Bazel](bazel.md)                       | Bazel from a project's `.bazelversion`, or Bazelisk                              |
| [C++ and CMake](cpp.md)                 | CMake with configure, build and clean tasks                                      |
| [Neovim](neovim.md)                     | Highlighting for task scripts and language servers for embedded code             |
| [Node.js](nodejs.md)                    | npm scripts as tasks, pnpm or aube, and package managers without Corepack        |
| [Python](python.md)                     | A `requirements.txt` virtualenv, a uv project, and uv scripts                    |
| [Ruby on Rails](ruby.md)                | Ruby from `.ruby-version` with Bundler and Rails tasks                           |
| [Project scaffolding tasks](presets.md) | A global task that adds tools and tasks to a new project                         |
| [Terraform and OpenTofu](terraform.md)  | init, validate, plan and apply tasks for a subdirectory                          |
| [Docker](docker.md)                     | mise in a container image, with tools installed during the build                 |

Several recipes define an install task for project packages. The experimental
[`mise deps`](../dev-tools/deps.md) can replace it and run the package manager
only when the manifest or lockfile changes, or when its outputs go missing.

For the reference behind the recipes, see [task configuration](../tasks/task-configuration.md),
[environment variables](../environments/index.md) and [Dev tools](../dev-tools/index.md).

<a id="contributing"></a>
## Share a recipe

Post the recipe in the
[cookbook discussion](https://github.com/jdx/mise/discussions/3645). Include the
prerequisites, a complete config, the command to run and the expected result.
