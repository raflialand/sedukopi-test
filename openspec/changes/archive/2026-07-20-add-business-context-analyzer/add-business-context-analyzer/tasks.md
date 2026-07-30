# Add Business Context Analyzer — Implementation Tasks

## Phase 1: Spec Creation

### Step 1.1: Create canonical spec delta

Create the delta spec at `openspec/changes/add-business-context-analyzer/specs/business-context-analyzer/spec.md` with all ADDED Requirements for the new capability (Read Supported Dataset Files, Derive Column Semantics, Detect Dataset Relationships, Produce Business Context Output, Produce Architecture Decision Record, Handle Large Files by Sampling, Respect WHAT vs HOW Separation).

**Verification**: File `openspec/changes/add-business-context-analyzer/specs/business-context-analyzer/spec.md` exists with populated ADDED Requirements section containing all 7 requirements, each with at least one `#### Scenario:` block.

### Step 1.2: Update the archive's SUPERSEDED.md

Update `openspec/changes/archive/2026-07-20-add-business-context-analyzer/SUPERSEDED.md` to note that this re-addition supersedes the prior removal.

- **Old** (line 1-3):
```
# SUPERSEDED: Add Business Context Analyzer

**Removed by**: `2026-07-20-remove-business-context-analyzer`
**Removal date**: 2026-07-20
```

- **New**:
```
# SUPERSEDED: Add Business Context Analyzer

**Removed by**: `2026-07-20-remove-business-context-analyzer`
**Removal date**: 2026-07-20
**Re-added by**: `add-business-context-analyzer`
**Re-addition date**: 2026-07-20

> **Note**: This capability has been re-added to the project. See `openspec/changes/add-business-context-analyzer/` for the re-addition proposal, design, and implementation tasks. The removal documented in `2026-07-20-remove-business-context-analyzer` has been superseded.
```

- **Old** (lines 9-13):
```
## Reason for Removal

The capability was no longer needed for the project's current direction.
```

- **New**:
```
## Reason for Removal

The capability was no longer needed for the project's current direction. This removal has been superseded by `add-business-context-analyzer` — the capability is being re-added as of 2026-07-20.
```

**Verification**: `openspec/changes/archive/2026-07-20-add-business-context-analyzer/SUPERSEDED.md` contains the re-addition reference and supersession note.

## Phase 2: Agent Definition

### Step 2.1: Create agent definition file

Create `.opencode/agents/business-context-analyzer.md` with the agent's role, capabilities, inputs, outputs, and boundaries.

The agent definition SHALL include:
- **Name**: `business-context-analyzer`
- **Role**: Analyze raw dataset files and produce structured business context documentation
- **Inputs**: `datasets/` directory containing `.csv`, `.xlsx`, and `.md` files
- **Outputs**: `business-context/*.md` (context reports), `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` (architecture decision records)
- **Capabilities**: File reading, column semantics analysis, relationship detection, structured Markdown output, ADR generation
- **Boundaries**: Does not modify source data, does not connect to databases, does not produce visualizations

**Verification**: File `.opencode/agents/business-context-analyzer.md` exists with populated content and all required sections.

## Phase 3: Registration

### Step 3.1: Register agent in root AGENTS.md

Add `business-context-analyzer` to the Domain Agents table in the root `AGENTS.md`.

- **Old** (lines 34-36):
```
| Agent | Purpose |
| ----- | ------- |
```

- **New**:
```
| Agent | Purpose |
| ----- | ------- |
| `business-context-analyzer` | Analyze raw datasets (`datasets/`) to extract business context into structured documentation (`business-context/`) and architecture decision records (`adr/`) |
```

**Verification**: `AGENTS.md` contains a populated row for `business-context-analyzer` in the Domain Agents table.

## Phase 4: Verification

### Step 4.1: Verify all paths exist

Confirm the following files and directories are in place:

- `openspec/changes/add-business-context-analyzer/proposal.md` — exists and populated
- `openspec/changes/add-business-context-analyzer/design.md` — exists and populated
- `openspec/changes/add-business-context-analyzer/tasks.md` — exists and populated
- `openspec/changes/add-business-context-analyzer/specs/business-context-analyzer/spec.md` — exists and populated
- `.opencode/agents/business-context-analyzer.md` — exists and populated
- `openspec/changes/archive/2026-07-20-add-business-context-analyzer/SUPERSEDED.md` — updated with re-addition reference

**Verification**: All listed paths resolve to files with non-empty content.

### Step 4.2: Verify spec is in canonical format

Validate the delta spec at `openspec/changes/add-business-context-analyzer/specs/business-context-analyzer/spec.md`:

- Uses `## ADDED Requirements` section (no MODIFIED or REMOVED sections since this is a new capability)
- Every requirement uses `SHALL` for mandatory behavior
- Every requirement includes at least one `#### Scenario:` block
- Scenario clauses use bullet form: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`
- No placeholder text or incomplete sections

**Verification**: The delta spec passes format validation per `openspec/AGENTS.md` delta format rules.

## Summary of Changes

| Category | Before | After |
| -------- | ------ | ----- |
| `openspec/changes/add-business-context-analyzer/proposal.md` | Does not exist | CREATED: change proposal |
| `openspec/changes/add-business-context-analyzer/design.md` | Does not exist | CREATED: design document |
| `openspec/changes/add-business-context-analyzer/tasks.md` | Does not exist | CREATED: implementation tasks |
| `openspec/changes/add-business-context-analyzer/specs/business-context-analyzer/spec.md` | Does not exist | CREATED: delta spec |
| `.opencode/agents/business-context-analyzer.md` | Does not exist | CREATED: agent definition |
| `AGENTS.md` | Empty Domain Agents table | MODIFIED: registered `business-context-analyzer` |
| `openspec/changes/archive/2026-07-20-add-business-context-analyzer/SUPERSEDED.md` | States capability was removed and will not return | MODIFIED: updated with re-addition reference and supersession note |
| `openspec/specs/business-context-analyzer/spec.md` | Does not exist | CREATED: canonical spec (at archive time, after approval) |
