# sedukopi-sales

Reusable, domain-agnostic foundation for spec-driven development using the OpenSpec methodology.

## Source of Truth

- Root routing rules: `AGENTS.md`
- OpenSpec methodology authority: `openspec/AGENTS.md`
- Living requirements library: `openspec/specs/`
- Format contract: `openspec/specs/spec-format/spec.md`
- Agent definitions: `.opencode/agents/`

## Template Structure

```text
sedukopi-sales/
├── AGENTS.md              # Agent mandate — injected on every interaction
├── README.md              # This file — project overview
├── .gitignore
├── .opencode/             # Agent configuration directory
│   ├── .gitignore
│   ├── agents/
│   │   ├── .gitkeep
│   │   └── openspec-agent.md  # Planning subagent definition
│   ├── package.json       # Plugin dependency declaration
│   └── package-lock.json
├── adr/
│   ├── .gitkeep
│   └── AGENTS.md          # ADR conventions
└── openspec/
    ├── AGENTS.md          # Complete methodology authority
    ├── specs/
    │   ├── spec-format/
    │   │   └── spec.md            # Format guardrail all specs must follow
    │   ├── service-capability-template/
    │   │   └── spec.md            # Template contract for service/operation capability specs
    │   └── archive-safety/
    │       └── spec.md            # Archive merge safety behavioral contract
    └── changes/
        ├── AGENTS.md       # Agent instructions for generating change proposals
        ├── .gitkeep
        └── archive/
            └── .gitkeep
```

## OpenSpec Model Used in This Template

1. Canonical specs live at `openspec/specs/<capability>/spec.md`.
2. New work starts as a change proposal at `openspec/changes/<change-id>/`.
3. Change proposals include `proposal.md`, `design.md`, `tasks.md`, and delta specs under `specs/<capability>/spec.md`.
4. Delta specs use only:
   - `## ADDED Requirements`
   - `## MODIFIED Requirements`
   - `## REMOVED Requirements`
5. After apply and verification, deltas are merged into canonical specs, then archived at `openspec/changes/archive/<YYYY-MM-DD-slug>/`.

## Spec Writing Rules

All canonical specs and deltas must follow `spec-format`:

- Use `SHALL` for mandatory behavior and `SHOULD` for recommendations.
- Every requirement has at least one `#### Scenario:` block.
- Scenario clauses use bullet format: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`.
- Canonical specs include `## Purpose`, `## Requirements`, `## Boundaries`, and `## Related Code`.

## How to Use This Template

1. Copy this repository as a starting point.
2. Keep `openspec/specs/spec-format/spec.md` as your cross-cutting format guardrail.
3. Create your domain capability specs using the section structure defined in `openspec/specs/service-capability-template/spec.md` (Input Contract, Output Contract, Failure Behavior, Quality Acceptance Criteria, Cross-Capability Dependency).
4. Add domain agent definitions to `.opencode/agents/` and register them in the domain agents table in `AGENTS.md`.
5. Invoke `@openspec-agent` — it reads `openspec/changes/AGENTS.md` and generates a new change directory under `openspec/changes/<change-id>/` with proposal, design, tasks, and delta specs.
6. Merge deltas carefully into `openspec/specs/`, then move completed changes into `openspec/changes/archive/`.

## Notes

- All methodology guidance is centralized in `openspec/AGENTS.md`.
