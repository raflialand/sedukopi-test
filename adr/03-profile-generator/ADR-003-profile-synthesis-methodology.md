# ADR-003: Profile Synthesis Methodology

## Status

Accepted

## Context

The `profile-generator` agent is responsible for synthesizing business profiles, problems, questions, and stakeholder analysis from upstream inputs: raw datasets (CSV), business context reports, and system analysis documents. The key challenge is transforming fragmented operational data into coherent, actionable business intelligence documents that serve multiple audiences — from executives to outlet managers.

### Input Sources

1. **Datasets** (`datasets/`): 5 CSV files — outlets (21 rows), staff (121 rows), menu_items (81 rows), orders (5,001 rows), order_details (8,124 rows)
2. **Business Context Report** (`docs/01-business-context/business-context-report.md`): 240 lines covering entity semantics, relationships, business rules, data quality
3. **System Analysis Document** (`docs/02-system-analysis-document/sedukopi-system-analysis.md`): 610 lines with C4 diagrams, flowcharts, ERD, architecture observations, 10 recommendations

### Constraints

- All outputs must be grounded in actual data, not hypothetical scenarios
- Documents must serve different stakeholders (executives, managers, analysts)
- Business questions must be SQL-executable against the existing data model
- Problems must be severity-ranked and dependency-mapped
- Output must be in English, describing an Indonesian business context

## Decision

We have adopted a **four-document synthesis methodology** with distinct purposes, audiences, and analytical depths:

### 1. `business-profile.md` — The "What & Why"

**Purpose:** Provide a comprehensive, narrative-driven overview of the business — its identity, operations, performance, and strategic position.

**Methodology:**
- **Top-down structuring**: Start with company identity → outlet network → product mix → customer segments → operations → strategy
- **Data triangulation**: Merge three separate analysis views (raw data stats, business context semantics, system architecture) into a unified narrative
- **Gap flagging**: Explicitly note data limitations (e.g., "no customer dimension exists") throughout — this builds credibility and sets context for problem identification
- **Competitive positioning**: Benchmarks Sedukopi against segment peers using observable data attributes (menu breadth, digital adoption, outlet count)

### 2. `business-problems.md` — The "What's Wrong"

**Purpose:** Catalog structured business problems with severity, root cause analysis, and dependency mapping.

**Methodology:**
- **Domain-based taxonomy**: Problems organized by Operations, Sales & Revenue, Staff, Menu/Product, Technology — mirroring standard organizational structures
- **Severity classification**: High = revenue-impacting or strategic; Medium = efficiency or growth; Low = technical debt or nice-to-have
- **Evidence sourcing**: Every problem statement cites specific data points (e.g., "84.1% digital payment" vs. "no CRM" = high severity gap)
- **Dependency graph**: Problems linked in a directed graph showing causal chains — critical path analysis identifies highest-leverage interventions
- **Action categorization**: Quick wins, medium-term initiatives, and strategic bets with timeline estimates

### 3. `business-questions.md` — The "What to Ask"

**Purpose:** Provide an actionable question bank that bridges business problems to data analysis execution.

**Methodology:**
- **4-Type framework**: Descriptive (what happened), Diagnostic (why), Predictive (what will), Prescriptive (what should)
- **SQL-first approach**: Every question includes executable SQL queries against the actual data model — no theoretical questions
- **Value classification**: Each question tagged with expected business value (Low/Medium/High)
- **Coverage target**: Minimum 30 questions across all domains; achieved 32 with 10 descriptive, 10 diagnostic, 6 predictive, 6 prescriptive
- **Complexity progression**: Questions range from single-table beginner queries to multi-step advanced analytical patterns

### 4. `stakeholder-analysis.md` — The "Who Cares"

**Purpose:** Map every stakeholder's relationship to the data system — their goals, pains, needs, and power.

**Methodology:**
- **Broad identification**: 18 stakeholders identified across internal and external categories
- **Persona depth**: Each stakeholder has documented goals, pain points, and information needs with current-state vs. desired-state analysis
- **Power/Interest grid**: Quadrant-based mapping (4-square) with engagement strategy per quadrant
- **Gap quantification**: "What they need" vs. "What exists" with priority (P0/P1/P2) — reveals the highest-ROI data products
- **Conflict mapping**: Identifies where stakeholder interests diverge and suggests resolution approaches

### Cross-Document Design Principles

| Principle | Application |
|---|---|
| **Grounding** | Every claim traces to observable data — no hypothetical scenarios |
| **Audience-awareness** | Business-profile: narrative; Problems: analytical; Questions: technical; Stakeholders: strategic |
| **Actionability** | Problems link to questions; questions link to SQL; stakeholders link to information products |
| **Inter-document consistency** | Same metrics, definitions, and severity scales across all documents |
| **Honesty about gaps** | Explicitly call out where data is missing (customer dimension, modifiers structure) |

## Consequences

### Positive

1. **Comprehensive coverage** — Four documents cover the full spectrum: descriptive (profile), analytical (problems), actionable (questions), human (stakeholders)
2. **Reusable methodology** — The synthesis framework can be applied to any dataset-domain combination, not just coffee shops
3. **SQL-grounded questions** — Questions are immediately executable, reducing time from insight to action
4. **Severity + dependency mapping** — Enables prioritization: not all problems are equal, and fixing root causes fixes dependent problems
5. **Self-contained outputs** — Each document can stand alone or be read as part of a suite

### Negative

1. **Document volume** — Four large documents may overwhelm readers not seeking comprehensive analysis
2. **No prioritization across documents** — Each document has internal prioritization, but there's no meta-priority across all 19+ problems, 32 questions, and 18 stakeholders
3. **Static snapshot** — Analysis reflects a single point in time (data up to 2025-03-31). Without ongoing refresh, insights will stale
4. **No customer voice** — Despite inferring customer segments, the analysis cannot directly capture customer sentiment (no survey or review data)

### Risks

| Risk | Mitigation |
|---|---|
| **Information overload** | Add executive summary to each document; consider a 1-page cheat sheet |
| **Stale insights** | Recommend quarterly data refresh cycle for all profiles |
| **Assumption drift** | Clearly label all inferred segments/behaviors as "estimated" |
| **Over-engineering** | Resist adding more document types — four is sufficient for this scope |

## Related

- [ADR-001: Dataset Analysis Methodology](../01-business-context-analyzer/ADR-001-dataset-analysis-methodology.md) — Describes initial data profiling approach used as input to this synthesis
- [ADR-002: System Analysis Approach](../docs-agent/ADR-002-data-model-architecture.md) — Describes system architecture analysis used as input
- `docs/03-business-profile/business-profile.md` — Generated output document
- `docs/04-business-problems/business-problems.md` — Generated output document
- `docs/05-business-questions/business-questions.md` — Generated output document
- `docs/03-business-profile/stakeholder-analysis.md` — Generated output document
