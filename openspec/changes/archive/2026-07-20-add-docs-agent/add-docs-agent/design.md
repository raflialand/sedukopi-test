# Add Docs Agent — Design

## Overview

The `docs-agent` is a domain subagent (following the same pattern as `business-context-analyzer`) that reads datasets and business context documentation to produce system analysis documents with Mermaid diagrams. The agent will read `.csv` and `.xlsx` files from `datasets/` for schema and relationship analysis, and `.md` files from `business-context/` for business semantics. It will then synthesize this information into structured technical documentation featuring four diagram types: C4 (Context, Container, Component), Flowchart, Sequence, and ERD.

The agent follows the same behavioral pattern as the existing `business-context-analyzer`: read inputs, analyze, and produce structured outputs. It is registered as a subagent in `.opencode/agents/docs-agent.md` and governed by its spec at `openspec/specs/docs-agent/spec.md`.

## Design Decisions

### Decision 1: Canonical Spec Format (not Service-Capability Template)

**Choice**: Use the canonical spec format from `openspec/AGENTS.md` rather than the service-capability template.

**Rationale**: The docs-agent is a non-service capability (a domain agent), similar to `business-context-analyzer`. It has inputs, outputs, and behavioral requirements but does not expose an API, ETL pipeline, or feature module. The canonical format (Purpose, Requirements, Boundaries, Related Code) is the correct pattern for this type of capability.

### Decision 2: Output Directory Layout Under `docs/system-analysis-document/`

**Choice**: Place system analysis documents in `docs/system-analysis-document/` with per-run subdirectories.

**Rationale**: Using a dedicated `docs/` tree separates system-level technical documentation from business-level documentation (`business-context/`) and agent definitions (`.opencode/agents/`). The `system-analysis-document/` subdirectory provides a clear home for architecture-focused output. Diagrams are embedded in the Markdown document using Mermaid code blocks, keeping the output portable and reviewable.

### Decision 3: Four Mandatory Mermaid Diagram Types

**Choice**: Require C4 (Context, Container, Component), Flowchart, Sequence, and ERD diagrams as mandatory output in every system analysis document.

**Rationale**: These four diagram types provide complementary views of the system:
- **C4 Context**: Shows the system's place in the overall landscape and its users/external systems.
- **C4 Container**: Shows the high-level technical architecture (applications, databases, services).
- **C4 Component**: Shows the internal structure of each container.
- **Flowchart**: Shows workflows and processes within the system.
- **Sequence**: Shows time-ordered interactions between components.
- **ERD**: Shows entity relationships derived from dataset analysis.

Covering all four ensures a comprehensive technical understanding emerges from a single agent run.

## Target Structure

```
.opencode/agents/docs-agent.md                              ← CREATED: agent definition
openspec/changes/add-docs-agent/                             ← CREATED: change proposal (this directory)
openspec/changes/add-docs-agent/proposal.md                  ← CREATED: problem/solution/scope
openspec/changes/add-docs-agent/design.md                    ← CREATED: design decisions and target structure
openspec/changes/add-docs-agent/tasks.md                     ← CREATED: implementation steps
openspec/changes/add-docs-agent/specs/docs-agent/spec.md     ← CREATED: delta spec (ADDED requirements)
openspec/specs/docs-agent/spec.md                            ← CREATED: canonical spec (Phase 2, after approval)
```

### After Implementation (Phase 2)

```
├── .opencode/
│   └── agents/
│       ├── business-context-analyzer.md
│       ├── docs-agent.md              ← CREATED
│       └── openspec-agent.md
├── adr/
│   ├── AGENTS.md
│   └── docs-agent/                    ← CREATED (output, agent-created content)
│       └── ADR-001-*.md
├── docs/
│   └── system-analysis-document/      ← CREATED (output, agent-created content)
│       └── system-analysis.md
└── openspec/
    ├── changes/add-docs-agent/        ← active proposal
    └── specs/
        ├── docs-agent/spec.md         ← CREATED: canonical spec
        └── ... (existing specs)
```

## Edge Cases

- **No datasets or business-context available**: If `datasets/` is empty and `business-context/` has no reports, the agent SHALL produce a document noting that no source data was available and SHALL NOT produce diagrams with fabricated content.
- **Business context exists but no raw datasets**: If `business-context/` has reports but `datasets/` is empty, the agent SHALL still produce system analysis based on business context alone, but SHALL note that raw data was unavailable for direct schema analysis.
- **Raw datasets exist but no business context**: If `datasets/` has files but `business-context/` is empty, the agent SHALL analyze raw datasets directly for schema and relationship detection, and SHALL note that business semantics were unavailable.
- **Unsupported file types encountered**: The agent SHALL silently skip unsupported file types (same behavior as `business-context-analyzer`).
- **Very large datasets**: The agent SHALL sample large files (first N rows, default 1000) instead of loading entirely into memory.
- **ADR numbering**: The agent SHALL follow `adr/AGENTS.md` conventions — sequential zero-padded numbering within `adr/docs-agent/`.

## Affected Specs

| Spec                          | Change Type |
| ----------------------------- | ----------- |
| `openspec/specs/docs-agent/spec.md` | ADDED (new capability) |
