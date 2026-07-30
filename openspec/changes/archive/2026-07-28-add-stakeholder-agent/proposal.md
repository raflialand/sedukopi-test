# Add Stakeholder Agent

## Problem Statement

The current analysis pipeline produces structured documentation from raw datasets — business context, system analysis documents, business problems, and business questions. However, there is no mechanism for a data analyst to discuss these findings with the business stakeholder who originally authored the business questions.

Currently, if a data analyst wants to:
- Clarify the intent behind a business question
- Discuss prioritization of business problems
- Explore the business context behind specific analytical requirements
- Get stakeholder perspective on data quality or analytical approach

...they must either (a) rely on static documentation alone, (b) schedule a real meeting with the stakeholder, or (c) make assumptions about business intent. Options (a) and (c) risk misalignment; option (b) introduces scheduling delays and depends on stakeholder availability.

A roleplaying stakeholder agent bridges this gap by providing an always-available, conversational interface to the business perspective captured in the project's documentation.

## Proposed Solution

Introduce a new domain agent called `stakeholder-agent` that roleplays as the business stakeholder who originally wrote the business questions in `docs/business-questions/business-questions.md`. The agent:

1. Loads business problems and business questions documentation to build its stakeholder persona
2. Loads the system analysis document for architectural context
3. Engages the user (the data analyst) in a natural, back-and-forth discussion about business needs, priorities, and context
4. After the discussion concludes, writes a structured discussion session report to `docs/stakeholder-discuss/`

The agent serves as a conversational bridge between static documentation and live stakeholder interaction, enabling analysts to validate their understanding before proceeding with analysis.

## Scope

### In scope

- Creating the `stakeholder-agent` capability spec in `openspec/specs/stakeholder-agent/spec.md`
- Creating the agent definition in `.opencode/agents/stakeholder-agent.md`
- Registering the agent in `AGENTS.md` (main project) under the Domain Agents table
- Creating the `docs/stakeholder-discuss/` output directory with a `.gitkeep` placeholder
- Defining the discussion protocol: persona construction, conversation flow, report triggers
- Defining the discussion session report format (structured Markdown output)
- Gracefully handling missing or partial input documentation

### Out of scope

- Modifying source documentation in `docs/business-problems/`, `docs/business-questions/`, or `docs/system-analysis-document/`
- Executing OpenSpec planning or methodology tasks
- Connecting to external databases, APIs, or live stakeholder communication channels
- Answering analytical questions with data queries (domain of data analyst tools)
- Validating the accuracy of the roleplayed stakeholder persona against real stakeholders
- Generating visualizations, dashboards, or other analytical outputs

## Capabilities

### New Capabilities

- `stakeholder-agent` — New capability governed by `openspec/specs/stakeholder-agent/spec.md`

### Modified Capabilities

- None (new capability, no existing specs modified)

## Value Proposition

After this change, the analysis pipeline gains an interactive layer:

```
Static docs (business problems, questions, system analysis)
        │
        ▼
┌──────────────────┐
│ stakeholder-agent │ ◄──── Data analyst asks questions
│ (roleplays as     │        converses, clarifies intent
│  stakeholder)     │ ────► docs/stakeholder-discuss/<report>.md
└──────────────────┘
```

Data analysts gain the ability to:
- Clarify ambiguous requirements without scheduling real meetings
- Validate analytical approach against stakeholder intent before building queries
- Document the discussion outcomes for audit trail and knowledge sharing
- Reduce misinterpretation risk in early analysis phases

This makes the project more valuable as a reusable analysis foundation by adding a conversational validation layer between documentation and execution.
