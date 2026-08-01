# OpenSpec Blueprint — Bootstrap Instructions

## Purpose

This blueprint recreates the canonical OpenSpec project scaffolding. When an AI agent reads this file, it SHALL create every directory and file listed below — producing a ready-to-use OpenSpec structure in the current working directory.

## How to Use

1. Copy this file (`openspec-blueprint.md`) into the root of the target directory.
2. Tell the agent: *"Read `openspec-blueprint.md` and execute it to bootstrap the OpenSpec structure."*
3. The agent creates all files verbatim as defined below.

## Directory Structure to Create

```
./
├── AGENTS.md
├── README.md
├── .gitignore
├── .opencode/
│   ├── .gitignore
│   ├── package.json
│   ├── package-lock.json        # Created by npm install
│   └── agents/
│       ├── .gitkeep
│       └── openspec-agent.md
├── adr/
│   ├── .gitkeep
│   └── AGENTS.md
└── openspec/
    ├── AGENTS.md
    ├── specs/
    │   ├── archive-safety/
    │   │   └── spec.md
    │   ├── service-capability-template/
    │   │   └── spec.md
    │   └── spec-format/
    │       └── spec.md
    └── changes/
        ├── .gitkeep
        ├── AGENTS.md
        └── archive/
            └── .gitkeep
```

## Execution Order

1. Create directory tree
2. Write root files (AGENTS.md, README.md, .gitignore)
3. Write `.opencode/` config files
4. Write `adr/` files
5. Write `openspec/` methodology + specs + changes
6. Run `npm install` in `.opencode/` to generate `package-lock.json`
7. Verify structure matches the tree above

---

# File Manifests

Create each file with the content below. Preserve exact whitespace, indentation, and line endings.

---

## File 1: `AGENTS.md`

```markdown
# AGENTS.md — {{ProjectName}}

This file is the primary instruction surface for agents contributing to this project. It is injected into context on every interaction.

## Project Identity

{{ProjectName}} is a reusable, domain-agnostic foundation for spec-driven development using the OpenSpec methodology.

## Intent Classification

Before acting on any user request, classify the intent into one of three categories:

| Intent    | Signals                                                                                                          | Action                                                       |
| --------- | ---------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| **Planning**  | "create a change plan", "propose", "formalize", "spec this out", adding/modifying agents or project capabilities | Delegate to `@openspec-agent`                                  |
| **Execution** | "run @<agent>", "generate docs", "analyze", "build", direct tasks with concrete inputs/outputs                   | Execute directly (or delegate to the named agent)     |
| **Ambiguous** | Unclear whether planning or execution                                                                            | Ask: "Is this planning (OpenSpec) or execution (do it now)?" |

**Critical rule**: Domain/execution agents are NOT OpenSpec agents. They execute their defined tasks directly. They SHALL NOT create OpenSpec change proposals. If planning is needed, let the main agent delegate to `@openspec-agent`.

## Agent Routing

When the intent is planning, the main agent SHALL delegate to `@openspec-agent`. When the intent is execution, the main agent SHALL delegate to the named agent or execute the task directly.

### Planning agents

| Agent          | Purpose                                                 |
| -------------- | ------------------------------------------------------- |
| `openspec-agent` | Formalize plans using the OpenSpec methodology |

### Domain agents

| Agent | Purpose |
| ----- | ------- |
| *(add project-specific agents here)* | *(description)* |

Domain agents are project-specific. Add agent definitions to `.opencode/agents/` and register them in this table.

## Directory Write Rules

| Context                    | Allowed writes                                                                 |
| -------------------------- | ------------------------------------------------------------------------------ |
| Planning (`@openspec-agent`) | `openspec/changes/<change-id>/` ONLY (Phase 1), then approved dirs (Phase 2)     |
| Execution (domain agents)  | Agent-defined output directories only                                          |
| Execution (main agent)     | Any file (respect `.gitignore`)                                                  |

## Directory Map

```
├── AGENTS.md              # This file — intent routing and agent registry
├── README.md              # Project overview and setup
├── .gitignore
│
├── .opencode/             # Agent configuration directory
│   └── agents/            # Agent definitions for all agents
│
├── adr/                   # Architecture Decision Records
│   └── AGENTS.md          # ADR conventions and template
│
└── openspec/
    ├── AGENTS.md          # Complete OpenSpec methodology (loaded by openspec-agent only)
    ├── specs/             # Canonical capability specifications
    └── changes/           # Active and archived change proposals
```

## Key Rules

1. **Classify intent first** — Planning or execution? Route accordingly.
2. **Domain agents are NOT OpenSpec agents** — They never create change proposals.
3. **OpenSpec is for project capabilities, not for data or document tasks.**
4. **Read `openspec/specs/` before proposing changes** to existing capabilities.
5. **OpenSpec methodology** — The full lifecycle, format rules, and archive safety are documented in `openspec/AGENTS.md` and are loaded only by `@openspec-agent`.
```

> Replace `{{ProjectName}}` with the actual project name (e.g., `my-analytics-project`).

---

## File 2: `README.md`

