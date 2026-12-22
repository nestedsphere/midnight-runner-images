# Agent instructions

## Skill packages

- Give each skill a directory under `skills/` with a matching `name` in `SKILL.md`.
- Keep supporting files and applicable licenses with their skill.
- Preserve upstream attribution. Update [SOURCES.md](SOURCES.md) when you add or update a vendored skill.
- Keep skill packages independent of Agent selection. Agent configuration selects skills by name and image path.
- Keep credentials and private deployment information out of skill content and examples.

## Verification

Build the image from the repository root after a change to package contents or build configuration.

```sh
docker build -t midnight-runner-skills:local skills
```

Check that each skill has its expected `SKILL.md` and supporting files. Check links and commands in changed documentation.
