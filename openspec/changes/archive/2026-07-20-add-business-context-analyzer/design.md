# Add Business Context Analyzer — Design

## Overview

The `business-context-analyzer` is a domain agent that follows the project's agent pattern: a Markdown definition file in `.opencode/agents/`, registered in `AGENTS.md`, governed by a capability spec in `openspec/specs/`. When executed, it reads raw data files from `datasets/`, analyzes them for business meaning, and writes structured context to `business-context/*.md` plus an ADR to `adr/business-context-analyzer/ADR-{NNN}-{slug}.md`.

The analysis is deterministic: given the same input files, the agent should produce materially the same output. The agent does not modify source data.

## Design Decisions

### Decision 1: Canonical spec format (not service-capability-template)

**Choice**: Use the canonical spec format from `openspec/AGENTS.md#canonical-spec-format` rather than the `service-capability-template`.

**Rationale**: The `service-capability-template` is designed for service/operation capabilities (APIs, ETL pipelines, feature modules) with Input Contract, Output Contract, Failure Behavior, Quality Acceptance Criteria, and Cross-Capability Dependency sections. The business-context-analyzer is a domain agent — an analytical agent that reads files and produces documentation. It is not a transactional service. Using the canonical format (Purpose, Requirements, Boundaries, Related Code) is the correct fit per the methodology rule: "For all other capabilities, use the canonical format from `openspec/AGENTS.md#canonical-spec-format`."

### Decision 2: One spec per capability — business-context-analyzer as single capability

**Choice**: Model the entire agent as a single capability (`business-context-analyzer`) with requirements covering all its behaviors (input reading, analysis, context output, ADR output).

**Rationale**: The methodology states "One spec per capability." The agent's behaviors are tightly coupled — they are all part of a single analysis workflow. Splitting into separate capabilities (e.g., one for file reading, one for analysis, one for output) would introduce artificial boundaries and make the spec harder to maintain. The requirements within the single spec are independently verifiable.

### Decision 3: Agent definition follows standard opencode convention

**Choice**: Create `.opencode/agents/business-context-analyzer.md` with the standard opencode agent definition fields (name, role, capabilities, inputs, outputs, boundaries).

**Rationale**: The project's `AGENTS.md` states agents should be added to `.opencode/agents/` and registered in the Domain Agents table. Since no existing agent definitions exist yet in this project, we establish the convention with this first agent. The format mirrors the structure used in opencode configurations.

### Decision 4: ADR output uses a dedicated agent subdirectory

**Choice**: ADRs are written to `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` per the `adr/AGENTS.md` naming convention.

**Rationale**: The ADR convention requires `adr/{agent-name}/ADR-{NNN}-{slug}.md`. Each analysis run generates one ADR documenting the analytical decisions made. The numbering is sequential per agent directory. This provides a clear chronological record of analytical decisions.

### Decision 5: Business context output format is structured but flexible

**Choice**: The `business-context/*.md` files follow a defined format (purpose, columns, relationships, rules, observations) but allow free-text narrative within sections.

**Rationale**: Business context analysis is inherently interpretive. A rigid schema would force the agent to fabricate structure where none exists. The format provides guardrails (what sections must exist) while allowing natural-language expression of findings.

## Target Structure

```
├── AGENTS.md                                           ← MODIFIED: register business-context-analyzer
├── .opencode/
│   └── agents/
│       └── business-context-analyzer.md                ← CREATED: agent definition
├── openspec/
│   └── specs/
│       └── business-context-analyzer/
│           └── spec.md                                  ← CREATED: canonical spec (Phase 2, after approval)
│   └── changes/
│       └── add-business-context-analyzer/
│           ├── proposal.md                              ← CREATED: this proposal
│           ├── design.md                                ← CREATED: this design document
│           ├── tasks.md                                 ← CREATED: implementation tasks
│           └── specs/
│               └── business-context-analyzer/
│                   └── spec.md                          ← CREATED: delta spec
├── adr/
│   └── business-context-analyzer/                       ← CREATED: ADR directory (at execution time)
│       └── ADR-001-{slug}.md                            ← CREATED: per analysis run
└── business-context/
    └── *.md                                             ← CREATED: per dataset analysis (at execution time)
```

## Edge Cases

- **Empty datasets directory**: Handled — the agent SHALL produce an empty context report noting no files were found.
- **Unsupported file types**: Handled — the agent SHALL silently skip files that are not `.csv`, `.xlsx`, or `.md` and note them in an observations section.
- **Corrupt or unparseable files**: Handled — the agent SHALL continue processing remaining files and report the failure per file.
- **Very large files**: Handled — the agent SHALL sample the first N rows (configurable) for `.csv`/`.xlsx` files rather than loading entire files into memory.
- **No business meaning derivable**: Handled — the agent SHALL document "Unknown" for column semantics and note the limitation rather than fabricating meaning.

## Affected Specs

| Spec | Change Type |
| ---- | ----------- |
| `openspec/specs/business-context-analyzer/spec.md` | ADDED (new capability) |