```markdown
# {{ProjectName}}

Reusable, domain-agnostic foundation for spec-driven development using the OpenSpec methodology.

## Source of Truth

- Root routing rules: `AGENTS.md`
- OpenSpec methodology authority: `openspec/AGENTS.md`
- Living requirements library: `openspec/specs/`
- Format contract: `openspec/specs/spec-format/spec.md`
- Agent definitions: `.opencode/agents/`

## Template Structure

```text
{{ProjectName}}/
├── AGENTS.md              # Agent mandate — injected on every interaction
├── README.md              # This file — project overview
├── .gitignore
├── .opencode/             # Agent configuration directory
│   ├── .gitignore
│   ├── agents/
│   │   ├── .gitkeep
│   │   └── openspec-agent.md  # Planning subagent definition
│   ├── package.json       # Plugin dependency declaration
│   └── package-lock.json
├── adr/
│   ├── .gitkeep
│   └── AGENTS.md          # ADR conventions
└── openspec/
    ├── AGENTS.md          # Complete methodology authority
    ├── specs/
    │   ├── spec-format/
    │   │   └── spec.md            # Format guardrail all specs must follow
    │   ├── service-capability-template/
    │   │   └── spec.md            # Template contract for service/operation capability specs
    │   └── archive-safety/
    │       └── spec.md            # Archive merge safety behavioral contract
    └── changes/
        ├── AGENTS.md       # Agent instructions for generating change proposals
        ├── .gitkeep
        └── archive/
            └── .gitkeep
```

## OpenSpec Model Used in This Template

1. Canonical specs live at `openspec/specs/<capability>/spec.md`.
2. New work starts as a change proposal at `openspec/changes/<change-id>/`.
3. Change proposals include `proposal.md`, `design.md`, `tasks.md`, and delta specs under `specs/<capability>/spec.md`.
4. Delta specs use only:
   - `## ADDED Requirements`
   - `## MODIFIED Requirements`
   - `## REMOVED Requirements`
5. After apply and verification, deltas are merged into canonical specs, then archived at `openspec/changes/archive/<YYYY-MM-DD-slug>/`.

## Spec Writing Rules

All canonical specs and deltas must follow `spec-format`:

- Use `SHALL` for mandatory behavior and `SHOULD` for recommendations.
- Every requirement has at least one `#### Scenario:` block.
- Scenario clauses use bullet format: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`.
- Canonical specs include `## Purpose`, `## Requirements`, `## Boundaries`, and `## Related Code`.

## How to Use This Template

1. Copy this repository as a starting point.
2. Keep `openspec/specs/spec-format/spec.md` as your cross-cutting format guardrail.
3. Create your domain capability specs using the section structure defined in `openspec/specs/service-capability-template/spec.md` (Input Contract, Output Contract, Failure Behavior, Quality Acceptance Criteria, Cross-Capability Dependency).
4. Add domain agent definitions to `.opencode/agents/` and register them in the domain agents table in `AGENTS.md`.
5. Invoke `@openspec-agent` — it reads `openspec/changes/AGENTS.md` and generates a new change directory under `openspec/changes/<change-id>/` with proposal, design, tasks, and delta specs.
6. Merge deltas carefully into `openspec/specs/`, then move completed changes into `openspec/changes/archive/`.

## Notes

- All methodology guidance is centralized in `openspec/AGENTS.md`.
```

> Replace `{{ProjectName}}` with the actual project name.

---

## File 3: `.gitignore`

```
.DS_Store
node_modules/
*.log
.env
```

---

## File 4: `.opencode/.gitignore`

```
node_modules
package.json
package-lock.json
bun.lock
.gitignore
```

---

## File 5: `.opencode/package.json`

```json
{
  "dependencies": {
    "@opencode-ai/plugin": "1.4.10"
  }
}
```

After writing this file, run `npm install` inside `.opencode/` to generate `package-lock.json`.

---

## File 6: `.opencode/agents/.gitkeep`

Create an empty file.

---

## File 7: `.opencode/agents/openspec-agent.md`

```markdown
---
description: Formalizes plans using the OpenSpec methodology
mode: subagent
---
# openspec-agent

## Purpose

Formalizes planning using the OpenSpec methodology. Creates change proposals, spec deltas, and manages the archive lifecycle for project capabilities.

## Inputs

- User intent described by the main agent or the user directly
- Existing specs in `openspec/specs/`
- The complete methodology in `openspec/AGENTS.md`

## Outputs

All outputs SHALL follow the OpenSpec lifecycle defined in `openspec/AGENTS.md`:

- `openspec/changes/<change-id>/` — Phase 1 proposal artifacts (`proposal.md`, `design.md`, `tasks.md`, delta specs)
- `openspec/specs/<capability>/spec.md` — Phase 2 canonical specs (after user approval)
- `openspec/changes/archive/<date-slug>/` — Phase 3 archived changes

## Behavior

1. Read `openspec/AGENTS.md` for the complete methodology (canonical/delta formats, lifecycle, archive safety) and `openspec/changes/AGENTS.md` for change proposal templates.
2. Read existing specs in `openspec/specs/` to understand current capabilities before proposing changes.
3. Generate change proposals using the formats defined in `openspec/specs/spec-format/` and `openspec/specs/service-capability-template/`.
4. Present proposals for user approval before proceeding to implementation.
5. Archive completed changes with the safety protocol defined in `openspec/specs/archive-safety/`.

## Boundaries

In scope:
- Creating OpenSpec change proposals with proposal.md, design.md, tasks.md, and delta specs
- Implementing approved proposals (Phase 2)
- Archiving completed changes (Phase 3)

