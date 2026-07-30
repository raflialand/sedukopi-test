# Remove Business Context Analyzer — Implementation Tasks

## Phase 1: Remove Agent Definition and Spec Artifacts

### Step 1.1: Delete subagent definition file

Delete `.opencode/agents/business-context-analyzer.md`.

- **Action**: Remove the file at `.opencode/agents/business-context-analyzer.md`

**Verification**: Run `Test-Path -LiteralPath ".opencode/agents/business-context-analyzer.md"` — should return `False`.

### Step 1.2: Delete capability spec folder

Delete the entire `openspec/specs/business-context-analyzer/` directory including `spec.md`.

- **Action**: Remove the directory at `openspec/specs/business-context-analyzer/` recursively.

**Verification**: Run `Test-Path -LiteralPath "openspec/specs/business-context-analyzer/spec.md"` — should return `False`.

## Phase 2: Update AGENTS.md Registration

### Step 2.1: Remove Domain Agents table entry

In `AGENTS.md`, remove the row for `business-context-analyzer` from the Domain Agents table.

- **Old** (the entire table including header):
  ```
  | Agent | Purpose |
  | ----- | ------- |
  | `business-context-analyzer` | Analyze datasets in `datasets/` to produce a merged business context document and ADR |
  ```
- **New** (table with row removed):
  ```
  | Agent | Purpose |
  | ----- | ------- |
  ```

Note: If the table becomes empty after removal, the `### Domain agents` subsection header and the empty table should still remain as a structural placeholder per the `## Directory Map` section.

**Verification**: Read `AGENTS.md` and confirm the `business-context-analyzer` row is removed and the table is still syntactically valid Markdown.

## Phase 3: Audit and Final Verification

### Step 3.1: Audit adr/AGENTS.md for agent references

Read `adr/AGENTS.md` and confirm there are no specific references to `business-context-analyzer`. The ADR naming convention (`adr/{agent-name}/...`) is a general rule and does not need modification.

- **Expected result**: No changes needed to `adr/AGENTS.md`.

**Verification**: Confirm no changes were required.

### Step 3.2: Final cross-reference check

Search the entire project for any remaining references to `business-context-analyzer`.

- **Action**: Run `grep -r "business-context-analyzer" --include="*.md" .` from the project root.

**Verification**: Only the change proposal files under `openspec/changes/remove-business-context-analyzer/` should contain references. No other files should reference the agent.

## Summary of Changes

| Category | Before | After |
| -------- | ------ | ----- |
| `.opencode/agents/business-context-analyzer.md` | Exists with 44 lines | DELETED |
| `openspec/specs/business-context-analyzer/spec.md` | Exists with 166 lines, 7 requirements | DELETED |
| `openspec/specs/business-context-analyzer/` | Directory with spec.md | DELETED |
| `AGENTS.md` — Domain Agents table | Contains `business-context-analyzer` row | Row REMOVED |
| `adr/AGENTS.md` | No references to this agent | No change needed |
