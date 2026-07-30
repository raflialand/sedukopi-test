# Add Business Context Analyzer — Implementation Tasks

## Phase 1: Agent Definition and Registration

### Step 1.1: Create `.opencode/agents/` directory

Create the `.opencode/agents/` directory if it does not already exist.

**Verification**: Directory `.opencode/agents/` exists.

### Step 1.2: Create agent definition file

Create `.opencode/agents/business-context-analyzer.md` with the agent's role, capabilities, inputs, outputs, and boundaries.

**Verification**: File `.opencode/agents/business-context-analyzer.md` exists with populated content.

### Step 1.3: Register agent in `AGENTS.md`

Add `business-context-analyzer` to the Domain Agents table in the root `AGENTS.md`.

- **Old**: The existing Domain Agents table (currently contains only a placeholder row).
- **New**: A table row for `business-context-analyzer` with purpose "Analyze datasets to extract business context into structured documentation."

**Verification**: `AGENTS.md` contains a row for `business-context-analyzer` in the Domain Agents table.

## Phase 2: Canonical Spec (Created at Archive Time)

> Note: Per OpenSpec methodology, `openspec/specs/business-context-analyzer/spec.md` is NOT created in tasks.md directly. It is created from the delta spec during the archive step (Phase 3). This phase documents what the archive step will produce.

### Step 2.1: Archive the change to create canonical spec

When the user approves the change proposal and confirms execution is complete:

1. Pre-merge snapshot: `git tag openspec-archive-safety`
2. Create `openspec/specs/business-context-analyzer/spec.md` from the delta spec's ADDED Requirements (using the canonical spec format as defined in `openspec/AGENTS.md#canonical-spec-format`)
3. Present post-merge diff for user approval
4. Move `openspec/changes/add-business-context-analyzer/` to `openspec/changes/archive/2026-07-20-add-business-context-analyzer/`

**Verification**: `openspec/specs/business-context-analyzer/spec.md` exists and contains all requirements from the delta spec. The change is archived.

## Phase 3: Agent Implementation

### Step 3.1: Implement dataset reading logic

Implement the ability to read `.csv`, `.xlsx`, and `.md` files from a `datasets/` directory. The agent shall:
- Scan `datasets/` recursively
- Filter to supported file types only
- Handle file-not-found and empty-directory conditions gracefully

**Verification**: Agent can list, categorize, and report on all supported files in a sample `datasets/` directory.

### Step 3.2: Implement column semantics analysis

For `.csv` and `.xlsx` files, the agent shall:
- Read column names and data types
- Infer semantic meaning from column names, data values, and value distributions
- Detect primary/foreign key candidates
- Flag data quality observations (null rates, outlier patterns, inconsistent formats)

**Verification**: Given a known CSV file, the agent produces column semantics (e.g., "customer_id → unique identifier for a customer; high cardinality, no nulls").

### Step 3.3: Implement relationship detection

The agent shall detect relationships between datasets:
- Match columns across files by name similarity and value overlap
- Infer foreign key relationships
- Document cardinality (one-to-one, one-to-many, many-to-many)

**Verification**: Given two CSV files with shared key columns, the agent identifies the relationship and documents cardinality.

### Step 3.4: Implement business context output generation

Implement the `business-context/*.md` output format:
- Create one Markdown file per dataset or one summary file (configurable)
- Include Purpose, Columns, Relationships, Business Rules, and Data Quality Observations sections
- Write ADR to `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` documenting analytical decisions

**Verification**: Running the agent on a sample dataset produces valid Markdown output in `business-context/` and a valid ADR in `adr/business-context-analyzer/`.

### Step 3.5: Implement edge case handling

- Empty directory: report with no errors, note zero files found
- Unsupported file types: silently skip, note in observations
- Corrupt files: continue processing remaining files, report failure per file
- Large files: sample first N rows (configurable default: 1000)

**Verification**: Each edge case scenario produces the expected behavior without crashing.

## Summary of Changes

| Category | Before | After |
| -------- | ------ | ----- |
| `.opencode/agents/business-context-analyzer.md` | Does not exist | CREATED: agent definition |
| `AGENTS.md` | No `business-context-analyzer` entry | MODIFIED: registered in Domain Agents table |
| `openspec/specs/business-context-analyzer/spec.md` | Does not exist | CREATED: canonical capability spec (Phase 2 archive) |
| `business-context/` | Does not exist | CREATED: output directory (at execution time) |
| `adr/business-context-analyzer/` | Does not exist | CREATED: ADR output directory (at execution time) |
