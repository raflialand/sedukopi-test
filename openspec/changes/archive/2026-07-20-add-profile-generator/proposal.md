# Add Profile Generator Agent

## Problem Statement

The project currently has two domain agents — `business-context-analyzer` (business context documentation) and `docs-agent` (system analysis documentation) — that analyze datasets and produce upstream documentation. However, there is no automated capability to synthesize those outputs into a cohesive business profile, identify business problems with structured complexity levels, and generate corresponding business questions.

Currently, if a user wants to:
- Understand what business the datasets represent (profile synthesis)
- Identify what problems the business faces (problem discovery)
- Get starter questions at different skill levels (question generation)

...they must manually read the business context and system analysis documents and perform this synthesis themselves. This is time-consuming, lacks standardization, and produces inconsistent results.

## Proposed Solution

Introduce a new domain agent called `profile-generator` that reads outputs from the existing upstream agents (`business-context-analyzer` → `docs/business-context/`, `docs-agent` → `docs/system-analysis-document/`) plus the raw `datasets/`, and generates:

1. A single fake business profile describing the Indonesian business represented by the data (written in English).
2. A structured set of business problems categorized by complexity (beginner, intermediate, advanced), each with corresponding business questions.
3. An Architecture Decision Record documenting the synthesis decisions.

The agent sits downstream of the existing agents in the analysis pipeline, consuming their outputs to produce higher-level artifacts.

## Scope

### In scope

- Creating the `profile-generator` capability spec in `openspec/specs/profile-generator/spec.md`
- Creating the agent definition in `.opencode/agents/profile-generator.md`
- Registering the agent in `AGENTS.md` (main project) under the Domain Agents table
- Generating a business profile (`docs/business-profile/business-profile.md`) — one synthetic Indonesian business described in English
- Generating business problems (`docs/business-problems/business-problems.md`) with three complexity tiers (beginner, intermediate, advanced)
- Generating business questions for each problem, matching its complexity level
- Generating ADRs in `adr/profile-generator/` documenting analytical and synthesis decisions
- Gracefully handling missing or partial upstream inputs

### Out of scope

- Modifying source data in `datasets/`
- Modifying existing business context or system analysis documents
- Executing OpenSpec planning or methodology tasks
- Connecting to external databases or APIs
- Validating or executing the generated business questions (question answering)
- Generating interactive dashboards or visualizations
- Producing more than one business profile per analysis run

## Capabilities

### New Capabilities

- `profile-generator` — New capability governed by `openspec/specs/profile-generator/spec.md`

### Modified Capabilities

- None (new capability, no existing specs modified)

## Value Proposition

After this change, the analysis pipeline from raw datasets to business insight will be complete:

```
datasets/ → business-context-analyzer → docs/business-context/
         → docs-agent                 → docs/system-analysis-document/
                                        ↓
                                     profile-generator → docs/business-profile/
                                                       → docs/business-problems/
                                                       → adr/profile-generator/
```

Users will get a turnkey business profile and structured problem/question catalogue from their raw dataset files, eliminating manual synthesis and reducing time-to-insight. This makes the project more valuable as a reusable business analysis foundation.