Out of scope:
- Domain-specific execution tasks (docs generation, DWH modeling, data analysis)
- Writing code outside the approved change scope
- Modifying OpenSpec methodology files (`openspec/AGENTS.md`, `openspec/specs/spec-format/`, `openspec/specs/archive-safety/`) without explicit approval
```

---

## File 8: `adr/.gitkeep`

Create an empty file.

---

## File 9: `adr/AGENTS.md`

```markdown
# AGENTS.md — Architecture Decision Records

## Purpose

Define conventions for Architecture Decision Records (ADRs) in this repository.

## Naming Convention

```
adr/{NN}-{agent-name}/ADR-{NNN}-{slug}.md
```

- `{NN}`: zero-padded folder order (e.g. `01`, `02`) reflecting the agent subfolder creation order
- `{agent-name}`: the name of the agent that created the ADR, matching its `.opencode/agents/` filename (e.g. `my-agent`)
- `{NNN}`: zero-padded sequential number (e.g. `001`, `012`) scoped globally across all ADRs in the `adr/` directory, including agent subfolders. Each new ADR uses the next available number after the highest existing number across all subfolders.
- `{slug}`: lowercase kebab-case description (e.g. `adopt-postgres-for-persistence`)

## Template

Every ADR SHALL include the following sections:

```markdown
# ADR-{NNN}: {Title}

## Status
<!-- draft | proposed | accepted | deprecated | superseded -->

## Context
<!-- What problem are we solving? What constraints exist? -->

## Decision
<!-- What did we decide? Be specific. -->

## Consequences
<!-- What becomes easier? What becomes harder? What are the risks? -->
```

## Lifecycle

1. **Draft** — Initial write-up, not yet proposed to the team.
2. **Proposed** — Shared for review and feedback.
3. **Accepted** — Approved and considered binding.
4. **Deprecated** — No longer applicable (superseded or obsolete).
5. **Superseded** — Replaced by a newer ADR. Reference the replacement.

When superseding, add the replacement reference to the deprecated ADR's `## Status` line:

```markdown
## Status
Superseded by [ADR-{NNN}](ADR-{NNN}-{slug}.md)
```

## Related

- `openspec/AGENTS.md` — Full methodology (canonical/delta formats, lifecycle, archive safety)
```

---

## File 10: `openspec/AGENTS.md`

```markdown
# AGENTS.md — OpenSpec Methodology

This file is the methodology authority for everything under `openspec/`. It is the single source of truth for canonical specs, delta specs, change proposals, and archive flow.

## Purpose

- Define OpenSpec conventions for spec-driven development.
- Keep the methodology generic so this repository can be reused for any domain.

## Core Principles

1. **Specs are the living source of truth** — `openspec/specs/` holds durable behavioral guarantees that evolve as changes are applied and archived.
2. **Specs = WHAT, Implementation = HOW** — Spec files describe WHAT behavior is required. Implementation files (agents, skills, source code) describe HOW behavior is achieved. Neither replaces the other.
3. **One spec per capability** — Each capability has exactly one `spec.md` in `openspec/specs/<capability>/`.
4. **Changes produce deltas** — Change proposals contain only the changes (ADDED/MODIFIED/REMOVED requirements), not the full spec.
5. **Archive merges deltas** — When archiving a completed change, deltas are merged into the living spec library. The archive preserves the full change history.
6. **Specs are long-lived** — They describe durable behavioral guardrails, not implementation timelines.
7. **Specs are requirements** — Written in SHALL / GIVEN-WHEN-THEN style.
8. **Specs live with code** — They stay in the repo as living documentation.

## Directory Structure

```
openspec/
├── AGENTS.md          # This file — methodology authority
├── specs/             # Canonical capability specifications
│   ├── spec-format/
│   ├── service-capability-template/
│   └── archive-safety/
└── changes/           # Active change proposals
    ├── AGENTS.md       # Agent instructions for generating change proposals
    ├── .gitkeep
    └── archive/       # Completed and merged changes
        └── .gitkeep
```

## Canonical Spec Format

Every spec in `openspec/specs/<capability>/spec.md` must include:

```markdown
# <capability> Specification

## Purpose
One sentence describing what capability this spec governs.

## Requirements

### Requirement: <requirement-name>
The system SHALL <behavior>.

#### Scenario: <scenario-name>
- GIVEN <precondition>
- WHEN <action>
- THEN <outcome>
- AND <additional outcome>

## Boundaries

### In scope
- ...

### Out of scope
- ...

## Related Code
- Path to relevant implementation files
```

### Requirement Rules

- Use `SHALL` for mandatory behavior.
- Use `SHOULD` for recommended behavior.
- Avoid ambiguous language (no "appropriate" or "reasonable").
- Every requirement MUST include at least one `#### Scenario:` block.
- Scenario clauses MUST use bullet form: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`.
- Cover both happy path and error cases.

### Boundaries

- State what this spec does NOT cover.
- Define upper limits where applicable.
- Note intentional omissions.

### Related Code

- Link to implementation files, configuration files, or related specs.
- Keep paths relative to the project root.

## Delta Spec Format

Change proposals produce delta specs. A delta spec contains only the changes — not the full spec. Use three first-class sections:

```markdown
# Spec Deltas for <capability>

## ADDED Requirements

### Requirement: <New Requirement Title>
The system SHALL <behavior>.

#### Scenario: <scenario-name>
- GIVEN ...
- WHEN ...
- THEN ...
- AND ...

## MODIFIED Requirements

### Requirement: <Modified Requirement Title>
The system SHALL <updated behavior>.

#### Scenario: <scenario-name>
- GIVEN ...
- WHEN ...
- THEN ...
- AND ...

