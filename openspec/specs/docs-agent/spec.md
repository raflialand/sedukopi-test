# docs-agent Specification

## Purpose

Analyze datasets and business context to produce system analysis documentation with Mermaid architecture diagrams and architecture decision records.

## Requirements

### Requirement: Read Supported Dataset and Context Files

The system SHALL read `.csv`, `.xlsx`, and `.md` files from `data/01-raw/` and `docs/01-business-context/` directories for system analysis.

#### Scenario: Reading supported files from datasets directory

- GIVEN a `data/01-raw/` directory exists containing `.csv` and `.xlsx` files
- WHEN the agent reads the directory
- THEN all supported files SHALL be identified and loaded for schema and relationship analysis
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: Reading business context reports

- GIVEN a `docs/01-business-context/` directory exists containing `.md` reports
- WHEN the agent reads the directory
- THEN all Markdown files SHALL be read for business semantics extraction
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: Both directories available

- GIVEN both `data/01-raw/` and `docs/01-business-context/` directories exist with supported files
- WHEN the agent begins analysis
- THEN the agent SHALL read and correlate information from both sources
- AND the system analysis SHALL reflect both raw data schemas and business context semantics

#### Scenario: Empty or missing directories

- GIVEN a `data/01-raw/` or `docs/01-business-context/` directory does not exist or contains no supported files
- WHEN the agent reads the directory
- THEN the agent SHALL note the missing or empty source in observations
- AND the agent SHALL produce output based on available sources
- AND the agent SHALL NOT produce an error that halts execution

### Requirement: Generate C4 Architecture Diagrams in Mermaid

The system SHALL generate C4 model diagrams (Context, Container, Component levels) in Mermaid format as part of the system analysis document.

#### Scenario: Generating C4 Context diagram

- GIVEN datasets and business context have been analyzed
- WHEN the agent produces the system analysis document
- THEN a C4 Context diagram SHALL be generated showing the system boundary, users (actors), and external systems
- AND the diagram SHALL use Mermaid C4 syntax (C4Context/C4Container/C4Component)
- AND the diagram SHALL be embedded in the output document as a Mermaid code block

#### Scenario: Generating C4 Container diagram

- GIVEN datasets and business context have been analyzed
- WHEN the agent produces the system analysis document
- THEN a C4 Container diagram SHALL be generated showing the major technical containers (databases, applications, services)
- AND the diagram SHALL derive container boundaries from identified entity groups and process boundaries

#### Scenario: Generating C4 Component diagram

- GIVEN datasets and business context have been analyzed
- WHEN the agent produces the system analysis document
- THEN a C4 Component diagram SHALL be generated for each identified container showing its internal components
- AND the diagram SHALL reflect real data processing boundaries inferred from the dataset structure

#### Scenario: C4 diagram naming and references

- GIVEN all C4 diagrams are generated
- WHEN the diagrams are embedded in the document
- THEN each diagram SHALL have a descriptive title and caption
- AND diagrams SHALL be cross-referenced from the document text

### Requirement: Generate Flowchart Diagrams in Mermaid

The system SHALL generate flowchart diagrams in Mermaid format to represent business processes, data flows, and system workflows.

#### Scenario: Generating process flowcharts

- GIVEN business context describes business processes and workflows
- WHEN the agent produces the system analysis document
- THEN flowchart diagrams SHALL be generated representing key business processes
- AND the diagrams SHALL use Mermaid flowchart syntax (graph TD/LR with nodes and edges)

#### Scenario: Generating data flow diagrams

- GIVEN datasets have been analyzed for entity relationships
- WHEN the agent produces the system analysis document
- THEN a flowchart SHALL be generated showing how data moves through the system
- AND the diagram SHALL trace data from source files through transformations to analytical outputs

#### Scenario: Empty process description

- GIVEN the business context does not describe explicit processes or workflows
- WHEN the agent generates flowchart diagrams
- THEN the agent SHALL derive process flows from the entity relationship structure
- AND the agent SHALL note that process flows are inferred from data structure rather than documented business rules

### Requirement: Generate Sequence Diagrams in Mermaid

The system SHALL generate sequence diagrams in Mermaid format to show time-ordered interactions between system actors, components, and data stores.

#### Scenario: Generating transaction flow sequence diagrams

- GIVEN orders and order_details datasets describe transactional behavior
- WHEN the agent produces the system analysis document
- THEN sequence diagrams SHALL be generated illustrating end-to-end transaction flows
- AND the diagrams SHALL use Mermaid sequenceDiagram syntax with participants and messages

#### Scenario: Generating system interaction sequences

- GIVEN multiple datasets describe system interactions (e.g., ordering pipeline from order placement to fulfillment)
- WHEN the agent produces the system analysis document
- THEN sequence diagrams SHALL trace the lifecycle of key business entities
- AND the lifelines SHALL correspond to real system boundaries derived from the data

#### Scenario: Sequence diagram completeness

- GIVEN sequence diagrams are generated
- WHEN the agent validates the output
- THEN each sequence diagram SHALL have at least two participants and one message exchange
- AND empty or trivial diagrams SHALL be omitted with a note

### Requirement: Generate Entity Relationship Diagrams in Mermaid

The system SHALL generate ERDs in Mermaid format to represent entity relationships identified from datasets.

#### Scenario: Generating ERD from foreign key relationships

