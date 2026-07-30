# Remove Business Context Analyzer

## Problem Statement

The `@business-context-analyzer` agent is a domain-specific data analysis agent that analyzes datasets in `datasets/` to produce a merged business context document and ADR. However, this agent is no longer needed for the sedukopi-sales project because:

1. The project is a reusable, domain-agnostic foundation for spec-driven development. The `business-context-analyzer` performs domain-specific data analysis that is outside the core scope of the platform.
2. No user workflows or domain agents currently depend on the `business-context-analyzer` or its outputs.
3. Maintaining the agent definition, canonical spec, and registration in `AGENTS.md` creates unnecessary surface area that must be carried forward as the project evolves.

## Proposed Solution

Remove all artifacts associated with the `business-context-analyzer` agent:

- Delete the subagent definition file `.opencode/agents/business-context-analyzer.md`.
- Delete the entire capability spec folder `openspec/specs/business-context-analyzer/`.
- Remove the `business-context-analyzer` entry from the Domain Agents table in `AGENTS.md`.
- Remove any references to the agent in `adr/AGENTS.md` (none found — the ADR naming convention references agent names in general but does not specifically reference this agent).

## Scope

### In scope

- Deleting `.opencode/agents/business-context-analyzer.md`
- Deleting `openspec/specs/business-context-analyzer/spec.md` (entire capability folder)
- Removing the Domain Agents table row for `business-context-analyzer` in `AGENTS.md`
- Auditing `adr/AGENTS.md` for references to this agent (none found — no changes required)

### Out of scope

- Removing or modifying any other agents or capabilities
- Removing the `datasets/` directory or any data within it
- Removing the `adr/` directory or any ADR files within it
- Changing the OpenSpec methodology files (`openspec/AGENTS.md`, `openspec/specs/spec-format/`, `openspec/specs/archive-safety/`)
- Archiving the change (Phase 3) — this will be performed after user approval and implementation

## Capabilities

### Modified Capabilities

- `business-context-analyzer` — Entire capability is being REMOVED

## Value Proposition

- Reduces maintenance surface area by removing an unused domain agent and its associated artifacts.
- Simplifies the agent routing table in `AGENTS.md` by removing a domain agent that is not actively used.
- Keeps the project focused on its core purpose as a reusable, domain-agnostic spec-driven development foundation.
