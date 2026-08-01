# business-context-analyzer Specification

## Purpose

Analyze raw dataset files to extract business context and produce structured documentation and architecture decision records.

## Requirements

### Requirement: Read Supported Dataset Files

The system SHALL read `.csv`, `.xlsx`, and `.md` files from a `data/01-raw/` directory for analysis.

#### Scenario: Reading supported files from datasets directory

- GIVEN a `data/01-raw/` directory exists containing `.csv`, `.xlsx`, and `.md` files
- WHEN the agent reads the directory
- THEN all supported files SHALL be identified and loaded for analysis
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: Empty datasets directory

- GIVEN a `data/01-raw/` directory exists but contains no supported files
- WHEN the agent reads the directory
- THEN the agent SHALL produce a business context report noting that zero files were found
- AND the agent SHALL NOT produce an error

#### Scenario: Corrupt or unparseable file

- GIVEN a supported file is corrupt or cannot be parsed
- WHEN the agent attempts to read it
- THEN the agent SHALL skip the file and continue processing remaining files
- AND the agent SHALL report the failure per file in the data quality observations

### Requirement: Derive Column Semantics

The system SHALL analyze each dataset's columns to infer business meaning, data types, and quality characteristics.

#### Scenario: Analyzing column names and data types

- GIVEN a `.csv` or `.xlsx` file with named columns
- WHEN the agent analyzes the file
- THEN the agent SHALL document each column's name and inferred data type
- AND the agent SHALL infer semantic meaning from column names and value distributions
- AND the agent SHALL note columns for which no semantic meaning can be derived as "Unknown"

#### Scenario: Detecting data quality issues

- GIVEN a dataset column contains null values, outliers, or inconsistent formats
- WHEN the agent analyzes the column
- THEN the agent SHALL document null rates and value distribution characteristics
- AND the agent SHALL flag potential data quality issues with specific observations

### Requirement: Detect Dataset Relationships

The system SHALL identify relationships between datasets by matching columns across files.

#### Scenario: Finding related columns across datasets

- GIVEN two or more datasets in the `data/01-raw/` directory share columns with matching names or overlapping values
- WHEN the agent performs relationship detection
- THEN the agent SHALL document potential foreign key relationships
- AND the agent SHALL infer cardinality (one-to-one, one-to-many, many-to-many)

#### Scenario: No relationships found

- GIVEN no columns match across datasets
- WHEN the agent performs relationship detection
- THEN the agent SHALL document that no relationships were found
- AND the agent SHALL NOT fabricate relationships

### Requirement: Produce Business Context Output

The system SHALL generate structured Markdown documentation under `docs/01-business-context/` summarizing the analysis.

#### Scenario: Generating business context file

- GIVEN datasets have been analyzed
- WHEN the agent produces output
- THEN a Markdown file SHALL be written to `docs/01-business-context/`
- AND the file SHALL contain sections for: Purpose, Columns (with semantics), Relationships, Business Rules, and Data Quality Observations
- AND the output SHALL be deterministic for the same input files

#### Scenario: Output directory creation

- GIVEN the `docs/01-business-context/` directory does not exist
- WHEN the agent produces output
- THEN the agent SHALL create the `docs/01-business-context/` directory
- AND the output files SHALL be written inside it

### Requirement: Produce Architecture Decision Record

The system SHALL generate an ADR documenting analytical decisions made during the analysis.

#### Scenario: Generating ADR after analysis

- GIVEN the agent has completed dataset analysis
- WHEN the agent produces output
- THEN an ADR SHALL be written to `adr/01-business-context-analyzer/ADR-{NNN}-{slug}.md`
- AND the ADR SHALL follow the template defined in `adr/AGENTS.md` (Status, Context, Decision, Consequences)
- AND the ADR SHALL reference the datasets analyzed and key analytical decisions

#### Scenario: ADR numbering

- GIVEN previous ADRs exist in `adr/01-business-context-analyzer/`
- WHEN the agent generates a new ADR
- THEN the new ADR SHALL use the next sequential number (zero-padded to three digits) within the global `adr/` namespace
- AND the slug SHALL be a lowercase kebab-case description of the analysis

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

- Reading `.csv`, `.xlsx`, and `.md` files from `data/01-raw/`
- Inferring column semantics and detecting data quality issues
- Identifying relationships between datasets and inferring cardinality
- Producing structured business context documentation in `docs/01-business-context/`
- Generating Architecture Decision Records in `adr/01-business-context-analyzer/`

### Out of scope

- Modifying source data in `data/01-raw/`
- Connecting to external databases or APIs
- Producing visualizations or dashboards
- Executing OpenSpec planning or methodology tasks
- Analyzing file types other than `.csv`, `.xlsx`, and `.md`

## Related Code

- `.opencode/agents/business-context-analyzer.md` — Agent definition
- `adr/AGENTS.md` — ADR conventions and template
- `openspec/specs/spec-format/spec.md` — Spec format requirements