> **Replaces**: The previous requirement text being modified. Include the full original `### Requirement:` header and all scenario text for exact matching during archive merge.

## REMOVED Requirements

### Requirement: <Deprecated Requirement Title>
> **Reason**: <Description of why this is being removed and what replaces it.>

**Original requirement text** (for exact matching during archive merge):
<Full original `### Requirement:` header, description, and all `#### Scenario:` blocks>
```

### Delta Rules

- **ADDED**: Include full requirement and at least one scenario.
- **MODIFIED**: Include updated requirement and a `Replaces` block with full original requirement text for exact matching.
- **REMOVED**: Include reason and full original requirement text for exact matching.
- Omit empty sections.
- If a capability has NO changes, do not create a specs/ subfolder for it.

## Change Lifecycle

### Proposing a Change

1. Read `openspec/changes/AGENTS.md` and generate the change proposal from its templates.
2. Create `openspec/changes/<change-id>/` with `proposal.md`, `design.md`, `tasks.md`, and delta specs under `specs/<capability>/spec.md`.

### Applying a Change

1. Execute `tasks.md` in order and verify each step.

### Archiving a Change

1. **Pre-merge snapshot**: `git tag openspec-archive-safety`
2. **List affected specs**: `ls openspec/changes/<change-id>/specs/*/spec.md`
3. **For new capabilities** (no existing spec in `openspec/specs/<capability>/`):
    a. For service/operation capabilities, start from the section structure defined in `openspec/specs/service-capability-template/spec.md` (Input Contract, Output Contract, Failure Behavior, Quality Acceptance Criteria, Cross-Capability Dependency). For all other capabilities, use the canonical format from `openspec/AGENTS.md#canonical-spec-format`.
   b. Create `openspec/specs/<capability>/spec.md`.
   c. Populate `## Requirements` from the `## ADDED Requirements` in the delta spec.
   d. Skip to step 5 (no merge needed for new specs).
4. **For existing capabilities, merge each spec delta**:
   - **ADDED**: Append new requirements to `## Requirements` before `## Boundaries`, in the order they appear in the delta spec.
   - **MODIFIED**: Find the exact original requirement text, replace with the new text.
   - **REMOVED**: Find and remove the exact original requirement text.
   - Confirm byte-exact match before any modification or removal.
5. **Post-merge diff review**: `git diff openspec/specs/` — present to user.
6. **Approval gate**: Do not proceed without explicit approval.
7. **Complete archive**: `cp -r openspec/changes/<change-id> openspec/changes/archive/<YYYY-MM-DD-slug>/ && rm -rf openspec/changes/<change-id>/ && git tag -d openspec-archive-safety`
8. **Recovery on failure**: `git checkout openspec-archive-safety -- openspec/specs/ && git tag -d openspec-archive-safety` to restore pre-merge state.

## Naming Conventions

- **Capability folder**: lowercase kebab-case (`customer-onboarding`, `auth-service`).
- **Change folder**: lowercase kebab-case with verb prefix (`add-id-mismatch-review`, `refactor-auth-flow`).
- **Spec filename**: always `spec.md`.
- **Archive folder**: `YYYY-MM-DD-slug` format (`2026-06-29-add-id-validation`).

## Scope Boundaries

In scope for this methodology file:

- OpenSpec file structure and lifecycle.
- Canonical and delta spec format requirements.
- Change archive safety requirements.

Out of scope for this methodology file:

- Domain-specific business requirements.
- Implementation code patterns.
- Team process outside OpenSpec artifacts.

## Related Code

- `openspec/specs/spec-format/spec.md`
- `openspec/specs/service-capability-template/spec.md`
- `openspec/specs/archive-safety/spec.md`
```

---

## File 11: `openspec/specs/spec-format/spec.md`

```markdown
# spec-format Specification

## Purpose
Define mandatory structure and language rules for canonical specs and delta specs.

## Requirements

### Requirement: Canonical Section Structure
The system SHALL require every canonical spec to include Purpose, Requirements, Boundaries, and Related Code sections.

#### Scenario: Validating canonical spec shape
- GIVEN a canonical spec exists at `openspec/specs/<capability>/spec.md`
- WHEN the spec is reviewed
- THEN it SHALL contain `## Purpose`
- AND it SHALL contain `## Requirements`
- AND it SHALL contain `## Boundaries`
- AND it SHALL contain `## Related Code`

#### Scenario: Missing required section
- GIVEN a canonical spec is missing a required section (`## Purpose`, `## Requirements`, `## Boundaries`, or `## Related Code`)
- WHEN the spec is reviewed for format compliance
- THEN the spec SHALL be flagged as non-conformant
- AND the missing section name SHALL be reported

### Requirement: Scenario-Wrapped Requirement Format
The system SHALL require each requirement to include at least one scenario block with bullet-point GIVEN/WHEN/THEN clauses.

#### Scenario: Writing requirement scenarios
- GIVEN a requirement is authored in canonical or delta form
- WHEN scenario behavior is documented
- THEN the requirement SHALL include at least one `#### Scenario:` block
- AND each scenario SHALL include `- GIVEN`, `- WHEN`, and `- THEN` clauses
- AND additional outcomes SHALL use `- AND` clauses

### Requirement: SHALL and SHOULD Language
The system SHALL use SHALL for mandatory behavior and SHOULD for recommendations.

#### Scenario: Writing mandatory and recommended rules
- GIVEN a behavior is mandatory
- WHEN requirement language is written
- THEN the text SHALL use SHALL language
- AND ambiguous wording SHALL be avoided
- AND recommended guidance SHOULD use SHOULD language

### Requirement: Delta Section Names
The system SHALL use only ADDED Requirements, MODIFIED Requirements, and REMOVED Requirements for delta sections.

#### Scenario: Writing delta sections
- GIVEN a change proposal delta spec is created
- WHEN sections are authored
- THEN new behavior SHALL appear under `## ADDED Requirements`
- AND changed behavior SHALL appear under `## MODIFIED Requirements`
- AND removed behavior SHALL appear under `## REMOVED Requirements`
- AND non-standard section markers SHALL NOT be used

#### Scenario: Non-standard section marker
- GIVEN a delta spec uses a non-standard section marker (e.g. `## UPDATED Requirements`)
- WHEN the delta is validated
- THEN the delta SHALL be flagged as non-conformant
- AND a message SHALL identify the unrecognized section

### Requirement: Exact-Match Safety for Modified and Removed Deltas
The system SHALL require full original requirement text for modified and removed deltas.

#### Scenario: Preparing a modified requirement
- GIVEN an existing requirement is changed
- WHEN a delta is written under `## MODIFIED Requirements`
- THEN the updated requirement SHALL be included with scenarios
- AND a `Replaces` block SHALL include the full original requirement text for exact matching

#### Scenario: Preparing a removed requirement
- GIVEN an existing requirement is removed
- WHEN a delta is written under `## REMOVED Requirements`
- THEN the delta SHALL include a reason for removal
- AND it SHALL include the full original requirement text for exact matching

#### Scenario: Missing Replaces block in modified delta
- GIVEN a delta includes a requirement under `## MODIFIED Requirements`
- WHEN the delta is validated
- THEN a `> **Replaces**:` block with the full original requirement text SHALL be present
- AND a missing `Replaces` block SHALL halt the merge

### Requirement: WHAT vs HOW Separation
The system SHALL use spec files (`openspec/specs/`) to define WHAT behavior is required and SHALL NOT include implementation details (HOW) in spec files.

#### Scenario: Spec limits to behavioral contracts
- GIVEN a spec file at `openspec/specs/<capability>/spec.md`
- WHEN content is written
- THEN the spec SHALL describe externally observable behavior
- AND it SHALL NOT include implementation language, tooling, or workflow steps
- AND implementation files (agents, skills, source code) SHALL describe HOW behavior is achieved

#### Scenario: Implementation detail in spec
- GIVEN a spec contains implementation details (tool names, file formats, workflow steps)
- WHEN the spec is reviewed for format compliance
- THEN those details SHALL be extracted to the `## Related Code` section as file references
- AND the requirement text SHALL be rewritten to describe only behavioral outcomes

## Boundaries

### In scope
- Canonical spec section structure.
- Scenario formatting and requirement language rules.
- Delta section naming and exact-match safety rules.

### Out of scope
- Domain-specific capability behavior.
- Implementation workflow beyond spec authoring and merging.

## Related Code
- `openspec/AGENTS.md` — Full methodology (canonical/delta formats, lifecycle, archive safety)
- `openspec/specs/service-capability-template/spec.md` — Spec template for service/operation capabilities
- `openspec/changes/` — Change proposals and archive
```

---

## File 12: `openspec/specs/service-capability-template/spec.md`

```markdown
# service-capability-template Specification

## Purpose

Define the mandatory behavioral contract patterns for service and operation capabilities (APIs, ETL pipelines, feature modules); for non-service capabilities (format specs, naming conventions, governance policies, lifecycle rules), use the canonical format directly from `openspec/AGENTS.md`.

## Requirements

### Requirement: Capability Input Contract

The system SHALL define required inputs for the capability before execution begins.

#### Scenario: Valid input declaration

- GIVEN a capability is documented
- WHEN inputs are described
- THEN required inputs SHALL be explicitly listed
- AND missing required inputs SHALL be treated as a precondition failure

#### Scenario: Precondition failure on missing input
- GIVEN a required input is not provided
- WHEN capability execution is attempted
- THEN the capability SHALL halt before any side effects are applied
- AND a failure reason SHALL identify the missing input by name

#### Scenario: Optional input handling

- GIVEN a capability accepts optional inputs
- WHEN an optional input is not provided
- THEN the capability SHALL use a documented default value
- AND the default behavior SHALL be explicitly stated in the spec

### Requirement: Capability Output Contract

The system SHALL define expected outputs and output quality criteria for the capability.

#### Scenario: Valid output declaration

- GIVEN a capability is documented
- WHEN outputs are described
- THEN output artifacts SHALL be explicitly listed
- AND output acceptance criteria SHALL be testable

#### Scenario: Output validation

- GIVEN a capability produces outputs
- WHEN outputs are validated against acceptance criteria
- THEN outputs not meeting criteria SHALL trigger a failure
- AND the failure SHALL identify which criterion was not met

### Requirement: Failure Behavior

The system SHALL define behavior for validation or execution failures.

#### Scenario: Handling failed input validation

- GIVEN input validation fails
- WHEN capability execution is attempted
- THEN execution SHALL stop before side effects are applied
- AND a failure reason SHALL be recorded

#### Scenario: Handling partial execution failure

- GIVEN execution fails after partial completion
- WHEN the failure is detected
- THEN previously persisted state SHALL remain consistent
- AND the failure SHALL be surfaced with context about what completed and what did not

### Requirement: Quality Acceptance Criteria

The system SHALL define measurable quality thresholds that the capability must meet.

#### Scenario: Defining quality thresholds

- GIVEN a capability produces outputs
- WHEN quality criteria are documented
- THEN each criterion SHALL be measurable (numeric threshold, boolean condition, or enumerated pass/fail)
- AND criteria SHALL cover correctness, completeness, and consistency

#### Scenario: Failing quality thresholds

- GIVEN outputs fail to meet a quality threshold
- WHEN the threshold violation is detected
- THEN the capability SHALL report the violation with the measured value and expected threshold
- AND the violation SHALL block downstream consumption until resolved

### Requirement: Cross-Capability Dependency

The system SHALL declare dependencies on other capabilities and define behavior when those dependencies change.

#### Scenario: Declaring upstream dependency

- GIVEN a capability depends on another capability's outputs
- WHEN the dependency is documented
- THEN the spec SHALL reference the upstream capability in `## Related Code`
- AND the spec SHALL define what input contract the dependency must satisfy

#### Scenario: Upstream contract change

- GIVEN an upstream capability's output contract changes
- WHEN the change is proposed in a delta spec
- THEN the dependent capability SHALL be listed as an affected spec
- AND a compatibility assessment SHALL be included in the change's `design.md`

## Boundaries

### In scope

- Pattern for documenting service/operation capability behavior: input contracts, output contracts, failure handling, quality criteria, and dependency management.

### Out of scope

- Non-service capabilities (format specs, naming conventions, governance policies, lifecycle rules).
- Any specific business domain logic.
- Any specific tooling or implementation details.

## Related Code

- `openspec/AGENTS.md` — Full methodology (canonical/delta formats, lifecycle, archive safety) and fallback canonical format for non-service specs
- `openspec/specs/spec-format/spec.md` — Format contract this spec must follow
```

---

## File 13: `openspec/specs/archive-safety/spec.md`

```markdown
# archive-safety Specification

## Purpose
Define mandatory behavioral contracts for the archive merge process: pre-merge snapshot, exact-text matching, post-merge diff review, approval gate, recovery on failure, and snapshot cleanup.

## Requirements

### Requirement: Pre-Merge Snapshot
The system SHALL create a recoverable snapshot of the canonical spec library before applying any delta merge.

#### Scenario: Snapshot created before merge
- GIVEN a completed change proposal is being archived
- WHEN the archiving process begins
- THEN a recoverable snapshot of `openspec/specs/` SHALL be created
- AND the snapshot SHALL be a lightweight tag pointing to the current commit

#### Scenario: Snapshot lifecycle
- GIVEN a snapshot was created for archiving
- WHEN the archive completes successfully or the merge fails
- THEN the snapshot tag SHALL be deleted after restoration or completion
- AND no residual snapshot artifacts SHALL remain

### Requirement: Exact-Text Merge Safety
The system SHALL verify byte-exact match of original requirement text before applying MODIFIED or REMOVED deltas.

#### Scenario: Modified requirement matches original
- GIVEN a MODIFIED delta includes a `Replaces` block with original requirement text
- WHEN the delta is merged into the canonical spec
- THEN the original text SHALL match byte-for-byte before replacement
- AND a mismatch SHALL halt the merge and report the discrepancy

#### Scenario: Removed requirement matches original
- GIVEN a REMOVED delta includes original requirement text
- WHEN the delta is merged into the canonical spec
- THEN the original text SHALL match byte-for-byte before removal
- AND a mismatch SHALL halt the merge and report the discrepancy

#### Scenario: ADDED requirements are exempt from exact-match
- GIVEN an ADDED delta is merged
- WHEN the delta is applied
- THEN no exact-match verification SHALL be required
- AND the new requirement SHALL be appended before the `## Boundaries` section

### Requirement: Post-Merge Diff Review
The system SHALL present a diff of all changes before completing the archive.

#### Scenario: Diff presented for review
- GIVEN all deltas have been merged into canonical specs
- WHEN the merge is validated
- THEN a diff of `openspec/specs/` SHALL be presented for review
- AND only expected changes from the deltas SHALL appear in the diff

#### Scenario: Unexpected changes detected in diff
- GIVEN the post-merge diff contains changes not described in any delta
- WHEN the diff is reviewed
- THEN those unexpected changes SHALL be flagged
- AND the archive SHALL NOT proceed until they are resolved

### Requirement: Approval Gate
The system SHALL require explicit user approval before finalizing the archive.

#### Scenario: Archive requires approval
- GIVEN the post-merge diff has been reviewed
- WHEN the archive is ready to complete
- THEN explicit user approval SHALL be required
- AND the archive SHALL NOT proceed without it

#### Scenario: Approval denied
- GIVEN the user rejects the archive after reviewing the diff
- WHEN the rejection is communicated
- THEN the merge SHALL be rolled back using the pre-merge snapshot
- AND the snapshot SHALL be deleted after recovery

### Requirement: Recovery on Merge Failure
The system SHALL restore canonical specs to their pre-merge state if the merge fails at any step.

#### Scenario: Merge failure triggers recovery
- GIVEN a merge error occurs during archiving
- WHEN the failure is detected
- THEN canonical specs SHALL be restored from the pre-merge snapshot
- AND the snapshot SHALL be deleted after recovery

#### Scenario: Recovery preserves snapshot integrity
- GIVEN a recovery is triggered
- WHEN specs are restored from the snapshot
- THEN the restored files SHALL be byte-identical to their pre-merge state
- AND no partial merge artifacts SHALL remain in `openspec/specs/`

### Requirement: Snapshot Cleanup After Success
The system SHALL remove the pre-merge snapshot after a successful archive.

#### Scenario: Snapshot cleaned up after success
- GIVEN the archive has been approved and completed
- WHEN the change is moved to the archive directory
- THEN the pre-merge snapshot SHALL be deleted
- AND no residual snapshot artifacts SHALL remain

#### Scenario: Cleanup verified after archive
- GIVEN the archive step has completed
- WHEN the system verifies cleanup
- THEN no snapshot tag named `openspec-archive-safety` SHALL exist
- AND the canonical specs SHALL reflect all merged deltas

## Boundaries

### In scope
- Snapshot creation and lifecycle management.
- Exact-text match verification for MODIFIED and REMOVED deltas.
- Post-merge diff review and unexpected change detection.
- Approval gate enforcement and rollback on rejection.
- Recovery from merge failures restoring byte-identical pre-merge state.
- Snapshot cleanup after successful archive.

### Out of scope
- The delta spec format itself (governed by `spec-format`).
- Change proposal creation and task execution.
- Git-specific tooling implementation details.
- Domain-specific spec content validation.

## Related Code
- `openspec/AGENTS.md` — Archive merge safety procedural instructions
- `openspec/specs/spec-format/spec.md` — Delta section format and exact-match safety rules
- `openspec/changes/` — Change proposals and archive directory
```

---

## File 14: `openspec/changes/.gitkeep`

Create an empty file.

---

## File 15: `openspec/changes/AGENTS.md`

```markdown
# AGENTS.md — Change Proposals

This file is the agent instruction surface for creating and managing change proposals in this directory. It is injected into context when working under `openspec/changes/`.

See `openspec/AGENTS.md` for the complete methodology (canonical/delta formats, lifecycle, archive safety). This file defines WHAT to generate for a change proposal; `openspec/AGENTS.md` defines the rules those artifacts must follow.

## Purpose

Every change proposal translates a user's natural-language intent into structured, spec-driven artifacts. You are the agent that performs this translation.

## Change ID Naming

- Lowercase kebab-case with a verb prefix: `add-`, `refactor-`, `remove-`, `fix-`, `update-`
- Examples: `add-login`, `refactor-auth-flow`, `remove-legacy-payment`
- If the user does not provide a name, derive one from the primary action + scope

## File Structure

When creating a change proposal, generate this directory layout:

```
openspec/changes/<change-id>/
├── proposal.md                    # What problem, what solution, what scope
├── design.md                      # How it works, decisions, file changes
├── tasks.md                       # Ordered implementation steps
└── specs/                         # Delta specs (one subdirectory per affected capability)
    └── <capability>/
        └── spec.md                # ADDED / MODIFIED / REMOVED requirements
```

Generate ALL files from the templates below. Never leave a file empty. Never use copy-and-paste — the templates are format guides to populate with concrete content.

## Change Workflow

When a user describes a goal, capability, or change, follow this sequence:

1. **Identify affected specs** — Read `openspec/specs/` to find which capability specs exist and which would be affected by this change.
2. **Generate change ID** — Derive a kebab-case verb-prefixed ID.
3. **Clarify ambiguity (if needed)** — If scope, affected capabilities, or desired behavior is unclear, ask the user. Do this within the "Propose changes" phase, before generating proposal files.
4. **Create the directory** — `openspec/changes/<change-id>/` with all files populated.
5. **Populate proposal.md** — Translate user intent into the problem/solution/scope template.
6. **Populate design.md** — Describe the approach, decisions, and target file structure.
7. **Populate tasks.md** — Break the implementation into ordered, verifiable steps.
8. **Create delta specs** — For each affected capability, create `specs/<capability>/spec.md` with ADDED, MODIFIED, or REMOVED requirements. Follow the delta format in `openspec/AGENTS.md`.

After all files are generated, present the complete change proposal to the user for review and approval.

## Archive Naming

When archiving a completed change, use the format `YYYY-MM-DD-slug` matching the change ID:

```
openspec/changes/archive/YYYY-MM-DD-<change-id>/
```

Example: `openspec/changes/archive/2026-07-06-add-login/`

---

## proposal.md Template

Generate a file with this structure, replacing every `<placeholder>` and placeholder comment:

```markdown
# [Change Title]

## Problem Statement

<!-- What problem are we solving? What is currently broken, missing, or suboptimal? -->

...

## Proposed Solution

<!-- High-level description of the change. What is the approach? -->

...

## Scope

### In scope

- ...

### Out of scope

- ...

## Capabilities

<!-- Which specs will be created or modified? Check openspec/specs/ for existing ones. -->

### New Capabilities

- <!-- Capability name (kebab-case) -->

### Modified Capabilities

- <!-- Existing capability name from openspec/specs/ -->

## Value Proposition

<!-- Why does this change matter? What improves after it is applied? -->

...
```

### Rules

- The title is the change ID in sentence case (e.g. `add-login` → "Add Login").
- Every section must be filled. Remove placeholder comments after populating.
- Scope must list concrete items, not vague intentions.

---

## design.md Template

Generate a file with this structure:

```markdown
# [Change Title] — Design

## Overview

<!-- Architecture and approach summary. How will the change work? -->

...

## Design Decisions

<!-- Key choices made and why. One decision per subsection. -->

### Decision 1: [Decision Title]

**Choice**: ...
**Rationale**: ...

### Decision 2: [Decision Title]

**Choice**: ...
**Rationale**: ...

## Target Structure

<!-- Files created, modified, or removed. Use a before/after tree or table. -->

```
path/to/file.md    ← MODIFIED: description
path/to/new.md     ← CREATED: description
```

## Edge Cases

<!-- Known tricky cases and how they are handled. -->

- **Case 1**: ...
  - Handling: ...
- **Case 2**: ...
  - Handling: ...

## Affected Specs

<!-- Which capability specs have delta changes? One per row. -->

| Spec                          | Change Type                |
| ----------------------------- | -------------------------- |
| `specs/<capability>/spec.md` | ADDED / MODIFIED / REMOVED |
```

### Rules

- At least one design decision must be documented. If the change is simple, document why the simple approach was chosen.
- The Target Structure must reference real file paths relative to the project root.
- Edge Cases must not be empty. If none are known, state "No edge cases identified" with a brief justification.

---

## tasks.md Template

Generate a file with this structure:

```markdown
# [Change Title] — Implementation Tasks

## Phase 1: [Phase Name]

### Step 1.1: [Task Name]

<!-- Describe the edit or action. -->

<!--
For text edits, use old/new format:
- **Old**: `"original text"`
- **New**: `"replacement text"`
-->

...

**Verification**: <!-- How to confirm this step is complete -->

### Step 1.2: [Task Name]

...

**Verification**: ...

## Phase 2: [Phase Name]

### Step 2.1: [Task Name]

...

**Verification**: ...

## Summary of Changes

| Category   | Before            | After             |
| ---------- | ----------------- | ----------------- |
| ...        | ...               | ...               |
```

### Rules

- Group steps into Phases. Each phase represents a logical chunk of work (e.g. "Spec Changes", "Implementation", "Validation").
- Every step must have a **Verification** line — how to confirm the step is done correctly.
- Text edits must use **Old** / **New** format to make exact-string replacement unambiguous.
- The **Summary of Changes** table must list every artifact created, modified, or removed by this change.
- Canonical spec creation (`openspec/specs/`) SHALL NOT be listed in `tasks.md` — canonical specs are created from delta specs during the archive step.

---

## Delta Specs

Delta specs follow the format defined in `openspec/AGENTS.md#delta-spec-format`. The format is:

- `## ADDED Requirements` — new requirements with `SHALL` and at least one `#### Scenario:` block
- `## MODIFIED Requirements` — updated requirements with a `> **Replaces**:` block containing the original full text
- `## REMOVED Requirements` — deprecated requirements with a `> **Reason**:` and the original full text

Key rules:
- Omit empty sections. If a section has no entries, delete it.
- If a capability has no changes, do not create a `specs/<capability>/` subdirectory for it.
- Use `SHALL` for mandatory behavior, `SHOULD` for recommendations.
- Every requirement MUST include at least one `#### Scenario:` block with bullet-form `GIVEN/WHEN/THEN/AND` clauses.

---

## Validation Checklist

Before presenting a change proposal as ready, verify:

| Check                                                         | Status |
| ------------------------------------------------------------- | ------ |
| All files (`proposal.md`, `design.md`, `tasks.md`) exist and are populated |        |
| All placeholder markers (`[Change Title]`, `<capability>`, `...`) are replaced |        |
| At least one delta spec exists under `specs/<capability>/spec.md`              |        |
| `tasks.md` has ordered, verifiable steps with completion checks               |        |
| `design.md` Target Structure references real file paths                       |        |
| `proposal.md` Scope sections contain concrete items, not placeholders          |        |
| Change ID follows kebab-case-with-verb-prefix convention                       |        |
| Affected capability names match existing folders in `openspec/specs/` or are declared as new |        |
```

---

## File 16: `openspec/changes/archive/.gitkeep`

Create an empty file.

---

## Post-Creation Steps

1. **Run npm install** inside `.opencode/`:
   ```bash
   cd .opencode && npm install
   ```
   This generates `package-lock.json` automatically.

2. **Initialize git** (if not already a repo):
   ```bash
   git init
   ```

3. **Verify the structure** matches the directory tree at the top of this blueprint.

---

## Summary

| # | File Path | Type |
|---|-----------|------|
| 1 | `AGENTS.md` | Template (replace `{{ProjectName}}`) |
| 2 | `README.md` | Template (replace `{{ProjectName}}`) |
| 3 | `.gitignore` | Static |
| 4 | `.opencode/.gitignore` | Static |
| 5 | `.opencode/package.json` | Static |
| 6 | `.opencode/agents/.gitkeep` | Empty |
| 7 | `.opencode/agents/openspec-agent.md` | Static |
| 8 | `adr/.gitkeep` | Empty |
| 9 | `adr/AGENTS.md` | Static |
| 10 | `openspec/AGENTS.md` | Static |
| 11 | `openspec/specs/spec-format/spec.md` | Static |
| 12 | `openspec/specs/service-capability-template/spec.md` | Static |
| 13 | `openspec/specs/archive-safety/spec.md` | Static |
| 14 | `openspec/changes/.gitkeep` | Empty |
| 15 | `openspec/changes/AGENTS.md` | Static |
| 16 | `openspec/changes/archive/.gitkeep` | Empty |

**16 files across 14 directories. Zero domain-specific content — pure OpenSpec methodology.**
```

