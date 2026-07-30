# Add Business Context Analyzer Agent

## Problem Statement

The project lacks a formal, repeatable mechanism for extracting business context from raw dataset files in `datasets/`. Domain experts and downstream consumers (analysts, report generators, data modelers) currently have no structured documentation that answers: What do these columns mean? How do datasets relate? What business rules apply? This forces reliance on tribal knowledge, increases onboarding time, and leads to inconsistent interpretations of shared data. The project's `datasets/` directory contains 5 CSV files (`menu_items.csv`, `order_details.csv`, `orders.csv`, `outlets.csv`, `staff.csv`) with no accompanying context documentation.

A prior attempt to add this capability (`openspec/changes/archive/2026-07-20-add-business-context-analyzer/`) was subsequently removed (`openspec/changes/2026-07-20-remove-business-context-analyzer/`). This proposal re-introduces the capability with refined requirements based on current project needs.

## Proposed Solution

Create a new domain agent called `business-context-analyzer` that reads all supported files (`.csv`, `.xlsx`, `.md`) from the `datasets/` directory and produces:

1. **A single merged markdown file** in `business-context/` — a consolidated document that merges insights from all datasets into one coherent business context summary.
2. **An ADR report** in `adr/` — a one-off Architecture Decision Record documenting the analysis approach, decisions made, and rationale.

The agent is defined in `.opencode/agents/business-context-analyzer.md` and registered in the project's `AGENTS.md` Domain Agents table. The capability spec governs the behavioral contract.

## Scope

### In scope

- Creating the agent definition file `.opencode/agents/business-context-analyzer.md`
- Registering the agent in `AGENTS.md` under the Domain Agents table
- Defining the capability specification for the `business-context-analyzer` agent
- Defining the merged business context output format (single markdown file with Purpose, Columns, Relationships, Business Rules, Data Quality sections)
- Defining the ADR output format (one report in `adr/` following the `adr/AGENTS.md` template)
- Input reading from `datasets/` supporting `.csv`, `.xlsx`, and `.md` files
- Column semantics derivation from dataset columns
- Relationship detection across datasets
- Large file sampling strategy
- Edge case handling (empty directory, corrupt files, unsupported types, no relationships found)

### Out of scope

- Processing datasets larger than 500MB or with more than 50 files per execution
- Writing back to or modifying source `datasets/` files
- Real-time or streaming data analysis
- Database or warehouse connectivity
- Visualization or dashboard generation from the analysis
- Any domain-specific business logic (the agent is domain-agnostic and reusable)
- Multiple output files per dataset (output is a single merged document)
- Per-execution ADR numbering (ADR is a one-off report documenting the initial analysis)
- Modifying OpenSpec methodology files (`openspec/AGENTS.md`, `openspec/specs/spec-format/`, `openspec/specs/archive-safety/`)

## Capabilities

### New Capabilities

- `business-context-analyzer` — Capability for analyzing dataset files and producing a single merged business context document plus an ADR report

### Modified Capabilities

- None

## Value Proposition

- Formalizes dataset understanding into a single, version-controlled, repeatable artifact
- Eliminates reliance on tribal knowledge for data interpretation
- Reduces onboarding time for new team members
- Creates an audit trail of analytical decisions via an ADR
- Enables downstream consumers (documentation agents, data warehouse modelers) to work from authoritative context
- Establishes the project's first domain agent pattern, making it easier to add future analysis agents
- Replaces the previous per-dataset-file approach with a consolidated merged output, reducing cognitive load for consumers
