# Spec Deltas for business-context-analyzer

## MODIFIED Requirements

### Requirement: Produce Business Context Output

The system SHALL generate structured Markdown documentation under `docs/business-context/` summarizing the analysis.

#### Scenario: Generating business context file

- GIVEN datasets have been analyzed
- WHEN the agent produces output
- THEN a Markdown file SHALL be written to `docs/business-context/`
- AND the file SHALL contain sections for: Purpose, Columns (with semantics), Relationships, Business Rules, and Data Quality Observations
- AND the output SHALL be deterministic for the same input files

#### Scenario: Output directory creation

- GIVEN the `docs/business-context/` directory does not exist
- WHEN the agent produces output
- THEN the agent SHALL create the `docs/business-context/` directory
- AND the output files SHALL be written inside it

> **Replaces**: The previous requirement text being modified. Include the full original `### Requirement:` header and all scenario text for exact matching during archive merge.
>
> ### Requirement: Produce Business Context Output
>
> The system SHALL generate structured Markdown documentation under `business-context/` summarizing the analysis.
>
> #### Scenario: Generating business context file
>
> - GIVEN datasets have been analyzed
> - WHEN the agent produces output
> - THEN a Markdown file SHALL be written to `business-context/`
> - AND the file SHALL contain sections for: Purpose, Columns (with semantics), Relationships, Business Rules, and Data Quality Observations
> - AND the output SHALL be deterministic for the same input files
>
> #### Scenario: Output directory creation
>
> - GIVEN the `business-context/` directory does not exist
> - WHEN the agent produces output
> - THEN the agent SHALL create the `business-context/` directory
> - AND the output files SHALL be written inside it

### Requirement: Produce Architecture Decision Record

The system SHALL generate an ADR documenting analytical decisions made during the analysis.

#### Scenario: Generating ADR after analysis

- GIVEN the agent has completed dataset analysis
- WHEN the agent produces output
- THEN an ADR SHALL be written to `adr/ADR-{NNN}-{slug}.md`
- AND the ADR SHALL follow the template defined in `adr/AGENTS.md` (Status, Context, Decision, Consequences)
- AND the ADR SHALL reference the datasets analyzed and key analytical decisions

#### Scenario: ADR numbering

- GIVEN previous ADRs exist in `adr/`
- WHEN the agent generates a new ADR
- THEN the new ADR SHALL use the next sequential number (zero-padded to three digits) within the global `adr/` namespace
- AND the slug SHALL be a lowercase kebab-case description of the analysis

> **Replaces**: The previous requirement text being modified. Include the full original `### Requirement:` header and all scenario text for exact matching during archive merge.
>
> ### Requirement: Produce Architecture Decision Record
>
> The system SHALL generate an ADR documenting analytical decisions made during the analysis.
>
> #### Scenario: Generating ADR after analysis
>
> - GIVEN the agent has completed dataset analysis
> - WHEN the agent produces output
> - THEN an ADR SHALL be written to `adr/business-context-analyzer/ADR-{NNN}-{slug}.md`
> - AND the ADR SHALL follow the template defined in `adr/AGENTS.md` (Status, Context, Decision, Consequences)
> - AND the ADR SHALL reference the datasets analyzed and key analytical decisions
>
> #### Scenario: ADR numbering
>
> - GIVEN previous ADRs exist in `adr/business-context-analyzer/`
> - WHEN the agent generates a new ADR
> - THEN the new ADR SHALL use the next sequential number (zero-padded to three digits)
> - AND the slug SHALL be a lowercase kebab-case description of the analysis
