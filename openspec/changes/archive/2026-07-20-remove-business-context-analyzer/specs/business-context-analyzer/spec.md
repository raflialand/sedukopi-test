# Spec Deltas for business-context-analyzer

## REMOVED Requirements

### Requirement: Read Supported Dataset Files

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This agent is no longer needed as the project is a reusable, domain-agnostic foundation and does not require domain-specific data analysis agents.

**Original requirement text:**
### Requirement: Read Supported Dataset Files

The system SHALL read `.csv`, `.xlsx`, and `.md` files from a `datasets/` directory for analysis.

#### Scenario: Reading supported files from datasets directory

- GIVEN a `datasets/` directory exists containing `.csv`, `.xlsx`, and `.md` files
- WHEN the agent reads the directory
- THEN all supported files SHALL be identified and loaded for analysis
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: Empty datasets directory

- GIVEN a `datasets/` directory exists but contains no supported files
- WHEN the agent reads the directory
- THEN the agent SHALL produce a business context report noting that zero files were found
- AND the agent SHALL NOT produce an error

#### Scenario: Corrupt or unparseable file

- GIVEN a supported file is corrupt or cannot be parsed
- WHEN the agent attempts to read it
- THEN the agent SHALL skip the file and continue processing remaining files
- AND the agent SHALL report the failure per file in the data quality observations

### Requirement: Derive Column Semantics

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This requirement is no longer applicable.

**Original requirement text:**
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

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This requirement is no longer applicable.

**Original requirement text:**
### Requirement: Detect Dataset Relationships

The system SHALL identify relationships between datasets by matching columns across files.

#### Scenario: Finding related columns across datasets

- GIVEN two or more datasets in the `datasets/` directory share columns with matching names or overlapping values
- WHEN the agent performs relationship detection
- THEN the agent SHALL document potential foreign key relationships
- AND the agent SHALL infer cardinality (one-to-one, one-to-many, many-to-many)

#### Scenario: No relationships found

- GIVEN no columns match across datasets
- WHEN the agent performs relationship detection
- THEN the agent SHALL document that no relationships were found
- AND the agent SHALL NOT fabricate relationships

### Requirement: Produce Merged Business Context Summary

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This requirement is no longer applicable.

**Original requirement text:**
### Requirement: Produce Merged Business Context Summary

The system SHALL generate a single merged Markdown document under `business-context/` that consolidates insights from all analyzed datasets into one coherent summary.

#### Scenario: Generating merged business context file

- GIVEN all datasets have been analyzed
- WHEN the agent produces output
- THEN a single Markdown file SHALL be written to `business-context/`
- AND the file SHALL contain sections for: Purpose, Datasets Analyzed, Column Semantics (per dataset), Relationships (cross-dataset), Business Rules, and Data Quality Observations
- AND the output SHALL be deterministic for the same input files

#### Scenario: Output directory does not exist

- GIVEN the `business-context/` directory does not exist
- WHEN the agent produces output
- THEN the agent SHALL create the `business-context/` directory
- AND the output file SHALL be written inside it

#### Scenario: Multiple datasets produce consolidated output

- GIVEN multiple datasets are present in `datasets/`
- WHEN the agent produces output
- THEN insights from all datasets SHALL be consolidated into a single file
- AND relationships between datasets SHALL be documented in a shared section
- AND no separate per-dataset files SHALL be created

### Requirement: Produce Architecture Decision Record

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This requirement is no longer applicable.

**Original requirement text:**
### Requirement: Produce Architecture Decision Record

The system SHALL generate an ADR in `adr/` documenting the analysis approach, decisions made, and rationale.

#### Scenario: Generating ADR after analysis

- GIVEN the agent has completed dataset analysis
- WHEN the agent produces output
- THEN an ADR SHALL be written to `adr/ADR-{NNN}-{slug}.md` following the template in `adr/AGENTS.md` (Status, Context, Decision, Consequences)
- AND the ADR SHALL document: datasets analyzed, column semantics approach, relationship detection method, output format decisions, and any assumptions made

#### Scenario: ADR numbering with prior ADRs

- GIVEN previous ADRs exist in `adr/`
- WHEN the agent generates a new ADR
- THEN the new ADR SHALL use the next sequential number (zero-padded to three digits)
- AND the slug SHALL be a lowercase kebab-case description of the analysis

### Requirement: Handle Large Files by Sampling

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This requirement is no longer applicable.

**Original requirement text:**
### Requirement: Handle Large Files by Sampling

The system SHALL sample rows from large `.csv` and `.xlsx` files rather than loading the entire file into memory.

#### Scenario: Sampling large files

- GIVEN a `.csv` or `.xlsx` file exceeds a configurable row threshold
- WHEN the agent reads the file
- THEN the agent SHALL read only the first N rows (default: 1000)
- AND the agent SHALL document that the analysis is based on a sample
- AND the sample size SHALL be configurable

### Requirement: Respect WHAT vs HOW Separation

> **Reason**: The entire `business-context-analyzer` capability is being removed from the project. This requirement is no longer applicable.

**Original requirement text:**
### Requirement: Respect WHAT vs HOW Separation

The spec SHALL define behavioral outcomes and SHALL NOT include implementation details (tool names, workflow steps, language-specific constructs).

#### Scenario: Spec stays at behavioral level

- GIVEN this spec is reviewed for format compliance
- WHEN the content is checked against the spec-format requirements
- THEN all requirements SHALL describe externally observable behavior using SHALL/SHOULD language
- AND implementation details SHALL be referenced only in `## Related Code`
