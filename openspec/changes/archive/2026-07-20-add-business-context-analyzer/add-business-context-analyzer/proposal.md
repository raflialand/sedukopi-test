# Add Business Context Analyzer

## Problem Statement

No agent exists to analyze raw dataset files from `datasets/` and produce structured business context documentation. Dataset understanding currently relies on tribal knowledge or ad-hoc exploration — there is no repeatable, version-controlled mechanism to derive column semantics, detect dataset relationships, or document business rules and data quality observations. This increases onboarding time for new team members, leads to inconsistent interpretations of shared data, and creates a single point of failure for data understanding.

A prior `business-context-analyzer` capability existed and was removed. The canonical spec (`openspec/specs/business-context-analyzer/`), agent definition (`.opencode/agents/business-context-analyzer.md`), and root `AGENTS.md` registration were all deleted as part of that removal. The archived proposal at `openspec/changes/archive/2026-07-20-add-business-context-analyzer/` and its delta spec are preserved and serve as the baseline for this re-addition.

## Proposed Solution

Re-introduce a dedicated `business-context-analyzer` domain agent that reads supported dataset files (`.csv`, `.xlsx`, `.md`) from a `datasets/` directory and produces structured analysis output:

- **Business context report** under `business-context/` — documenting column semantics, dataset relationships, business rules, and data quality observations.
- **Architecture Decision Record (ADR)** under `adr/business-context-analyzer/` — documenting analytical decisions per the conventions in `adr/AGENTS.md`.

The agent is defined in `.opencode/agents/business-context-analyzer.md`, governed by a canonical spec at `openspec/specs/business-context-analyzer/spec.md`, and registered in the root `AGENTS.md` Domain Agents table. This re-addition supersedes the prior removal archived at `openspec/changes/archive/2026-07-20-add-business-context-analyzer/`.

## Scope

### In scope

- Creating the canonical capability spec at `openspec/specs/business-context-analyzer/spec.md`
- Creating the delta spec at `openspec/changes/add-business-context-analyzer/specs/business-context-analyzer/spec.md`
- Creating the agent definition at `.opencode/agents/business-context-analyzer.md`
- Registering the agent in the root `AGENTS.md` Domain Agents table
- Updating the archive's `SUPERSEDED.md` to note that this addition supersedes the previous removal
- Defining analysis output to `business-context/` and ADR output to `adr/business-context-analyzer/`
- Supporting `.csv`, `.xlsx`, and `.md` input files from `datasets/`
- Handling large files by sampling to avoid memory issues

### Out of scope

- Changes to existing agents or capabilities
- Changes to OpenSpec methodology files (`openspec/AGENTS.md`, `openspec/specs/spec-format/`, `openspec/specs/archive-safety/`)
- Processing datasets larger than 500MB or with more than 50 files per execution
- Writing back to or modifying source `datasets/` files
- Real-time or streaming data analysis
- Database or warehouse connectivity
- Visualization or dashboard generation from the analysis
- Any domain-specific business logic (the agent is domain-agnostic)

## Capabilities

### New Capabilities

- `business-context-analyzer` — Capability for analyzing dataset files (`.csv`, `.xlsx`, `.md`) from `datasets/` and producing structured business context documentation and architecture decision records.

### Modified Capabilities

- None

## Value Proposition

- Formalizes dataset understanding into a repeatable, version-controlled artifact
- Eliminates reliance on tribal knowledge for data interpretation
- Reduces onboarding time for new team members
- Creates a clear audit trail of analytical decisions via ADRs
- Enables downstream consumers (docs agents, DWH modelers) to work from authoritative context
- Re-establishes a reusable pattern for data analysis agents in the project
