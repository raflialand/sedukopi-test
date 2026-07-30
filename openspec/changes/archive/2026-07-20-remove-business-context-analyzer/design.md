# Remove Business Context Analyzer — Design

## Overview

This change removes the `business-context-analyzer` domain agent from the project. The removal is a straightforward cleanup operation affecting three artifacts:

1. The subagent definition file in `.opencode/agents/`
2. The canonical capability spec in `openspec/specs/`
3. The agent registration entry in `AGENTS.md`

No replacement or migration is needed because no existing workflows depend on this agent. The removal is purely subtractive.

## Design Decisions

### Decision 1: Complete removal of the capability folder (not just the spec file)

**Choice**: Delete the entire `openspec/specs/business-context-analyzer/` directory including `spec.md`, rather than leaving an empty folder or a placeholder.
**Rationale**: The OpenSpec methodology states there is one spec per capability. If the capability no longer exists, its folder has no purpose. Leaving an empty folder would create dead structure. Removing the folder entirely is the cleanest option.

### Decision 2: Delta spec marks all requirements as REMOVED

**Choice**: The delta spec for `business-context-analyzer` will list all existing requirements under a single `## REMOVED Requirements` section, each with its full original text and a removal reason.
**Rationale**: Per `openspec/AGENTS.md`, a delta spec must contain only the changes. Since every requirement in the existing spec is being removed, the delta spec correctly contains only a single `## REMOVED Requirements` section with all 7 requirements. This provides the exact-match text needed for the archive merge step.

### Decision 3: No archiving needed for the deleted agent definition file

**Choice**: The `.opencode/agents/business-context-analyzer.md` file is deleted without a delta spec or archive entry.
**Rationale**: Agent definition files are implementation (HOW) artifacts, not spec artifacts. They are not governed by the OpenSpec lifecycle. The OpenSpec methodology only covers files under `openspec/`. The agent definition file can be safely deleted as part of the tasks.

## Target Structure

### Before

```
.opencode/agents/
└── business-context-analyzer.md    ← Subagent definition file

openspec/specs/
└── business-context-analyzer/
    └── spec.md                     ← Canonical capability spec

AGENTS.md                           ← Contains entry in Domain Agents table
```

### After

```
.opencode/agents/
                                    ← business-context-analyzer.md DELETED

openspec/specs/
                                    ← business-context-analyzer/ DELETED

AGENTS.md                           ← Domain Agents table entry REMOVED
```

## Edge Cases

- **No edge cases identified**: The removal is a clean delete of self-contained artifacts. No other files reference the agent definition file. The agent registration in `AGENTS.md` is a single table row that can be removed without affecting any other rows. The capability spec folder is isolated under `openspec/specs/` with no cross-references from other specs (confirmed by checking `## Related Code` sections in other specs).

## Affected Specs

| Spec | Change Type |
| ---- | ----------- |
| `specs/business-context-analyzer/spec.md` | REMOVED |
