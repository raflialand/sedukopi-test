# AGENTS.md — sedukopi-sales

This file is the primary instruction surface for agents contributing to this project. It is injected into context on every interaction.

## Project Identity

sedukopi-sales is a reusable, domain-agnostic foundation for spec-driven development using the OpenSpec methodology.

## Intent Classification

Before acting on any user request, classify the intent into one of three categories:

| Intent    | Signals                                                                                                          | Action                                                       |
| --------- | ---------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------ |
| **Planning**  | "create a change plan", "propose", "formalize", "spec this out", adding/modifying agents or project capabilities | Delegate to `@openspec-agent`                                  |
| **Execution** | "run @<agent>", "generate docs", "analyze", "build", direct tasks with concrete inputs/outputs                   | Execute directly (or delegate to the named agent)     |
| **Ambiguous** | Unclear whether planning or execution                                                                            | Ask: "Is this planning (OpenSpec) or execution (do it now)?" |

**Critical rule**: Domain/execution agents are NOT OpenSpec agents. They execute their defined tasks directly. They SHALL NOT create OpenSpec change proposals. If planning is needed, let the main agent delegate to `@openspec-agent`.

## Agent Routing

When the intent is planning, the main agent SHALL delegate to `@openspec-agent`. When the intent is execution, the main agent SHALL delegate to the named agent or execute the task directly.

### Planning agents

| Agent          | Purpose                                                 |
| -------------- | ------------------------------------------------------- |
| `openspec-agent` | Formalize plans using the OpenSpec methodology |

### Domain agents

Domain agents are project-specific. Add agent definitions to `.opencode/agents/` and register them in this table.

| Agent | Purpose |
| ----- | ------- |
| `business-context-analyzer` | Analyze raw datasets (`data/01-raw/`) to extract business context into structured documentation (`docs/01-business-context/`) and architecture decision records (`adr/01-business-context-analyzer/`) |
| `docs-agent` | Analyze datasets (`data/01-raw/`) and business context (`docs/01-business-context/`) to produce system analysis documents with Mermaid diagrams (`docs/02-system-analysis-document/`) and architecture decision records (`adr/02-docs-agent/`) |
| `profile-generator` | Synthesize business profiles, problems, and questions from datasets and upstream analysis documentation |
| `stakeholder-agent` | Roleplay as the business stakeholder to discuss business needs, clarify analytical requirements, and produce structured discussion reports (`docs/08-stakeholder-discuss/`) |

## Directory Write Rules

| Context                    | Allowed writes                                                                 |
| -------------------------- | ------------------------------------------------------------------------------ |
| Planning (`@openspec-agent`) | `openspec/changes/<change-id>/` ONLY (Phase 1), then approved dirs (Phase 2)     |
| Execution (domain agents)  | Agent-defined output directories only                                          |
| Execution (main agent)     | Any file (respect `.gitignore`)                                                  |

## Directory Map

```
├── AGENTS.md              # This file — intent routing and agent registry
├── README.md              # Project overview and setup
├── .gitignore
│
├── .opencode/             # Agent configuration directory
│   └── agents/            # Agent definitions for all agents
│
├── adr/                   # Architecture Decision Records
│   └── AGENTS.md          # ADR conventions and template
│
└── openspec/
    ├── AGENTS.md          # Complete OpenSpec methodology (loaded by openspec-agent only)
    ├── specs/             # Canonical capability specifications
    └── changes/           # Active and archived change proposals
```

## Key Rules

1. **Classify intent first** — Planning or execution? Route accordingly.
2. **Domain agents are NOT OpenSpec agents** — They never create change proposals.
3. **OpenSpec is for project capabilities, not for data or document tasks.**
4. **Read `openspec/specs/` before proposing changes** to existing capabilities.
5. **OpenSpec methodology** — The full lifecycle, format rules, and archive safety are documented in `openspec/AGENTS.md` and are loaded only by `@openspec-agent`.
