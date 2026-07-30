# Add Stakeholder Agent — Design

## Overview

The `stakeholder-agent` is a domain agent that roleplays as the business stakeholder who originally authored the business questions in `docs/business-questions/business-questions.md`. It serves as an interactive conversational layer between the project's static documentation and a data analyst seeking to validate or clarify business requirements.

The agent sits as a cross-cutting capability — it reads existing documentation outputs (business problems, business questions, system analysis) and engages in dialogue rather than producing a one-shot analytical output. The discussion session report is written only after the conversation reaches a natural conclusion, triggered either by user signal or by reaching discussion objectives.

Unlike other domain agents that follow a read-analyze-write pipeline, the stakeholder-agent follows a read-persona-discuss-report loop:

1. **Persona construction**: Read documentation to build a consistent stakeholder persona
2. **Conversation**: Engage in back-and-forth dialogue with the user
3. **Report generation**: When the discussion concludes, summarize the session to `docs/stakeholder-discuss/`

## Design Decisions

### Decision 1: Persona Derived from Business Questions and Problems Documentation

**Choice**: The stakeholder persona is constructed from `docs/business-questions/business-questions.md` (the questions themselves, their categorization, and expected business value) and `docs/business-problems/business-problems.md` (the problems, their severity, and root causes).

**Rationale**:
- The persona must be grounded in documented business context, not fabricated independently.
- The business questions document represents the stakeholder's actual authored concerns — making it the most authentic source for the persona.
- The business problems document provides the "why" behind the questions, enabling deeper discussion.
- System analysis context provides architectural grounding for operational and technical discussions.

### Decision 2: Conversational (Not Document-Generation) Primary Mode

**Choice**: The primary mode of the agent is conversational back-and-forth with the user, not generating a static document. The discussion report is a byproduct of the conversation.

**Rationale**:
- The user requirement explicitly states "engages in natural, conversational discussion — not just returning a static document."
- A roleplaying agent that only returns a pre-packaged document would fail to serve the clarification and validation purpose.
- Conversation enables the analyst to probe, rephrase, and explore edge cases that static documentation cannot address.

### Decision 3: Report Written on Conclusion Signal

**Choice**: The discussion report is written to `docs/stakeholder-discuss/` only when the conversation reaches a natural conclusion, triggered by:
- The user explicitly stating they are done
- The agent determining that all discussed topics have been sufficiently covered
- The conversation reaching a natural stopping point (e.g., agreed next steps)

**Rationale**:
- Writing intermediate reports would fragment the discussion record.
- The report should capture the full arc of the conversation, not partial snapshots.
- A conclusion trigger ensures reports are complete and coherent.

### Decision 4: Single Output Directory with Timestamped Reports

**Choice**: All discussion reports are written to `docs/stakeholder-discuss/` with a filename reflecting the session date and topic.

**Rationale**:
- Following the pattern of other domain agents (e.g., `docs/system-analysis-document/`, `docs/business-context/`).
- Timestamped filenames prevent overwriting previous sessions and build an audit trail.
- Reports are plain Markdown for readability and version control compatibility.

### Decision 5: Domain Agent (Not OpenSpec Agent)

**Choice**: The stakeholder-agent is registered as a domain agent, NOT an OpenSpec agent.

**Rationale**:
- The agent executes conversational tasks (discussion, report generation), not OpenSpec planning.
- Per the project `AGENTS.md` rule: "Domain agents are NOT OpenSpec agents — They never create change proposals."
- The agent's behavior matches existing domain agents (read inputs, produce outputs) but with an interactive conversation phase added.

## Target Structure

```
├── AGENTS.md                                                         ← MODIFIED: add stakeholder-agent to domain agents table
├── .opencode/agents/
│   ├── business-context-analyzer.md
│   ├── docs-agent.md
│   ├── openspec-agent.md
│   ├── profile-generator.md
│   └── stakeholder-agent.md                                         ← CREATED: agent definition
├── docs/
│   └── stakeholder-discuss/
│       └── .gitkeep                                                 ← CREATED: output directory placeholder
└── openspec/
    ├── specs/
    │   └── stakeholder-agent/
    │       └── spec.md                                              ← CREATED: capability spec (via archive merge)
    └── changes/
        └── add-stakeholder-agent/                                   ← CREATED: this change proposal
            ├── proposal.md
            ├── design.md
            ├── tasks.md
            └── specs/stakeholder-agent/spec.md                      ← CREATED: delta spec
```

## Edge Cases

- **Missing business questions doc**: If `docs/business-questions/business-questions.md` does not exist, the agent SHALL inform the user that the persona cannot be constructed and SHALL NOT proceed with roleplaying until the document is available.
- **Missing business problems doc**: If `docs/business-problems/business-problems.md` does not exist, the agent SHALL construct the persona from business questions alone and note the omission during discussion.
- **Missing system analysis doc**: If `docs/system-analysis-document/sedukopi-system-analysis.md` does not exist, the agent SHALL proceed with business knowledge only and note the absence.
- **Empty discussion**: If the user initiates a session but asks no substantive questions, the agent SHALL still write a minimal report documenting that the session occurred with no topics discussed.
- **Multiple sessions**: If the agent is invoked multiple times, each session SHALL produce its own timestamped report. Previous session reports SHALL NOT be modified.
- **Off-topic questions**: If the user asks questions unrelated to the business domain, the agent SHALL gently steer the conversation back to the documented business context.

## Affected Specs

| Spec                                        | Change Type |
| ------------------------------------------- | ----------- |
| `openspec/specs/stakeholder-agent/spec.md` | ADDED (new) |
