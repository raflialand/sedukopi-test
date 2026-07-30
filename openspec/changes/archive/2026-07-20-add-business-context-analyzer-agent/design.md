# Add Business Context Analyzer Agent — Design

## Overview

The `business-context-analyzer` is a domain agent following the project's agent pattern: a Markdown definition file in `.opencode/agents/`, registered in `AGENTS.md`, governed by a capability spec in `openspec/specs/`. When executed, it reads raw data files from `datasets/`, analyzes them for business meaning, and writes:

1. A **single merged markdown file** to `business-context/` consolidating all insights.
2. An **ADR report** to `adr/` documenting analytical decisions.

The analysis is deterministic: given the same input files, the agent SHALL produce materially the same output. The agent does not modify source data.

**Historical note**: This capability was previously added (archived at `openspec/changes/archive/2026-07-20-add-business-context-analyzer/`) and subsequently removed (`openspec/changes/2026-07-20-remove-business-context-analyzer/`). The removal deleted the agent definition and canonical spec. This proposal re-introduces the agent with refined requirements: a single merged output file (not one per dataset) and a root-level ADR (not an agent subdirectory).

## Design Decisions

### Decision 1: Canonical spec format (not service-capability-template)

**Choice**: Use the canonical spec format from `openspec/AGENTS.md#canonical-spec-format` rather than the `service-capability-template`.

**Rationale**: The `service-capability-template` is designed for service/operation capabilities (APIs, ETL pipelines, feature modules) with Input Contract, Output Contract, Failure Behavior, Quality Acceptance Criteria, and Cross-Capability Dependency sections. The business-context-analyzer is a domain agent — an analytical agent that reads files and produces documentation. It is not a transactional service. Using the canonical format (Purpose, Requirements, Boundaries, Related Code) is the correct fit per the methodology rule: "For all other capabilities, use the canonical format from `openspec/AGENTS.md#canonical-spec-format`."

### Decision 2: One spec per capability — business-context-analyzer as single capability

**Choice**: Model the entire agent as a single capability (`business-context-analyzer`) with requirements covering all its behaviors (input reading, analysis, context output, ADR output).

**Rationale**: The methodology states "One spec per capability." The agent's behaviors are tightly coupled — they are all part of a single analysis workflow. Splitting into separate capabilities (e.g., one for file reading, one for analysis, one for output) would introduce artificial boundaries and make the spec harder to maintain. The requirements within the single spec are independently verifiable.

### Decision 3: Single merged output file instead of per-dataset files

**Choice**: Produce a single merged markdown file in `business-context/` that consolidates insights from all datasets, rather than one file per dataset.

**Rationale**: The previous design allowed one file per dataset or one summary file (configurable). For this project's scale (5 CSV files), a single merged document is simpler to consume, version, and reference. It provides a holistic view of the business context where relationships across datasets are visible in one place. If the project grows to many datasets, the merge strategy can be revisited in a future change.

### Decision 4: ADR written to `adr/` root as a one-off report

**Choice**: Write the ADR to `adr/` (e.g., `adr/ADR-001-business-context-analysis.md`) following the naming convention in `adr/AGENTS.md` but at the agent level, not in a subdirectory.

**Rationale**: The previous design placed ADRs in `adr/business-context-analyzer/` with sequential numbering per execution. However, the agent is intended to produce business context once (or on-demand when datasets change), not per analysis run with ever-increasing ADR numbers. Placing the ADR at the root `adr/` level treats it as a project-level architectural record. The naming follows `adr/AGENTS.md`: `ADR-{NNN}-{slug}.md` where the slug describes the analysis. This also keeps the ADR visible alongside other project ADRs rather than buried in an agent subdirectory.

### Decision 5: Agent definition follows standard opencode convention

**Choice**: Create `.opencode/agents/business-context-analyzer.md` with the standard opencode agent definition fields (description, mode, purpose, inputs, outputs, behavior, boundaries).

**Rationale**: The project's `AGENTS.md` states agents should be added to `.opencode/agents/` and registered in the Domain Agents table. The format mirrors the existing `openspec-agent.md` definition, establishing a consistent pattern for all future domain agents.

### Decision 6: Register in AGENTS.md Domain Agents table

**Choice**: Add a row for `business-context-analyzer` in the Domain Agents table in the root `AGENTS.md`.

**Rationale**: The previous registration was never completed (the original add proposal planned it but the task was not executed before the removal). This proposal explicitly includes registration so the agent is discoverable and routable from the main agent.

## Target Structure

```
├── AGENTS.md                                           ← MODIFIED: register business-context-analyzer
├── .opencode/
│   └── agents/
│       └── business-context-analyzer.md                ← CREATED: agent definition
├── openspec/
│   └── specs/
│       └── business-context-analyzer/
│           └── spec.md                                  ← CREATED: canonical spec (Phase 2 archive)
│   └── changes/
│       └── add-business-context-analyzer-agent/
│           ├── proposal.md                              ← CREATED: this proposal
│           ├── design.md                                ← CREATED: this design document
│           ├── tasks.md                                 ← CREATED: implementation tasks
│           └── specs/
│               └── business-context-analyzer/
│                   └── spec.md                          ← CREATED: delta spec
├── adr/
│   └── ADR-001-business-context-analysis.md            ← CREATED: ADR report (at execution time)
└── business-context/
    └── business-context.md                              ← CREATED: merged business context (at execution time)
```

## Edge Cases

- **Empty datasets directory**: Handled — the agent SHALL produce a context report noting zero files were found, without errors.
- **Unsupported file types**: Handled — the agent SHALL silently skip files that are not `.csv`, `.xlsx`, or `.md` and note them in an observations section.
- **Corrupt or unparseable files**: Handled — the agent SHALL skip the file, continue processing remaining files, and report the failure per file in data quality observations.
- **Very large files**: Handled — the agent SHALL sample the first N rows (configurable default: 1000) for `.csv`/`.xlsx` files rather than loading entire files.
- **No business meaning derivable**: Handled — the agent SHALL document "Unknown" for column semantics and note the limitation rather than fabricating meaning.
- **No relationships across datasets**: Handled — the agent SHALL document that no relationships were found and SHALL NOT fabricate relationships.
- **No prior ADR exists**: Handled — the agent SHALL use `ADR-001` for the first (and typically only) business context analysis ADR. If an ADR already exists, it SHOULD increment the number.

## Affected Specs

| Spec | Change Type |
| ---- | ----------- |
| `openspec/specs/business-context-analyzer/spec.md` | ADDED (new capability) |
