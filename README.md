# midnight-runner-images

This repository contains the container images for Midnight Runner.

## Images

| Directory | Image | Contents |
| --- | --- | --- |
| `sandbox/` | `ghcr.io/nestedsphere/midnight-runner-sandbox` | mise, PostgreSQL, and developer tools |
| [skills/](skills/README.md) | `ghcr.io/nestedsphere/midnight-runner-skills` | Agent skills, references and licenses |

The Sandbox runs as the non-root `sandbox` user. This user can install tools with mise.
Install Debian packages when you build the image.
The sandbox image includes GCC and the C standard library headers from Debian.

At build time, mise installs these developer tools:

- Node.js (latest LTS release)
- Go (latest stable release)
- Python (latest stable release)
- Ruby (latest stable release)
- ripgrep, jq and yq (latest releases)
- Helm (latest 4.x release)
- GitHub CLI (`gh`, latest release)
- GitHub Stacked PRs (`gh stack`, latest 0.3.x release)

The sandbox build checks that both GitHub commands report their versions.

### PostgreSQL

Use `pg_virtualenv` to start a temporary PostgreSQL server for a command.
It sets the PostgreSQL connection variables and removes the database when the command exits.

```sh
pg_virtualenv psql -c 'SELECT 1'
```

To run the Midnight Runner test suite from its checkout, pass the connection URL to the test command.

```sh
pg_virtualenv bash -c '
  export RUNNER_TEST_POSTGRES_URL="postgresql://$PGUSER:$PGPASSWORD@$PGHOST:$PGPORT/$PGDATABASE?sslmode=disable"
  scripts/ci-go.sh
'
```

### Chromium with Playwright

The image includes the system libraries for Chromium. Use the Playwright version in your project to download its browser.

1. Install the project's npm dependencies.
2. Run `npx playwright install chromium` from the project directory.
3. Run the browser tests as the Sandbox user.

## Publication

When changes enter `main`, GitHub Actions builds and publishes the images for changed image directories.
Each top-level directory with a `Dockerfile` has its own build context and version.
The workflow publishes Linux AMD64 images to GitHub Container Registry.

The version starts at `0.0.1`.
The last number counts commits on the first-parent history of `main` that change the image directory.
A push with multiple such commits can increase the version by more than one.
If only files outside the image directory change, the workflow does not build that image.

## Add an image

1. Create a directory at the top level of the repository.
2. Use lowercase letters, digits and hyphens in the directory name.
3. Add a `Dockerfile` and all necessary build files to the directory.
4. Add a `.dockerignore` file for files that the build does not need.
5. Merge the changes into `main`.

The workflow publishes the image as `ghcr.io/nestedsphere/midnight-runner-<directory>:0.0.1`.
