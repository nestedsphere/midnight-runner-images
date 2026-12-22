# Vendored skill sources

The following skills were vendored on 2026-12-04 with their supporting files.
The snapshots can contain local changes from the upstream revisions recorded
by the installer. Update each package deliberately.

| Skill | Upstream collection | Installer revision |
| --- | --- | --- |
| [frontend-design](skills/frontend-design/SKILL.md) | [anthropics/skills](https://github.com/anthropics/skills) | `c82f95bc9d46711013adb11f692bcd915f559ce0` |
| [documentation-writer](skills/documentation-writer/SKILL.md) | [github/awesome-copilot](https://github.com/github/awesome-copilot) | `43a11657b19afaa96568f4736a14f80583b8f583` |
| [helm-chart-scaffolding](skills/helm-chart-scaffolding/SKILL.md) | [wshobson/agents](https://github.com/wshobson/agents) | `e66c24f24d475dff3d34cc3042038b4003ced44e` |
| [vercel-composition-patterns](skills/vercel-composition-patterns/SKILL.md) | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `5a37a6329fbad3666c3207392a6a7c0110e92efb` |
| [vercel-react-best-practices](skills/vercel-react-best-practices/SKILL.md) | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `5a37a6329fbad3666c3207392a6a7c0110e92efb` |
| [web-design-guidelines](skills/web-design-guidelines/SKILL.md) | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `5a37a6329fbad3666c3207392a6a7c0110e92efb` |

The Anthropic skill includes its own `LICENSE.txt`. The GitHub and wshobson
skills include the upstream repository license alongside each skill. Vercel
declares the agent-skills collection MIT in its upstream README; the React skills
also retain their MIT frontmatter declarations. Upstream provides no standalone
license file in that collection at the recorded revision.

`web-design-guidelines` includes a local offline adaptation: its instructions
load `references/command.md` instead of fetching live rules. The skill records
the guidelines source revision and SHA-256; preserve both with the snapshot.

## Pocock collection

The Pocock skills were copied with their supporting files from version 1.3.2
of the mattpocock-skills plugin.
The installer records [mattpocock/skills](https://github.com/mattpocock/skills)
revision `58af1d77d729302e277e034758973e42561a63f8`.
Each selected skill includes the collection's MIT license. The PR composition
skill also preserves its upstream attribution in `CREDITS.md`.

## Grafana collection

[promql](skills/promql/SKILL.md) is vendored from
[grafana/skills](https://github.com/grafana/skills/tree/8fb72a527961f05e708f53d2a0500709e12d7970/skills/grafana-core/promql)
at revision `8fb72a527961f05e708f53d2a0500709e12d7970`. The copy includes the
upstream reference file and Apache-2.0 license.

## Mise

[mise](skills/mise/SKILL.md) and its supporting documentation were extracted from
`/mise/builtin-skills/mise` in the tested Midnight Runner mise sandbox image,
`ghcr.io/nestedsphere/midnight-runner-mise@sha256:96a7af846b1aac4ce02a6ce71241221ae2ab0d2c7ac9556478850692addadd63`.
The bundled skill matches [mise v2026.12.12](https://github.com/jdx/mise/tree/v2026.12.12)
and retains its `.mise-version` manifest. The accompanying MIT license is from
that upstream release.

## Shared Go metadata

The cc-skills-golang instructions and supporting files are preserved. Their
frontmatter omits the upstream user-invocable and paths extensions and nested
metadata.openclaw block: the foreman's Google ADK parser rejects those fields.
Keep supported author, version, license, compatibility, and allowed-tools metadata.
The skill packages retain metadata compatible with that runtime.

## Skillsaw collection

The Skillsaw skills and rules are from [ember-workbench/skillsaw](https://github.com/ember-workbench/skillsaw/tree/5d857f89c1a602420ac7589d7005a5bba42748fb)
release `v0.25.0`. They include the upstream MIT license in each package.

The package names use the `skillsaw-` prefix to avoid conflicts with other skills.
The skill instructions identify the prefix and the shared `skillsaw-rules` package.
The frontmatter omits the upstream `argument-hint` field for runtime compatibility.
The bug report package includes the tracker reference from the ticket skill.
The shared rules package contains the upstream rules and the matching CLI version.
