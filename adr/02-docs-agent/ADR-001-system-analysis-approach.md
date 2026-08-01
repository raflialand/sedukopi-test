# ADR-001: System Analysis Approach

## Status

Accepted

## Context

The Sedukopi Sales project required a comprehensive system analysis document covering the architecture, business processes, data model, and operational workflows of the coffee shop chain platform. The analysis needed to produce visual diagrams that could be understood by both technical and non-technical stakeholders, including:

- Software engineers building and maintaining the system
- Business analysts evaluating operational processes
- Management making strategic decisions about the platform
- Future contributors onboarding to the project

Several architecture documentation approaches were considered:

1. **UML (Unified Modeling Language)** — Comprehensive but verbose; class diagrams, deployment diagrams, and component diagrams would be scattered across multiple views without a unifying framework
2. **4+1 Architectural View Model** — Robust but complex; requires maintaining five concurrent views (logical, process, development, physical, scenarios)
3. **Archimate** — Enterprise-grade modeling language; overly complex for a single coffee shop chain system
4. **C4 Model** — A lean, hierarchical approach that provides progressive detail (Context → Container → Component → Code) with consistent notation
5. **Informal Diagrams** — No standardized approach; risk of ambiguity and inconsistency

## Decision

We decided to use the **C4 Model** as the primary architecture visualization approach for the Sedukopi Sales system analysis, augmented with:

- **Flowchart diagrams** (Mermaid flowchart) for business process modeling — specifically the order fulfillment lifecycle
- **Sequence diagrams** (Mermaid sequenceDiagram) for time-ordered interaction flows between system actors and components
- **Entity Relationship Diagrams** (Mermaid erDiagram) for data model visualization

The specific decision elements are:

1. **C4 Context Diagram (Level 1)** — To establish the system boundary and external actor relationships, providing a high-level view understandable by all stakeholders
2. **C4 Container Diagram (Level 2)** — To decompose the system into technology containers (services, databases, gateways) showing how the system is physically manifested
3. **C4 Component Diagram (Level 3)** — To drill into the Order Service container as the most critical business domain, showing internal components and their dependencies
4. **Mermaid.js as the diagramming language** — Chosen for being text-based, version-control friendly, embeddable in Markdown, and requiring no specialized tooling to edit or render

## Consequences

### Positive

- **Progressive disclosure** — Readers start with the high-level context diagram and can drill down to component-level detail as needed, without overwhelming any single view
- **Consistent notation** — All C4 diagrams use the same shape conventions (Person, System, Container, Component, Database, External) making them immediately familiar once learned
- **Self-documenting** — The Mermaid source code is embedded in the Markdown document, so the diagrams evolve naturally with the documentation
- **Non-technical accessibility** — The Context diagram in particular is accessible to business stakeholders, while the Component diagram serves developers
- **Complementary diagrams** — Flowcharts and sequence diagrams fill gaps that C4 does not cover (process flows and time-ordered interactions)
- **Git-friendly** — Text-based diagrams enable proper code review, diffing, and versioning of architecture documentation

### Negative

- **Mermaid.js limitations** — Mermaid's C4 support is still maturing; advanced layout control is limited compared to dedicated diagramming tools
- **No Code-level diagrams** — We chose not to produce Code diagrams (Level 4 of C4) as they would duplicate what the source code already communicates
- **Maintenance overhead** — Diagrams must be kept in sync with the actual system architecture as it evolves; without automation, they can become stale

### Risks

- If Mermaid.js syntax changes significantly in future versions, diagrams may need updating
- The C4 model's strict layering may tempt teams to over-formalize the architecture beyond what is useful for this project's scale
- Without CI/CD validation of Mermaid syntax, invalid diagrams could be merged

---

*Related: See [ADR-002-data-model-architecture.md](ADR-002-data-model-architecture.md) for data model decisions.*
