# Add Docs Agent

## Problem Statement

The project currently has a `business-context-analyzer` agent that extracts business context from raw datasets and produces documentation in `business-context/`. However, there is no agent capable of producing technical system analysis documentation — including C4 diagrams, flowcharts, sequence diagrams, and ERDs — from the existing business context and source datasets. Users must manually create system analysis documents and architecture decision records for technical analysis, which is inconsistent, error-prone, and does not follow the spec-driven pattern established by the existing agents.

## Proposed Solution

Create a new opencode agent called `docs-agent` that reads from `datasets/` (raw data files) and `business-context/` (structured business context reports) and produces:

1. **System analysis documents** in `docs/system-analysis-document/` containing C4 architecture diagrams, flowcharts, sequence diagrams, and ERDs — all in Mermaid format.
2. **Architecture Decision Records** in `adr/docs-agent/` following the conventions defined in `adr/AGENTS.md`.

The agent will follow the same agent definition pattern as the existing `business-context-analyzer` and will be registered in `.opencode/agents/docs-agent.md`.

## Scope

### In scope

- Creating the agent definition file at `.opencode/agents/docs-agent.md`
- Creating the canonical capability spec at `openspec/specs/docs-agent/spec.md`
- Generating system analysis documents with C4 diagrams (Context, Container, Component) in Mermaid format
- Generating flowcharts in Mermaid format to represent workflows and processes
- Generating sequence diagrams in Mermaid format to represent interactions
- Generating ERDs in Mermaid format to represent entity relationships
- Producing output to `docs/system-analysis-document/`
- Producing ADRs to `adr/docs-agent/` following `adr/AGENTS.md` conventions
- Supporting all file types readable by `business-context-analyzer` (`.csv`, `.xlsx`, `.md`)
- Integration with existing `business-context/` reports as input

### Out of scope

- Modifying source data in `datasets/`
- Modifying existing `business-context/` reports
- Executing OpenSpec planning or methodology tasks
- Generating domain-specific business analysis (that is the role of `business-context-analyzer`)
- Deploying or hosting the generated documentation as a web application
- Modifying any existing agent definitions or specs beyond the new `docs-agent` capability

## Capabilities

### New Capabilities

- `docs-agent` — Agent for generating system analysis documentation with Mermaid diagrams

### Modified Capabilities

- None

## Value Proposition

This change adds a complementary capability to the existing `business-context-analyzer`. While the business-context-analyzer focuses on WHAT the data means from a business perspective, the docs-agent focuses on HOW the system is architected from a technical perspective. Together they provide a complete documentation pipeline: raw datasets → business context → system analysis documentation with architecture diagrams. This enables teams to visualize system architecture, data flows, and entity relationships without manual diagramming effort.
