# Update Business Context Analyzer Output Paths — Implementation Tasks

## Phase 1: Update Agent Definition

### Step 1.1: Update Outputs section in agent definition

Update the Outputs section of `.opencode/agents/business-context-analyzer.md` to use new paths.

- **Old**: `- `business-context/*.md` — Structured business context report with Purpose, Columns (with semantics), Relationships, Business Rules, and Data Quality Observations`
- **New**: `- `docs/business-context/*.md` — Structured business context report with Purpose, Columns (with semantics), Relationships, Business Rules, and Data Quality Observations`

- **Old**: `- `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` — Architecture Decision Record per the `adr/AGENTS.md` template`
- **New**: `- `adr/ADR-{NNN}-{slug}.md` — Architecture Decision Record per the `adr/AGENTS.md` template`

**Verification**: Read `.opencode/agents/business-context-analyzer.md` and confirm both output paths are updated.

### Step 1.2: Update Behavior section in agent definition

Update step 4 and step 5 in the Behavior section to reference new paths.

- **Old**: `4. Generate a structured Markdown report to `business-context/` summarizing the analysis.`
- **New**: `4. Generate a structured Markdown report to `docs/business-context/` summarizing the analysis.`

- **Old**: `5. Generate an ADR to `adr/business-context-analyzer/` documenting analytical decisions.`
- **New**: `5. Generate an ADR to `adr/` documenting analytical decisions.`

**Verification**: Read `.opencode/agents/business-context-analyzer.md` and confirm both behavior steps reference the new paths.

## Phase 2: Update ADR Conventions

### Step 2.1: Update naming convention in adr/AGENTS.md

Update the Naming Convention section of `adr/AGENTS.md` to reflect the flat namespace and global numbering.

- **Old**: 
  `````
  adr/{agent-name}/ADR-{NNN}-{slug}.md

  - `{agent-name}`: the name of the agent that created the ADR, matching its `.opencode/agents/` filename (e.g. `my-agent`)
  - `{NNN}`: zero-padded sequential number scoped to the agent directory (e.g. `001`, `012`). Each agent maintains its own sequence.
  - `{slug}`: lowercase kebab-case description (e.g. `adopt-postgres-for-persistence`)
  `````
- **New**:
  `````
  adr/ADR-{NNN}-{slug}.md

  - `{NNN}`: zero-padded sequential number (e.g. `001`, `012`) scoped globally across all ADRs in the `adr/` directory. Each new ADR uses the next available number after the highest existing number.
  - `{slug}`: lowercase kebab-case description (e.g. `adopt-postgres-for-persistence`)
  `````

**Verification**: Read `adr/AGENTS.md` and confirm the naming convention no longer includes `{agent-name}` and states global numbering.

## Phase 3: Move Existing ADR

### Step 3.1: Move ADR-001 to flat adr/ directory

Move the existing ADR from its agent-scoped subfolder to the top-level `adr/` directory.

```
git mv adr/business-context-analyzer/ADR-001-dataset-analysis-methodology.md adr/ADR-001-dataset-analysis-methodology.md
```

If git is not used, use the filesystem equivalent:
```
Move-Item -LiteralPath "adr/business-context-analyzer/ADR-001-dataset-analysis-methodology.md" -Destination "adr/ADR-001-dataset-analysis-methodology.md"
```

**Verification**: Confirm `adr/ADR-001-dataset-analysis-methodology.md` exists and is readable.

### Step 3.2: Remove empty agent-scoped ADR directory

Remove the now-empty `adr/business-context-analyzer/` directory.

```
Remove-Item -LiteralPath "adr/business-context-analyzer" -Recurse
```

**Verification**: Confirm `adr/business-context-analyzer/` no longer exists (only `adr/AGENTS.md`, `.gitkeep`, and `ADR-001-*.md` remain).

## Phase 4: Validation

### Step 4.1: Verify all file changes

Run a diff or manual review to confirm all changes are consistent.

- `.opencode/agents/business-context-analyzer.md` — all `business-context/` references changed to `docs/business-context/`, all `adr/business-context-analyzer/` references changed to `adr/`
- `adr/AGENTS.md` — naming convention changed from `adr/{agent-name}/ADR-{NNN}-{slug}.md` to `adr/ADR-{NNN}-{slug}.md`, numbering changed from per-agent to global
- `adr/ADR-001-dataset-analysis-methodology.md` — exists at new location
- `adr/business-context-analyzer/` — no longer exists

**Verification**: All four conditions above are satisfied.

## Summary of Changes

| Category               | Before                                                  | After                                                 |
| ---------------------- | ------------------------------------------------------- | ----------------------------------------------------- |
| Agent definition (Outputs) | `business-context/*.md`                             | `docs/business-context/*.md`                          |
| Agent definition (Outputs) | `adr/business-context-analyzer/ADR-{NNN}-{slug}.md` | `adr/ADR-{NNN}-{slug}.md`                             |
| Agent definition (step 4)  | Generate report to `business-context/`               | Generate report to `docs/business-context/`           |
| Agent definition (step 5)  | Generate ADR to `adr/business-context-analyzer/`     | Generate ADR to `adr/`                                |
| ADR naming convention      | `adr/{agent-name}/ADR-{NNN}-{slug}.md`               | `adr/ADR-{NNN}-{slug}.md`                             |
| ADR numbering scope        | Per-agent sequence                                     | Global sequence                                       |
| Existing ADR-001 location  | `adr/business-context-analyzer/ADR-001-*.md`          | `adr/ADR-001-*.md`                                    |
| Empty directory            | `adr/business-context-analyzer/`                       | *(removed)*                                           |
