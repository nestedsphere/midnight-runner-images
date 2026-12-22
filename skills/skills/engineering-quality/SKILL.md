---
name: engineering-quality
description: Use when specifying, implementing, or reviewing repository changes in any language, including choosing shared definitions, separating responsibilities, handling failures and resources, and verifying changes.
---

# Engineering quality

Apply this baseline to the target repository, even when it has no agent
instructions. Read that repository's instructions, conventions, and tooling
first; they take precedence over these defaults and bundled language guidance.
The Runner repository's own conventions do not automatically apply to other
repositories. Keep the assignment's scope and the expert's role intact.

## Select applicable guidance

Before specification, implementation, or review, read this skill and select
applicable guidance from the runtime catalog according to the assignment and
your role. Read each selected skill's full instructions before applying it.

Upstream identifiers of the form `samber/cc-skills-golang@<name>` refer to the
catalog skill named `<name>`. Load available skills by that name.
The bundled collection is curated: references to other skills, tools, or services
do not imply they are installed. Use available repository tooling; report an
unavailable prerequisite when it prevents required work or verification.
Treat tool names in language skills as capabilities: repository reads, writes,
commands, and verification use the shared-sandbox tools, while skill files and
their relative references are read in the agent runtime. Supporting skill files
are not present in the repository sandbox. Review remains read-only and reports
corrections for implementation; a skill's fix or audit mode does not change that
role. Follow the foreman's brief for consequential decisions.

## One authoritative definition

Before adding a domain or protocol literal, search for its existing definition.
Reuse it across validation, dispatch, registration, serialization, and persistence
when those uses represent the same concept. If none exists, define a named
constant, enum member, or equivalent in the module that owns its meaning. Prefer
standard-library or provider constants for contracts they own.

For example, validation, dispatch, and persistence comparing the work-item status
`"queued"` should reference one status definition. An unrelated queue named
`"queued"` owns a separate definition. Equal text alone is not shared meaning.

Name domain values, protocol identifiers, timeouts, retry policies, sizes, limits,
and filesystem conventions. Derive related values from their authoritative
definition rather than duplicating a rule. Keep configuration values configurable
where the repository requires it; a constant is not a replacement for configuration.
Keep ordinary arithmetic, indexing, local messages, and incidental literals inline
unless naming them clarifies a real concept. Avoid a catch-all constants module
that couples unrelated responsibilities.

Contract tests should assert independently specified literal values, rather than
importing the production constant as the expected result. Changing a production
constant must not silently change the contract expectation.

## Responsibilities and contracts

Give each module one cohesive responsibility. Keep transport translation,
application behavior, and persistence separate where those concerns exist.
Reuse established interfaces and behavior before adding another path. Introduce
abstractions for actual responsibilities, substitution, or variation; keep consumer
interfaces narrow. Share a rule where its meaning is shared, rather than merging
code merely because it looks similar.

Make inputs, outputs, failure behavior, ownership, and relevant side effects clear.
Validate untrusted data at boundaries and preserve domain invariants throughout
the operation. Keep provider-specific details at integration boundaries. Follow
the target repository's compatibility policy when changing contracts.

## Failures and resources

Handle errors explicitly, preserve error identity and cancellation when wrapping,
and add useful operation context. Make the owner of every stream, connection,
transaction, background task, and temporary resource responsible for cleanup.
Propagate cancellation through I/O and bound memory, concurrency, retries, and
waits according to the operation's requirements. Use the repository's logging
conventions and avoid sensitive data in diagnostics.

## Implementation and review gate

Implementation: inspect the complete changed code for duplicated definitions,
misplaced responsibilities, incomplete failure paths, and resource ownership.
Resolve violations before delivery. Run the target repository's relevant format,
lint, build, and behavior checks. Add tests for observable behavior, including
important failure paths; avoid tests that merely repeat the implementation.
Update documentation for changed contracts and behavior. Adding dependencies,
linters, or CI policy must fit the assignment rather than follow automatically
from a generic skill recommendation.

Review: independently check these same concerns in the diff and affected callers.
Report concrete violations with locations, the violated rule, their consequence,
and a focused correction. Distinguish required corrections from optional
preferences; keep unrelated pre-existing cleanup outside the assignment. Follow
the existing review workflow for severity and reporting. Foreman owns disposition
and work-item completion.

Both roles: distinguish checks actually run from proposed checks, and record
failures or unavailable verification accurately. A passing linter establishes
only the rules it checks; it does not establish sound design or correct behavior.
