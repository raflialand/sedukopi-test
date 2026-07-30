# Add Profile Generator Agent — Implementation Tasks

## Phase 1: Create Agent Definition

### Step 1.1: Create `.opencode/agents/profile-generator.md`

Create the agent definition file for the `profile-generator` domain agent, following the existing pattern from `docs-agent.md` and `business-context-analyzer.md`.

**File**: `.opencode/agents/profile-generator.md`

**Verification**: The file exists at `.opencode/agents/profile-generator.md` with frontmatter (`description`, `mode: subagent`) and the sections: Purpose, Inputs, Outputs, Behavior, Boundaries.

---

### Step 1.2: Register agent in project `AGENTS.md`

Add the `profile-generator` entry to the Domain Agents table in `AGENTS.md` (the project-level file, not the openspec methodology file).

- **Old**: The Domain Agents table currently lists `business-context-analyzer` and `docs-agent`.
- **New**: Add a third row for `profile-generator` with purpose: "Synthesize business profiles, problems, and questions from datasets and upstream analysis documentation."

**Verification**: `AGENTS.md` contains a `profile-generator` row in the Domain Agents table with a descriptive purpose.

---

## Phase 2: Create Capability Spec (Delta)

### Step 2.1: Create `openspec/changes/add-profile-generator/specs/profile-generator/spec.md`

Write the delta spec for the new `profile-generator` capability. Since this is a NEW capability, the delta spec contains only `## ADDED Requirements`.

The delta spec must cover:
- Reading supported input sources (datasets/ as .csv/.xlsx, business-context/ and system-analysis-document/ as .md)
- Generating a single business profile (Indonesian business, written in English)
- Defining business problems categorized by complexity (beginner, intermediate, advanced)
- Generating business questions per problem matching the problem's complexity level
- Producing output files (`docs/business-profile/`, `docs/business-problems/`)
- Producing an ADR in `adr/profile-generator/`
- Handling missing or partial inputs gracefully
- Respecting WHAT vs HOW separation

**Verification**: The delta spec exists at `openspec/changes/add-profile-generator/specs/profile-generator/spec.md` with all ADDED requirements populated with SHALL statements and GIVEN/WHEN/THEN/AND scenario blocks.

---

### Step 2.2: Validate the delta spec

Review the delta spec for compliance with `openspec/specs/spec-format/spec.md`:
- All requirements use `SHALL` for mandatory behavior
- Every requirement includes at least one `#### Scenario:` block
- Scenario clauses use bullet form: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`
- Only `## ADDED Requirements` section is present (no MODIFIED or REMOVED for a new capability)
- No implementation details (HOW) in spec requirements
- Boundaries and Related Code sections are present

**Verification**: The delta spec passes all format validation checks.

---

## Phase 3: Validate Complete Change Proposal

### Step 3.1: Verify all files exist and are populated

Check the change proposal directory has all required files with content:
- `openspec/changes/add-profile-generator/proposal.md`
- `openspec/changes/add-profile-generator/design.md`
- `openspec/changes/add-profile-generator/tasks.md`
- `openspec/changes/add-profile-generator/specs/profile-generator/spec.md`

**Verification**: All four files exist with substantive content (no placeholders or "..."). The change proposal is ready for user review and approval.

---

## Summary of Changes

| Category                    | Before                                                | After                                               |
| --------------------------- | ----------------------------------------------------- | --------------------------------------------------- |
| Agent definition            | (not present)                                         | `.opencode/agents/profile-generator.md` — CREATED   |
| Agent registration          | `business-context-analyzer`, `docs-agent` in table    | + `profile-generator` row in Domain Agents table    |
| Capability spec (canonical) | (not present)                                         | `openspec/specs/profile-generator/spec.md` — CREATED (via archive) |
| Delta spec                  | (not present)                                         | `openspec/changes/add-profile-generator/specs/profile-generator/spec.md` — CREATED |
| Change proposal             | (not present)                                         | `openspec/changes/add-profile-generator/{proposal,design,tasks}.md` — CREATED |
