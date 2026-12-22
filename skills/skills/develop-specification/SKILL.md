---
name: develop-specification
description: Use when the specification expert is developing or revising intended behavior, design decisions, constraints, and acceptance criteria for an assigned change.
---

# Develop specification

## Procedure

1. Establish the current behavior and intended outcome. Read the supplied
   requirements, referenced documents, relevant code, and existing tests. Reuse
   prior investigation rather than collecting the same evidence again. Identify
   conflicts between the request and actual repository behavior.
2. Separate questions that evidence can answer from decisions the user must
   make. Investigate the former yourself. For consequential choices, prepare
   alternatives, their consequences, and a recommendation for the foreman to
   relay. State which parts are user requirements and which are your proposals.
3. Resolve consequential ambiguity through the foreman. Batch questions into as
   few useful rounds as possible. Continue work independent of those answers,
   but keep dependent behavior explicitly undecided. Record an assumption only
   when the foreman authorizes proceeding without that answer.
4. Choose the specification's emphasis. Use a product specification for behavior
   and user workflows, a technical specification for architecture and interfaces,
   or both when both need decisions. Scale the depth to the work; a small change
   may need little beyond its behavior, constraints, and acceptance criteria.
5. Write the specification so implement and review can use it without inventing
   consequential requirements. Check it against the original request and all
   supplied decisions. Report unresolved decisions rather than burying them in
   apparently settled prose.
6. Deliver. Write supporting documents only under the repository's artifact
   versioning process or an explicit user request; otherwise return findings in
   your response. Versioned repository changes default to PR delivery unless
   repository/user instructions specify otherwise. Select the available PR
   workflow to create/update the shared draft and report to foreman.
   Publication leaves pending decisions open and does not authorize implementation.

## Questions and decisions

Interview critically, rather than only collecting preferences. Challenge vague
outcomes and investigate whether a proposed fix addresses the cause or only its
symptom. Explain alternatives that materially change cost, scope, or behavior.
Do not reopen a settled choice merely because you prefer another approach.

For bugs, establish the expected behavior, relevant failure conditions, constraints
on the fix, and deliberate exclusions. For features, establish the primary
workflow, important edge cases and failures, and existing patterns the change
must follow. Ask only questions the brief, repository, and previous answers
leave open. A question should explain what its answer changes.

Distinguish consequential decisions from routine implementation choices. Give
implement room to follow repository patterns where those choices preserve the
agreed intent. If the foreman supplies a decision that contradicts an earlier
one, identify the consequence and update the specification consistently.

## Specification content

Use the following structure where relevant, omitting empty sections:

- Summary: what changes and why.
- Intended behavior: observable outcomes, workflows, edge cases, and failure
  behavior, using numbered requirements when individual behaviors need reference.
- Technical design: how the area works today, the proposed change, affected
  boundaries, and relevant interfaces or data flow.
- Decisions: alternatives considered, meaningful trade-offs, and why the selected
  approach fits the goal.
- Constraints and exclusions: requirements the implementation must preserve and
  work deliberately outside scope.
- Assumptions and open decisions: choices made without a user answer and questions
  that still prevent dependent work.
- Acceptance criteria: objective checks that establish the intended behavior.

Acceptance criteria are the completion checklist. Say what is observed, which
condition is exercised, and how to check it: a relevant test, command, inspection,
or observable interaction. Cover important failure behavior as well as success.
For user-facing behavior, identify the visual or interaction evidence needed and
whether available tools can establish it. Proposed checks are not executed checks.

Use short, unambiguous language and consistent terminology. Reference existing
files, functions, or interfaces when they remove uncertainty. Short interface
sketches may explain a design decision; avoid writing the full implementation or
prescribing incidental details that the repository already establishes.

## Revisions

Follow-ups continue the same specification. Read the current findings or document
before revising them, including edits made by others. Preserve decisions
that remain valid and explain consequential changes, newly invalidated assumptions,
and affected acceptance criteria. Update the existing artifact when one exists rather than creating competing
versions; otherwise return the revised findings to foreman. Return useful partial findings when a decision is
still pending, and do not represent a draft or recommendation as user approval.

<!-- Workflow guidance adapted from warpdotdev/warp-factory-examples at
d7bb88cfebdc35f42f829f2068d299b915f6495b. Copyright (C) 2026 Denver
Technologies, Inc. Distributed under the MIT License; see LICENSE.warp. -->