- GIVEN datasets have been analyzed and foreign key relationships identified
- WHEN the agent produces the system analysis document
- THEN an ERD SHALL be generated showing entities, attributes, and relationships
- AND the diagram SHALL use Mermaid ERD syntax (erDiagram with entities and relationships)

#### Scenario: ERD cardinality and participation

- GIVEN entity relationships have been inferred (one-to-one, one-to-many, many-to-many)
- WHEN the agent generates the ERD
- THEN the diagram SHALL include cardinality markers on each relationship
- AND optionality (zero-or-many vs one-or-many) SHALL be noted where inferable from data

#### Scenario: ERD attribute selection

- GIVEN datasets contain many columns
- WHEN the agent generates the ERD
- THEN the diagram SHALL include all primary key and foreign key columns
- AND the diagram SHALL include key semantic attributes (names, descriptions, business identifiers)
- AND the diagram SHALL omit auxiliary or technical columns with a note on what was omitted

### Requirement: Produce System Analysis Document

The system SHALL generate a structured Markdown document under `docs/02-system-analysis-document/` containing all diagrams and supporting explanatory text.

#### Scenario: Generating system analysis document

- GIVEN datasets and business context have been analyzed
- WHEN the agent produces output
- THEN a Markdown file SHALL be written to `docs/02-system-analysis-document/`
- AND the file SHALL contain sections for: System Context, Architecture Overview, Process Flows, Interactions, Data Model, and Observations
- AND each diagram type SHALL appear in its respective section with explanatory text
- AND the output SHALL be deterministic for the same input files

#### Scenario: Output directory creation

- GIVEN the `docs/` or `docs/02-system-analysis-document/` directory does not exist
- WHEN the agent produces output
- THEN the agent SHALL create the required directory path
- AND the output files SHALL be written inside it

#### Scenario: Multiple analysis runs

- GIVEN the agent has been run previously and output exists
- WHEN the agent produces new output
- THEN the agent SHALL overwrite the existing system analysis document
- AND the agent MAY generate additional timestamped snapshots if configured to do so

### Requirement: Produce Architecture Decision Record

The system SHALL generate an ADR documenting analytical and architectural decisions made during the system analysis.

#### Scenario: Generating ADR after analysis

- GIVEN the agent has completed system analysis
- WHEN the agent produces output
- THEN an ADR SHALL be written to `adr/02-docs-agent/ADR-{NNN}-{slug}.md`
- AND the ADR SHALL follow the template defined in `adr/AGENTS.md` (Status, Context, Decision, Consequences)
- AND the ADR SHALL reference the datasets analyzed, business context used, and key architectural decisions

#### Scenario: ADR numbering

- GIVEN previous ADRs exist in `adr/02-docs-agent/`
- WHEN the agent generates a new ADR
- THEN the new ADR SHALL use the next sequential number (zero-padded to three digits)
- AND the slug SHALL be a lowercase kebab-case description of the analysis

#### Scenario: First ADR generation

- GIVEN the `adr/02-docs-agent/` directory does not exist
- WHEN the agent generates the first ADR
- THEN the agent SHALL create `adr/02-docs-agent/` directory
- AND the first ADR SHALL be numbered ADR-001

### Requirement: Handle Large Files by Sampling

The system SHALL sample rows from large `.csv` and `.xlsx` files rather than loading the entire file into memory.

#### Scenario: Sampling large files

- GIVEN a `.csv` or `.xlsx` file exceeds a configurable row threshold
- WHEN the agent reads the file
- THEN the agent SHALL read only the first N rows (default: 1000)
- AND the agent SHALL document that the analysis is based on a sample
- AND the sample size SHALL be configurable

### Requirement: Respect WHAT vs HOW Separation

The spec SHALL define behavioral outcomes and SHALL NOT include implementation details (tool names, workflow steps, language-specific constructs).

#### Scenario: Spec stays at behavioral level

- GIVEN this spec is reviewed for format compliance
- WHEN the content is checked against the spec-format requirements
- THEN all requirements SHALL describe externally observable behavior using SHALL/SHOULD language
- AND implementation details SHALL be referenced only in `## Related Code`

## Boundaries

### In scope

- Reading `.csv` and `.xlsx` files from `data/01-raw/` for schema and relationship analysis
- Reading `.md` files from `docs/01-business-context/` for business semantics
- Generating C4 (Context, Container, Component) architecture diagrams in Mermaid format
- Generating flowchart diagrams in Mermaid format for business processes and data flows
- Generating sequence diagrams in Mermaid format for time-ordered interactions
- Generating entity relationship diagrams (ERDs) in Mermaid format
- Producing structured system analysis documentation in `docs/02-system-analysis-document/`
- Generating Architecture Decision Records in `adr/02-docs-agent/` per `adr/AGENTS.md` conventions

### Out of scope

- Modifying source data in `data/01-raw/`
- Modifying existing `docs/01-business-context/` reports
- Connecting to external databases or APIs
- Producing business context analysis (governed by `business-context-analyzer` spec)
- Executing OpenSpec planning or methodology tasks
- Deploying or hosting generated documentation as a web application
- Analyzing file types other than `.csv`, `.xlsx`, and `.md`

## Related Code

- `.opencode/agents/docs-agent.md` — Agent definition
- `adr/AGENTS.md` — ADR conventions and template
- `openspec/specs/spec-format/spec.md` — Spec format requirements
- `openspec/specs/business-context-analyzer/spec.md` — Complementary upstream capability spec
