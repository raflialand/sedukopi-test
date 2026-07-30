> **SUPERSEDED**: This capability was removed by `2026-07-20-remove-business-context-analyzer` on 2026-07-20. See `openspec/changes/2026-07-20-remove-business-context-analyzer/` for the removal proposal. The archive contents below are preserved for historical record.

# Add Business Context Analyzer

## Problem Statement

The project currently has no mechanism for extracting and formalizing business context from raw dataset files. Domain experts and downstream consumers (analysts, dashboards, data products) rely on tribal knowledge or ad-hoc documentation to understand what columns mean, what relationships exist between datasets, and what business rules apply. This creates a single point of failure for data understanding, increases onboarding time for new team members, and leads to inconsistent interpretations of shared data.

## Proposed Solution

Introduce a new domain agent called `business-context-analyzer` that reads raw datasets (`.csv`, `.xlsx`, `.md` files) from a `datasets/` directory and produces structured business context analysis in Markdown files under `business-context/`. The agent also generates an Architecture Decision Record (ADR) under `adr/` documenting the analytical decisions made during the analysis.

The agent is defined in `.opencode/agents/business-context-analyzer.md` and registered in the project's `AGENTS.md` domain agent table.

## Scope

### In scope

- Creating the agent definition file `.opencode/agents/business-context-analyzer.md`
- Registering the agent in `AGENTS.md` under the Domain Agents table
- Defining the capability specification for the business-context-analyzer agent
- Defining the output format for `business-context/*.md` business context files
- Defining the ADR output convention for analytical decisions
- Implementation of the agent's analysis logic (reading datasets, deriving context)
- Creating the `business-context/` output directory as needed during execution

### Out of scope

- Processing datasets larger than 500MB or with more than 50 files per execution
- Writing back to or modifying source `datasets/` files
- Real-time or streaming data analysis
- Database or warehouse connectivity
- Visualization or dashboard generation from the analysis
- Any domain-specific business logic (the agent is domain-agnostic)

## Capabilities

### New Capabilities

- `business-context-analyzer` — Capability for analyzing dataset files and producing structured business context documentation

### Modified Capabilities

- None

## Value Proposition

- Formalizes dataset understanding into a repeatable, version-controlled artifact
- Eliminates reliance on tribal knowledge for data interpretation
- Reduces onboarding time for new team members
- Creates a clear audit trail of analytical decisions via ADRs
- Enables downstream consumers (docs agents, DWH modelers) to work from authoritative context
- Sets a reusable pattern for adding future analysis agents
