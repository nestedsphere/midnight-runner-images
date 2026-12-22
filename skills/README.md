# Midnight Runner Skills

A library of skills for software development, technical investigation, and Agent coordination.

The library is available as a single OCI image. Each Agent selects the skills it needs in its configuration. The image contains the instruction files, references, scripts, and applicable licenses for each skill.

## Find a skill

Browse the [skill library](skills/) or start with one of these collections.

| Area | Example skills |
| --- | --- |
| Software development | [TDD](skills/tdd/SKILL.md), [code review](skills/code-review/SKILL.md), [diagnosing bugs](skills/diagnosing-bugs/SKILL.md) |
| Design | [Domain modeling](skills/domain-modeling/SKILL.md), [codebase design](skills/codebase-design/SKILL.md), [frontend design](skills/frontend-design/SKILL.md) |
| Go | [Code style](skills/golang-code-style/SKILL.md), [testing](skills/golang-testing/SKILL.md), [concurrency](skills/golang-concurrency/SKILL.md) |
| Platform engineering | [PromQL](skills/promql/SKILL.md), [Helm charts](skills/helm-chart-scaffolding/SKILL.md), [mise](skills/mise/SKILL.md) |
| Coordination | [Coordinate change](skills/coordinate-change/SKILL.md), [develop specification](skills/develop-specification/SKILL.md), [manage pull request](skills/manage-pull-request/SKILL.md) |

## Use with kagent

1. Get the image digest from a published image in GitHub Container Registry.
2. Add the skills to the `spec.skills` list in your AgentTemplate.
3. Apply the AgentTemplate to your kagent installation.

For example, replace `<digest>` with the published SHA-256 digest.

```yaml
spec:
  skills:
    - name: tdd
      source:
        oci: ghcr.io/nestedsphere/midnight-runner-skills@sha256:<digest>
        path: tdd
    - name: code-review
      source:
        oci: ghcr.io/nestedsphere/midnight-runner-skills@sha256:<digest>
        path: code-review
```

The `path` is the skill directory at the root of the OCI image. Both entries select content from the same image.

## Build and publish

To build the image locally, install Docker and run this command from the repository root.

```sh
docker build -t midnight-runner-skills:local skills
```

The [GitHub Actions workflow](../.github/workflows/images.yml) publishes the image when files in this directory change on `main`.
The new version sequence starts at `0.0.1`. The patch number counts commits that change this directory on the first-parent history of `main`.
A retry for the same revision uses the same version.

Get the image digest from the workflow summary for kagent configuration.
Give `midnight-runner-images` Actions write access to the existing GHCR package.

## Add or update a skill

1. Create a directory under `skills/` with the skill name.
2. Add the `SKILL.md` file with matching `name` metadata.
3. Add the supporting files and applicable license.
4. Record the source of vendored content in [SOURCES.md](SOURCES.md).
5. Build the image to check that the package is complete.

For writing and repository rules, see [AGENTS.md](AGENTS.md).

## Sources and licenses

The library includes original skills and vendored skills from several upstream projects. See [SOURCES.md](SOURCES.md) for source revisions and license information.
