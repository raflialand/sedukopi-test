# Add Docs Agent — Implementation Tasks

## Phase 1: Agent Definition

### Step 1.1: Create `.opencode/agents/docs-agent.md`

Create the agent definition file using the same front-matter and section structure as `business-context-analyzer.md`.

- **Old**: N/A (new file)
- **New**: Full agent definition with Purpose, Inputs, Outputs, Behavior, and Boundaries sections.

**Verification**: File exists at `.opencode/agents/docs-agent.md` with all required sections populated.

### Step 1.2: Register docs-agent in AGENTS.md

Add `docs-agent` to the Domain Agents table in the project's `AGENTS.md`.

- **Old**: Current table with only `business-context-analyzer`
- **New**: Table includes both `business-context-analyzer` and `docs-agent`

**Verification**: `AGENTS.md` contains a row for `docs-agent` with its purpose.

## Phase 2: Delta Spec and Change Proposal

### Step 2.1: Verify all change proposal files exist

Confirm the following files are present and populated:

- `openspec/changes/add-docs-agent/proposal.md`
- `openspec/changes/add-docs-agent/design.md`
- `openspec/changes/add-docs-agent/tasks.md`
- `openspec/changes/add-docs-agent/specs/docs-agent/spec.md`

**Verification**: All four files exist and contain concrete content (no placeholder markers remain).

### Step 2.2: Present proposal for user approval

Present the complete change proposal to the user for review and approval.

**Verification**: User explicitly approves the proposal before proceeding to Phase 3.

## Phase 3: Canonical Spec Creation (Post-Approval)

### Step 3.1: Create canonical spec at `openspec/specs/docs-agent/spec.md`

Create the canonical spec from the ADDED requirements in the delta spec, following the canonical format from `openspec/AGENTS.md`.

- **Old**: N/A (new capability)
- **New**: Full canonical spec at `openspec/specs/docs-agent/spec.md` with Purpose, Requirements, Boundaries, and Related Code sections

**Verification**: File exists at `openspec/specs/docs-agent/spec.md` and conforms to the canonical spec format.

### Step 3.2: Archive the completed change

Follow the archive protocol from `openspec/specs/archive-safety/`:

1. Pre-merge snapshot: `git tag openspec-archive-safety`
2. No existing spec to merge into (new capability) — skip to phase-3 creation
3. Post-merge diff review: present `git diff openspec/specs/` to user
4. Approval gate: obtain explicit user approval
5. Complete archive: move `openspec/changes/add-docs-agent/` to `openspec/changes/archive/YYYY-MM-DD-add-docs-agent/`

**Verification**: Change proposal directory is moved to archive, and canonical spec exists at `openspec/specs/docs-agent/spec.md`.

## Summary of Changes

| Category       | Before                          | After                                     |
| -------------- | ------------------------------- | ----------------------------------------- |
| Agent def      | —                               | `.opencode/agents/docs-agent.md`          |
| Canonical spec | —                               | `openspec/specs/docs-agent/spec.md`       |
| Agent registry | `business-context-analyzer` only | `business-context-analyzer` + `docs-agent` |
| Output dirs    | `business-context/`, `adr/business-context-analyzer/` | + `docs/system-analysis-document/`, `adr/docs-agent/` |
| Change proposal| —                               | `openspec/changes/add-docs-agent/` (archived after approval) |
