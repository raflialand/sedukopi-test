# Add Stakeholder Agent — Implementation Tasks

## Phase 1: Create Agent Definition

### Step 1.1: Create `.opencode/agents/stakeholder-agent.md`

Create the agent definition file for the `stakeholder-agent` domain agent, following the existing pattern from `docs-agent.md` and `profile-generator.md`.

The agent definition must include:
- Frontmatter with `description` and `mode: subagent`
- Purpose: roleplay as stakeholder for business needs discussion
- Inputs: business problems, business questions, system analysis documents
- Outputs: `docs/stakeholder-discuss/` discussion reports
- Behavior: persona construction, conversational discussion, report generation
- Boundaries: in scope (discussion, report writing) and out of scope (analysis, documentation modification)

**Verification**: The file exists at `.opencode/agents/stakeholder-agent.md` with frontmatter and all required sections.

---

### Step 1.2: Register agent in project `AGENTS.md`

Add the `stakeholder-agent` entry to the Domain Agents table in `AGENTS.md` (the project-level file).

Current Domain Agents table (last 3 rows):

```
| `business-context-analyzer` | Analyze raw datasets (`datasets/`) to extract business context into structured documentation (`business-context/`) and architecture decision records (`adr/`) |
| `docs-agent` | Analyze datasets (`datasets/`) and business context (`business-context/`) to produce system analysis documents with Mermaid diagrams (`docs/system-analysis-document/`) and architecture decision records (`adr/docs-agent/`) |
| `profile-generator` | Synthesize business profiles, problems, and questions from datasets and upstream analysis documentation |
```

New: Append a fourth row:

```
| `stakeholder-agent` | Roleplay as the business stakeholder to discuss business needs, clarify analytical requirements, and produce structured discussion reports (`docs/stakeholder-discuss/`) |
```

- **Old**: The Domain Agents table has 3 rows (business-context-analyzer, docs-agent, profile-generator).
- **New**: Add a fourth row for `stakeholder-agent`.

**Verification**: `AGENTS.md` contains a `stakeholder-agent` row in the Domain Agents table with a descriptive purpose.

---

## Phase 2: Create Output Directory

### Step 2.1: Create `docs/stakeholder-discuss/` directory with `.gitkeep`

Create the output directory for discussion session reports and add a `.gitkeep` placeholder to ensure the directory is tracked in version control.

```powershell
New-Item -ItemType Directory -Path "docs/stakeholder-discuss" -Force
New-Item -ItemType File -Path "docs/stakeholder-discuss/.gitkeep" -Force
```

**Verification**: `docs/stakeholder-discuss/.gitkeep` exists.

---

## Phase 3: Create Capability Spec (Delta)

### Step 3.1: Create `openspec/changes/add-stakeholder-agent/specs/stakeholder-agent/spec.md`

Write the delta spec for the new `stakeholder-agent` capability. Since this is a NEW capability, the delta spec contains only `## ADDED Requirements`.

The delta spec must cover:
- Reading business problems and business questions documentation for persona construction
- Reading system analysis document for architectural context
- Roleplaying as the stakeholder persona in conversational discussion
- Engaging in natural back-and-forth dialogue (not static Q&A)
- Writing structured discussion reports to `docs/stakeholder-discuss/`
- Handling missing or partial input documentation
- Respecting WHAT vs HOW separation

**Verification**: The delta spec exists at `openspec/changes/add-stakeholder-agent/specs/stakeholder-agent/spec.md` with all ADDED requirements populated with SHALL statements and GIVEN/WHEN/THEN/AND scenario blocks.

---

### Step 3.2: Validate the delta spec

Review the delta spec for compliance with `openspec/specs/spec-format/spec.md`:
- All requirements use `SHALL` for mandatory behavior
- Every requirement includes at least one `#### Scenario:` block
- Scenario clauses use bullet form: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`
- Only `## ADDED Requirements` section is present (no MODIFIED or REMOVED for a new capability)
- No implementation details (HOW) in spec requirements
- Boundaries and Related Code sections are present

**Verification**: The delta spec passes all format validation checks.

---

## Phase 4: Validate Complete Change Proposal

### Step 4.1: Verify all files exist and are populated

Check the change proposal directory has all required files with content:
- `openspec/changes/add-stakeholder-agent/proposal.md`
- `openspec/changes/add-stakeholder-agent/design.md`
- `openspec/changes/add-stakeholder-agent/tasks.md`
- `openspec/changes/add-stakeholder-agent/specs/stakeholder-agent/spec.md`

**Verification**: All four files exist with substantive content (no placeholders or "..."). The change proposal is ready for user review and approval.

---

## Summary of Changes

| Category                    | Before                                                    | After                                                   |
| --------------------------- | --------------------------------------------------------- | ------------------------------------------------------- |
| Agent definition            | (not present)                                              | `.opencode/agents/stakeholder-agent.md` — CREATED       |
| Agent registration          | `business-context-analyzer`, `docs-agent`, `profile-generator` in table | + `stakeholder-agent` row in Domain Agents table |
| Output directory            | (not present)                                              | `docs/stakeholder-discuss/.gitkeep` — CREATED            |
| Capability spec (canonical) | (not present)                                              | `openspec/specs/stakeholder-agent/spec.md` — CREATED (via archive) |
| Delta spec                  | (not present)                                              | `openspec/changes/add-stakeholder-agent/specs/stakeholder-agent/spec.md` — CREATED |
| Change proposal             | (not present)                                              | `openspec/changes/add-stakeholder-agent/{proposal,design,tasks}.md` — CREATED |
