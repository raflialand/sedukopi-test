# Add Profile Generator Agent — Design

## Overview

The `profile-generator` agent is a domain agent that sits downstream of `business-context-analyzer` and `docs-agent` in the analysis pipeline. It consumes their outputs (`docs/business-context/` and `docs/system-analysis-document/`) plus the original `datasets/`, and synthesizes them into higher-level business analysis artifacts:

- A single synthetic business profile describing the Indonesian business represented by the data
- A structured catalogue of business problems with complexity tiers and associated questions
- An Architecture Decision Record documenting synthesis decisions

The agent follows the same behavioral-pattern as existing domain agents: read inputs → analyze → write outputs. It does NOT modify any upstream artifacts.

## Design Decisions

### Decision 1: Per-Agent ADR Directory (`adr/profile-generator/`)

**Choice**: Use `adr/profile-generator/` for the profile-generator's ADRs rather than writing to `adr/docs-agent/` or `adr/` (global namespace).

**Rationale**: 
- The established pattern for domain agents is a per-agent ADR subdirectory (e.g., `adr/docs-agent/`).
- Writing to `adr/docs-agent/` would conflate two different agents' architectural decisions into one namespace, causing confusion and potential naming collisions.
- A dedicated `adr/profile-generator/` directory keeps each agent's ADRs organized and independently numbered.
- The `business-context-analyzer` uses the global `adr/` namespace because it was the first agent; new agents follow the subdirectory pattern for better isolation.

### Decision 2: Single Business Profile Per Run

**Choice**: Generate exactly one business profile per analysis run.

**Rationale**: 
- The user request explicitly states "Only one business profile."
- Multiple profiles from the same input set would be ambiguous and reduce clarity.
- If users need alternative profiles, they can re-run the agent with modified inputs.

### Decision 3: Business Problems Structured by Complexity (Beginner, Intermediate, Advanced)

**Choice**: Categorize business problems into three explicit complexity tiers with matching question difficulty.

**Rationale**:
- The user request explicitly requires this categorization.
- Complexity tiers make the output useful for different audiences (students, analysts, executives).
- Matching question complexity to problem complexity ensures internal consistency and progressive learning paths.

### Decision 4: Input Sources Include Both Raw Datasets and Upstream Documentation

**Choice**: Read from `datasets/`, `docs/business-context/`, and `docs/system-analysis-document/` as input sources.

**Rationale**:
- Raw datasets provide factual column names, relationships, and data distributions.
- Business context provides semantic column meanings, business rules, and data quality observations.
- System analysis provides architectural context, process flows, and entity relationship models.
- Combining all three yields richer, more accurate profiles and problems than any single source.

## Target Structure

```
├── AGENTS.md                                                         ← MODIFIED: add profile-generator to domain agents table
├── .opencode/agents/
│   ├── business-context-analyzer.md
│   ├── docs-agent.md
│   ├── openspec-agent.md
│   └── profile-generator.md                                         ← CREATED: agent definition
├── openspec/
│   ├── specs/
│   │   └── profile-generator/
│   │       └── spec.md                                              ← CREATED: capability spec (via archive merge)
│   └── changes/
│       └── add-profile-generator/                                   ← CREATED: this change proposal
│           ├── proposal.md
│           ├── design.md
│           ├── tasks.md
│           └── specs/profile-generator/spec.md                      ← CREATED: delta spec
```

After implementation (outputs created at runtime, not by this change):

```
├── docs/
│   ├── business-context/                                            ← unchanged (upstream)
│   ├── system-analysis-document/                                    ← unchanged (upstream)
│   ├── business-profile/
│   │   └── business-profile.md                                      ← GENERATED at runtime
│   └── business-problems/
│       └── business-problems.md                                      ← GENERATED at runtime
└── adr/
    └── profile-generator/
        └── ADR-001-profile-generator-synthesis-approach.md           ← GENERATED at runtime
```

## Edge Cases

- **Missing inputs**: If `datasets/`, `docs/business-context/`, or `docs/system-analysis-document/` is missing or empty, the agent SHALL produce output based on available sources and document the gaps in observations. It SHALL NOT halt with an error.
- **Corrupt files**: If an input file cannot be parsed, the agent SHALL skip it, continue processing remaining files, and note the failure in observations.
- **Minimal data**: If inputs contain too few entities to produce meaningful business problems, the agent SHALL generate a minimal profile and note the data sparsity in observations.
- **No relationships detected**: If upstream analysis found no entity relationships, the agent SHALL still produce a business profile but note that problem definitions may be limited.

## Affected Specs

| Spec                                          | Change Type |
| --------------------------------------------- | ----------- |
| `openspec/specs/profile-generator/spec.md`   | ADDED (new) |
