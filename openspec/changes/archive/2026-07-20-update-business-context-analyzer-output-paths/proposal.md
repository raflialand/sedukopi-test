# Update Business Context Analyzer Output Paths

## Problem Statement

The business-context-analyzer agent currently outputs its business context report to `business-context/` at the project root, while other documentation outputs (e.g., `docs/system-analysis-document/`) live under the `docs/` directory. This creates an inconsistent documentation hierarchy. Additionally, Architecture Decision Records are written to agent-scoped subfolders under `adr/` (e.g., `adr/business-context-analyzer/`), which makes cross-referencing and discovery more complex than a flat ADR namespace. These output paths should be updated for consistency and simplicity.

## Proposed Solution

Update the output paths for the business-context-analyzer agent to:

1. **Business context reports**: Move from `business-context/` → `docs/business-context/`, placing business context documentation under the `docs/` parent directory alongside other documentation outputs.
2. **Architecture Decision Records**: Move from `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` → `adr/ADR-{NNN}-{slug}.md`, placing ADRs directly in the `adr/` directory with global sequential numbering (removing agent-scoped subfolders).

No behavioral changes to how datasets are analyzed, how column semantics are derived, or how relationships are detected. Only the output directory paths change.

## Scope

### In scope

- Updating the business-context output path in `.opencode/agents/business-context-analyzer.md` (agent definition: Outputs and Behavior sections)
- Updating the ADR output path in `.opencode/agents/business-context-analyzer.md` (agent definition: Outputs and Behavior sections)
- Updating the "Produce Business Context Output" requirement in `openspec/specs/business-context-analyzer/spec.md`
- Updating the "Produce Architecture Decision Record" requirement in `openspec/specs/business-context-analyzer/spec.md`
- Updating the Boundaries section in `openspec/specs/business-context-analyzer/spec.md`
- Updating the ADR naming convention in `adr/AGENTS.md`
- Moving the existing `adr/business-context-analyzer/ADR-001-dataset-analysis-methodology.md` to `adr/ADR-001-dataset-analysis-methodology.md`
- Removing the now-empty `adr/business-context-analyzer/` directory

### Out of scope

- Any behavioral changes to dataset analysis, column semantics, or relationship detection
- Changes to the docs-agent's output paths (its ADR references remain at `adr/docs-agent/` for now — a separate change can address unifying all ADR paths)
- Changes to any other agent or capability beyond business-context-analyzer and ADR conventions
- Creating the `docs/business-context/` directory (the agent will create it at runtime per the existing "Output directory creation" scenario)

## Capabilities

### New Capabilities

- *(none)*

### Modified Capabilities

- `business-context-analyzer` — Output paths for business context report and ADR
- `adr` (ADR conventions) — Naming convention and numbering scope

## Value Proposition

- **Consistency**: All documentation outputs live under `docs/`, creating a clean hierarchy where business context reports sit alongside system analysis documents.
- **Simplicity**: ADRs are discovered in a single flat directory without agent-scoped nesting, making it easy to browse all decisions at once.
- **Cross-referencing**: Global ADR numbering makes it straightforward to reference decisions across agents without qualifying by agent name.
- **Minimal disruption**: Only output paths change; no analytical logic, input formats, or behavioral guarantees are affected.
