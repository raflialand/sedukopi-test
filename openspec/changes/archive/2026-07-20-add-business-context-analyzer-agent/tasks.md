# Add Business Context Analyzer Agent — Implementation Tasks

## Phase 1: Agent Definition and Registration

### Step 1.1: Create agent definition file

Create `.opencode/agents/business-context-analyzer.md` with the agent's role, capabilities, inputs, outputs, and boundaries. The definition shall follow the same structure as the existing `openspec-agent.md`.

- **Old**: (file does not exist)
- **New**: File created with content describing the agent's purpose (analyze datasets for business context), inputs (`datasets/` directory), outputs (merged markdown to `business-context/`, ADR to `adr/`), behavior, and boundaries.

**Verification**: File `.opencode/agents/business-context-analyzer.md` exists with populated content.

### Step 1.2: Register agent in `AGENTS.md`

Add `business-context-analyzer` to the Domain Agents table in the root `AGENTS.md`.

- **Old** (current Domain Agents table):
  ```
  ### Domain agents

  Domain agents are project-specific. Add agent definitions to `.opencode/agents/` and register them in this table.
  ```
- **New**: A table row for `business-context-analyzer` with purpose "Analyze datasets in `datasets/` to produce a merged business context document and ADR."

**Verification**: The root `AGENTS.md` contains a row for `business-context-analyzer` in the Domain Agents table.

## Phase 2: Canonical Spec (Created at Archive Time)

> Note: Per OpenSpec methodology, `openspec/specs/business-context-analyzer/spec.md` is NOT created in tasks.md directly. It is created from the delta spec during the archive step (Phase 3). This phase documents what the archive step will produce.

### Step 2.1: Archive the change to create canonical spec

When the user approves the change and confirms Phase 1 tasks are complete:

1. Pre-merge snapshot: `git tag openspec-archive-safety`
2. Create `openspec/specs/business-context-analyzer/spec.md` from the delta spec's ADDED Requirements (using the canonical spec format as defined in `openspec/AGENTS.md#canonical-spec-format`)
3. Present post-merge diff for user approval
4. Move `openspec/changes/add-business-context-analyzer-agent/` to `openspec/changes/archive/2026-07-20-add-business-context-analyzer-agent/` per the archive naming convention

**Verification**: `openspec/specs/business-context-analyzer/spec.md` exists and contains all requirements from the delta spec. The change is archived.

## Phase 3: Validation

### Step 3.1: Verify agent definition integrity

Confirm `.opencode/agents/business-context-analyzer.md` is syntactically valid and contains all required sections (description, mode, purpose, inputs, outputs, behavior, boundaries).

**Verification**: Read the file and manually verify all sections are present and correctly formatted.

### Step 3.2: Verify AGENTS.md registration

Confirm the Domain Agents table in the root `AGENTS.md` correctly references `business-context-analyzer`.

```
Select-String -LiteralPath "AGENTS.md" -Pattern "business-context-analyzer"
```

**Verification**: Output shows a row for `business-context-analyzer` under the `### Domain agents` section.

### Step 3.3: Verify no residual artifacts from prior removal

Confirm that no stale references to the old `business-context-analyzer` remain outside the archive.

```
Get-ChildItem -Path "openspec" -Recurse -Filter "*business-context-analyzer*" | Select-Object FullName
```

**Verification**: The only paths containing `business-context-analyzer` are under `openspec/changes/` (the new proposal and the archived SUPERSEDED proposal). No paths under `openspec/specs/` or `.opencode/agents/` exist before the archive step.

## Summary of Changes

| Category | Before | After |
| -------- | ------ | ----- |
| `.opencode/agents/business-context-analyzer.md` | Does not exist | CREATED: agent definition |
| `AGENTS.md` Domain Agents table | No `business-context-analyzer` entry | MODIFIED: registered in Domain Agents table |
| `openspec/specs/business-context-analyzer/spec.md` | Does not exist | CREATED: canonical capability spec (Phase 2 archive) |
| `business-context/business-context.md` | Does not exist | CREATED: merged business context (at execution time) |
| `adr/ADR-001-business-context-analysis.md` | Does not exist | CREATED: ADR report (at execution time) |
