# midnight-runner-images

This repository contains the container images for Midnight Runner.

## Images

| Directory | Image | Contents |
| --- | --- | --- |
| `sandbox/` | `ghcr.io/nestedsphere/midnight-runner-sandbox` | mise, Chromium and developer tools |
| [skills/](skills/README.md) | `ghcr.io/nestedsphere/midnight-runner-skills` | Agent skills, references and licenses |

The sandbox image contains the latest Chromium package available from Debian at build time.
Use `/usr/bin/chromium` to start Chromium.
The sandbox image includes GCC and the C standard library headers from Debian.
It also includes the PostgreSQL server and the `psql` client from Debian.

At build time, mise installs these developer tools:

- Node.js (latest LTS release)
- Go (latest stable release)
- Python (latest stable release)
- Ruby (latest stable release)
- ripgrep, jq and yq (latest releases)
- Helm (latest 4.x release)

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
