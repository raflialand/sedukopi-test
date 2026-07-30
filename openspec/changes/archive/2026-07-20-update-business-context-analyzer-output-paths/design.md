# Update Business Context Analyzer Output Paths — Design

## Overview

This change updates two output paths in the business-context-analyzer agent. It is a pure path-renaming operation with no behavioral or analytical changes. The approach is:

1. **Business context report**: Change the target directory from `business-context/` (project root) to `docs/business-context/` (under the existing `docs/` parent). The `docs/` directory already exists and contains `system-analysis-document/`, making this a natural fit.
2. **Architecture Decision Record**: Change the ADR target path from `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` to `adr/ADR-{NNN}-{slug}.md`, removing the agent-scoped subfolder. ADR numbering becomes global across all ADRs in `adr/`, rather than per-agent.
3. **ADR conventions**: Update `adr/AGENTS.md` to reflect the new flat naming convention with global numbering.
4. **Existing ADR**: Move `adr/business-context-analyzer/ADR-001-dataset-analysis-methodology.md` to `adr/ADR-001-dataset-analysis-methodology.md` and remove the now-empty subdirectory.

All other requirements (reading datasets, deriving semantics, detecting relationships, handling large files, spec format compliance) remain unchanged.

## Design Decisions

### Decision 1: Business context output moves under `docs/`

**Choice**: Change the output path from `business-context/` to `docs/business-context/`.

**Rationale**: The `docs/` directory is the established home for documentation outputs — the docs-agent already writes to `docs/system-analysis-document/`. Placing business context reports under `docs/business-context/` creates a consistent documentation hierarchy. The subfolder name `business-context/` is preserved as a child of `docs/` to maintain semantic clarity and avoid naming collisions with other doc types.

### Decision 2: ADRs use a flat namespace in `adr/`

**Choice**: Remove the agent-scoped subfolder (`adr/{agent-name}/`) and place all ADRs directly in `adr/` with global sequential numbering.

**Rationale**: ADRs are architectural decisions that often span or relate across agents. A flat namespace with global numbering makes it easier to:
- Browse all decisions in a single directory without navigating subfolders
- Cross-reference decisions across agents using simple `ADR-{NNN}` references
- Avoid duplicate numbers when multiple agents create ADRs independently

The numbering now increments based on the highest existing number across all `adr/ADR-{NNN}-*.md` files, rather than per-agent counters.

### Decision 3: Keep the existing ADR template and lifecycle unchanged

**Choice**: Only the naming convention and numbering scope change; the ADR template (Status, Context, Decision, Consequences) and lifecycle (Draft, Proposed, Accepted, Deprecated, Superseded) remain as defined in `adr/AGENTS.md`.

**Rationale**: The template and lifecycle are well-established patterns. Changing output paths does not require redefining how ADRs are structured or how they flow through their lifecycle.

## Target Structure

```
Current:                                     Proposed:
├── adr/                                     ├── adr/
│   ├── AGENTS.md                            │   ├── AGENTS.md              ← MODIFIED: naming convention
│   ├── .gitkeep                             │   ├── .gitkeep
│   └── business-context-analyzer/           │   ├── ADR-001-dataset-analysis-methodology.md  ← MOVED from subdir
│       └── ADR-001-dataset-analysis-        │   └── (business-context-analyzer/)  ← REMOVED (empty)
│           methodology.md                   │
├── business-context/                        ├── docs/
│   └── *.md                                 │   ├── business-context/      ← MOVED from root
│                                            │   │   └── *.md
│                                            │   └── system-analysis-document/
│                                            │       └── ...
├── .opencode/agents/                        ├── .opencode/agents/
│   └── business-context-analyzer.md         │   └── business-context-analyzer.md  ← MODIFIED: output paths
└── openspec/specs/                          └── openspec/specs/
    └── business-context-analyzer/               └── business-context-analyzer/
        └── spec.md                                  └── spec.md              ← MODIFIED: requirement paths
```

| File                                   | Operation  | Description                                      |
| -------------------------------------- | ---------- | ------------------------------------------------ |
| `.opencode/agents/business-context-analyzer.md` | MODIFIED | Update Outputs and Behavior sections with new paths |
| `openspec/specs/business-context-analyzer/spec.md` | MODIFIED | Update "Produce Business Context Output" and "Produce Architecture Decision Record" requirements; update Boundaries |
| `adr/AGENTS.md`                        | MODIFIED | Update naming convention and numbering rules      |
| `adr/business-context-analyzer/ADR-001-...` | MOVED    | Move to `adr/ADR-001-dataset-analysis-methodology.md` |
| `adr/business-context-analyzer/`       | REMOVED   | Delete empty directory after moving ADR           |
| `business-context/`                    | RETAINED  | Old output location; newly generated reports go to `docs/business-context/` |

## Edge Cases

- **Case 1**: Existing ADR numbering conflict — The existing ADR-001 was scoped to `adr/business-context-analyzer/`. After moving to `adr/`, it becomes ADR-001 globally. Future ADRs from any agent must use the next available number in the global `adr/` namespace, regardless of which agent creates them.
  - **Handling**: The existing ADR retains its number (001) when moved. There is no conflict since no other ADR-001 exists in `adr/`. The numbering rule in `adr/AGENTS.md` is updated to specify global sequential numbering.
- **Case 2**: The `docs/` directory already exists (with `system-analysis-document/`) but `docs/business-context/` does not — the agent's "Output directory creation" scenario handles this by creating the path at runtime.
  - **Handling**: The "Output directory creation" scenario already covers this behavior (create if missing). Only the path reference changes.
- **Case 3**: Existing `business-context/` directory at root still contains old reports — these are not deleted as part of this change. New runs write to `docs/business-context/`.
  - **Handling**: This is an intentional out-of-scope concern. The root `business-context/` can be cleaned up manually or in a follow-up change. The agent only writes to the new path.
- **Case 4**: The docs-agent also writes ADRs to `adr/docs-agent/` — this change does not affect that path. The ADR convention change is applied to `adr/AGENTS.md` but the docs-agent's spec still references its own subfolder.
  - **Handling**: The docs-agent ADR paths are out of scope for this proposal. A separate change can unify all ADR paths under the new convention.

## Affected Specs

| Spec                                          | Change Type |
| --------------------------------------------- | ----------- |
| `specs/business-context-analyzer/spec.md`     | MODIFIED    |
| `specs/adr/spec.md`                           | MODIFIED    |
