# Add Business Context Analyzer — Design

## Overview

The `business-context-analyzer` is a domain agent that follows the project's agent pattern: a Markdown definition file in `.opencode/agents/`, registered in the root `AGENTS.md`, governed by a capability spec in `openspec/specs/`. When executed, it reads supported dataset files from `datasets/`, analyzes them for business meaning, and writes structured context to `business-context/` plus an ADR to `adr/business-context-analyzer/`.

The analysis is deterministic: given the same input files, the agent produces materially the same output. The agent does not modify source data. This re-addition supersedes the prior removal — the archived proposal at `openspec/changes/archive/2026-07-20-add-business-context-analyzer/` is updated to reflect that the removal has been superseded.

## Design Decisions

### Decision 1: Canonical spec format (not service-capability-template)

**Choice**: Use the canonical spec format from `openspec/AGENTS.md#canonical-spec-format` (Purpose, Requirements, Boundaries, Related Code) rather than the `service-capability-template`.

**Rationale**: The `service-capability-template` is designed for service/operation capabilities (APIs, ETL pipelines, feature modules) with Input Contract, Output Contract, Failure Behavior, etc. The business-context-analyzer is a domain agent — an analytical agent that reads files and produces documentation. It is not a transactional service. Per the methodology: "For all other capabilities, use the canonical format from `openspec/AGENTS.md#canonical-spec-format`."

### Decision 2: One spec per capability — business-context-analyzer as single capability

**Choice**: Model the entire agent as a single capability (`business-context-analyzer`) with requirements covering all its behaviors (input reading, column analysis, relationship detection, context output, ADR output).

**Rationale**: The methodology states "One spec per capability." The agent's behaviors are tightly coupled as part of a single analysis workflow. Splitting into separate capabilities would introduce artificial boundaries and increase maintenance overhead. The requirements within the single spec are independently verifiable.

### Decision 3: Agent definition in `.opencode/agents/`

**Choice**: Create `.opencode/agents/business-context-analyzer.md` with standard fields: name, role, capabilities, inputs, outputs, boundaries.

**Rationale**: The project's `AGENTS.md` states agents should be added to `.opencode/agents/` and registered in the Domain Agents table. Since no agent definitions currently exist in this project, this establishes the convention.

### Decision 4: ADR output uses dedicated agent subdirectory

**Choice**: ADRs are written to `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` per the `adr/AGENTS.md` naming convention.

**Rationale**: The ADR convention requires `adr/{agent-name}/ADR-{NNN}-{slug}.md`. Each analysis run generates one ADR documenting the analytical decisions made. The numbering is sequential per agent directory, providing a clear chronological record.

### Decision 5: Sampling for large file handling

**Choice**: For `.csv` and `.xlsx` files exceeding a configurable row threshold, the agent reads only the first N rows (default: 1000) rather than loading the entire file.

**Rationale**: Dataset files in `datasets/` can be arbitrarily large. Loading entire files into memory risks out-of-memory errors in constrained environments. Sampling provides a practical analysis path while documenting the limitation. The sample size is configurable to allow tuning per deployment.

### Decision 6: Update archived SUPERSEDED.md

**Choice**: The `SUPERSEDED.md` in the archived `2026-07-20-add-business-context-analyzer/` is updated to note that this re-addition supersedes the prior removal.

**Rationale**: The archive is the historical record. The `SUPERSEDED.md` currently states the capability was removed and will not return. This must be corrected to accurately reflect the capability's lifecycle — it was removed, and now it is being added back. This maintains the audit trail integrity.

## Target Structure

```
├── AGENTS.md                                                                       ← MODIFIED: register business-context-analyzer in Domain Agents table
├── .opencode/
│   └── agents/
│       └── business-context-analyzer.md                                            ← CREATED: agent definition (Phase 2 execution)
├── openspec/
│   └── specs/
│       └── business-context-analyzer/
│           └── spec.md                                                             ← CREATED: canonical spec (Phase 2 archive, after approval)
│   └── changes/
│       └── add-business-context-analyzer/
│           ├── proposal.md                                                         ← CREATED: this proposal
│           ├── design.md                                                           ← CREATED: this design document
│           ├── tasks.md                                                            ← CREATED: implementation tasks
│           └── specs/
│               └── business-context-analyzer/
│                   └── spec.md                                                     ← CREATED: delta spec
│       └── archive/
│           └── 2026-07-20-add-business-context-analyzer/
│               └── SUPERSEDED.md                                                   ← MODIFIED: updated to reference this re-addition
├── adr/
│   └── business-context-analyzer/                                                  ← CREATED: ADR directory (at execution time)
│       └── ADR-001-{slug}.md                                                       ← CREATED: per analysis run
└── business-context/
    └── *.md                                                                        ← CREATED: per dataset analysis (at execution time)
```

## Edge Cases

- **Datasets directory does not exist or is empty**: Handled — the agent SHALL produce a business context report noting zero files were found, and SHALL NOT produce an error.
- **Unsupported file types mixed in**: Handled — the agent SHALL silently skip files that are not `.csv`, `.xlsx`, or `.md` and note them in an observations section.
- **Corrupt or unparseable files**: Handled — the agent SHALL skip the file and continue processing remaining files, reporting the failure per file in the data quality observations.
- **Very large files exceeding memory limits**: Handled — the agent SHALL sample the first N rows (configurable default: 1000) for `.csv` and `.xlsx` files rather than loading entire files into memory, and SHALL document that the analysis is based on a sample.
- **No relationships found between datasets**: Handled — the agent SHALL document that no relationships were found and SHALL NOT fabricate relationships.
- **No business meaning derivable from columns**: Handled — the agent SHALL document "Unknown" for column semantics where no meaning can be inferred.

## Affected Specs

| Spec | Change Type |
| ---- | ----------- |
| `openspec/specs/business-context-analyzer/spec.md` | ADDED (new capability) |
