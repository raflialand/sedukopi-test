# Spec Deltas for profile-generator

## ADDED Requirements

### Requirement: Read Supported Input Sources

The system SHALL read `.csv` and `.xlsx` files from `datasets/` and `.md` files from `docs/business-context/` and `docs/system-analysis-document/` for business profile and problem synthesis.

#### Scenario: Reading supported files from datasets directory

- GIVEN a `datasets/` directory exists containing `.csv` and `.xlsx` files
- WHEN the agent reads the directory
- THEN all supported files SHALL be identified and loaded for schema and content analysis
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: Reading business context reports

- GIVEN a `docs/business-context/` directory exists containing `.md` reports with column semantics, business rules, and data quality observations
- WHEN the agent reads the directory
- THEN all Markdown files SHALL be read for business semantics and domain understanding
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: Reading system analysis documents

- GIVEN a `docs/system-analysis-document/` directory exists containing `.md` reports with diagrams and architecture descriptions
- WHEN the agent reads the directory
- THEN all Markdown files SHALL be read for architectural and process context
- AND unsupported file types SHALL be silently skipped and logged in observations

#### Scenario: All three input sources available

- GIVEN `datasets/`, `docs/business-context/`, and `docs/system-analysis-document/` directories all exist with supported files
- WHEN the agent begins synthesis
- THEN the agent SHALL read and cross-correlate information from all three sources
- AND the generated profile and problems SHALL reflect the combined information from all sources

#### Scenario: One or more input sources missing

- GIVEN one or more of `datasets/`, `docs/business-context/`, or `docs/system-analysis-document/` directories do not exist or contain no supported files
- WHEN the agent reads the directories
- THEN the agent SHALL note the missing or empty source in observations
- AND the agent SHALL produce output based on available sources
- AND the agent SHALL NOT produce an error that halts execution

### Requirement: Generate Business Profile

The system SHALL generate a single synthetic business profile describing the Indonesian business represented by the input data, written in English.

#### Scenario: Generating business profile from complete inputs

- GIVEN `datasets/`, `docs/business-context/`, and `docs/system-analysis-document/` have been read and analyzed
- WHEN the agent produces the business profile
- THEN exactly one business profile SHALL be generated
- AND the profile SHALL describe a fictional Indonesian business whose characteristics match the input data
- AND the profile SHALL be written in English
- AND the profile SHALL include at least: company name, industry, business description, key products or services, target market, and operational scope

#### Scenario: Profile reflects dataset characteristics

- GIVEN datasets describe transactional patterns (orders, products, customers)
- WHEN the agent generates the business profile
- THEN the profile SHALL describe a business consistent with those patterns (e.g., a retailer, distributor, or service provider)
- AND the profile SHALL reference entity types and relationship patterns found in the data

#### Scenario: Profile reflects business context semantics

- GIVEN business context reports describe column meanings and business rules
- WHEN the agent generates the business profile
- THEN the profile SHALL incorporate those semantic meanings into business descriptions
- AND terminology from the business context SHALL be used consistently in the profile

#### Scenario: Profile reflects system analysis architecture

- GIVEN system analysis documents describe system architecture and process flows
- WHEN the agent generates the business profile
- THEN the profile SHALL reference operational processes and system boundaries consistent with the analysis
- AND the profile's business operations SHALL align with the documented process flows

#### Scenario: Minimal input data

- GIVEN the input sources contain very limited data (few columns, no clear relationships)
- WHEN the agent generates the business profile
- THEN the agent SHALL still produce a minimal profile with best-effort synthesis
- AND the agent SHALL document data sparsity in observations
- AND the agent SHALL NOT fabricate business details beyond what can be reasonably inferred

### Requirement: Define Business Problems Categorized by Complexity

The system SHALL define possible business problems derived from the input data, categorized by complexity level: beginner, intermediate, and advanced.

#### Scenario: Generating beginner business problems

- GIVEN datasets, business context, and system analysis have been analyzed
- WHEN the agent defines business problems
- THEN one or more beginner-level problems SHALL be generated
- AND each beginner problem SHALL address straightforward observations directly visible in the data (e.g., descriptive statistics, simple trends, single-table analysis)
- AND each beginner problem SHALL include a clear business context statement

#### Scenario: Generating intermediate business problems

- GIVEN datasets, business context, and system analysis have been analyzed
- WHEN the agent defines business problems
- THEN one or more intermediate-level problems SHALL be generated
- AND each intermediate problem SHALL require joining multiple datasets or correlating multiple business aspects (e.g., customer segmentation, product performance, period-over-period analysis)
- AND each intermediate problem SHALL involve more complex analytical reasoning than beginner problems

#### Scenario: Generating advanced business problems

- GIVEN datasets, business context, and system analysis have been analyzed
- WHEN the agent defines business problems
- THEN one or more advanced-level problems SHALL be generated
- AND each advanced problem SHALL involve multi-step analysis, predictive elements, or optimization (e.g., forecasting, anomaly detection, resource allocation)
- AND each advanced problem SHALL require strategic business judgment beyond direct data observation

#### Scenario: Problems match the business profile

- GIVEN a business profile has been generated describing the company and industry
- WHEN the agent defines business problems
- THEN each problem SHALL be relevant to the generated business profile
- AND the problems SHALL reflect real challenges typical for the described industry and business type

#### Scenario: Sparse data limits problem depth

- GIVEN the input data is too sparse to derive meaningful advanced problems
- WHEN the agent generates business problems
- THEN the agent SHALL generate problems only for tiers that the data can support
- AND the agent SHALL note any omitted complexity tiers in observations with justification

### Requirement: Generate Business Questions per Problem

The system SHALL generate one or more business questions for each defined business problem, with question complexity matching the problem's complexity level.

#### Scenario: Questions match problem complexity

- GIVEN a set of business problems has been defined with complexity levels
- WHEN the agent generates business questions
- THEN each problem SHALL have at least one associated business question
- AND beginner problems SHALL have questions answerable with basic aggregation, filtering, or single-table queries
- AND intermediate problems SHALL have questions requiring joins, subqueries, or multi-step logic
- AND advanced problems SHALL have questions requiring window functions, CTEs, statistical methods, or predictive modeling

#### Scenario: Multiple questions per problem

- GIVEN a business problem is defined
- WHEN the agent generates business questions
- THEN the agent SHOULD generate multiple questions for a single problem to provide progressive depth
- AND each question SHALL be independently answerable from the available datasets

#### Scenario: Questions are answerable from datasets

- GIVEN datasets have been analyzed for available columns and relationships
- WHEN the agent generates business questions
- THEN each question SHALL be answerable using the columns and relationships present in the datasets
- AND the agent SHALL NOT generate questions that require data not present in the input sources

#### Scenario: Question language matches business profile

- GIVEN a business profile has been generated with specific terminology
- WHEN the agent writes business questions
- THEN the questions SHALL use terminology consistent with the business profile (company name, product names, industry terms)
- AND questions SHALL be phrased from the perspective of a stakeholder in that business

### Requirement: Produce Business Profile and Problems Output Files

The system SHALL generate structured Markdown output files under `docs/business-profile/` and `docs/business-problems/`.

#### Scenario: Writing business profile file

- GIVEN the business profile has been synthesized
- WHEN the agent produces output
- THEN a Markdown file SHALL be written to `docs/business-profile/business-profile.md`
- AND the file SHALL contain the complete business description with all required profile sections
- AND the output SHALL be deterministic for the same input files

#### Scenario: Writing business problems file

- GIVEN the business problems and questions have been synthesized
- WHEN the agent produces output
- THEN a Markdown file SHALL be written to `docs/business-problems/business-problems.md`
- AND the file SHALL contain all business problems organized by complexity tier (beginner, intermediate, advanced)
- AND each problem SHALL include its associated business questions
- AND the output SHALL be deterministic for the same input files

#### Scenario: Output directory creation

- GIVEN `docs/business-profile/` or `docs/business-problems/` directories do not exist
- WHEN the agent produces output
- THEN the agent SHALL create the required directory path
- AND the output files SHALL be written inside the created directory

#### Scenario: Overwriting previous output

- GIVEN the agent has been run previously and output files exist
- WHEN the agent produces new output
- THEN the agent SHALL overwrite the existing business profile and problems files
- AND the agent MAY preserve a timestamped backup if configured to do so

### Requirement: Produce Architecture Decision Record

The system SHALL generate an ADR documenting analytical and synthesis decisions made during the business profile and problem generation.

#### Scenario: Generating ADR after synthesis

- GIVEN the agent has completed business profile and problem synthesis
- WHEN the agent produces output
- THEN an ADR SHALL be written to `adr/profile-generator/ADR-{NNN}-{slug}.md`
- AND the ADR SHALL follow the template defined in `adr/AGENTS.md` (Status, Context, Decision, Consequences)
- AND the ADR SHALL reference the input sources used, key synthesis decisions, and the rationale for the generated profile and problems

#### Scenario: ADR numbering

- GIVEN previous ADRs exist in `adr/profile-generator/`
- WHEN the agent generates a new ADR
- THEN the new ADR SHALL use the next sequential number within the `adr/profile-generator/` namespace (zero-padded to three digits)
- AND the slug SHALL be a lowercase kebab-case description of the synthesis

#### Scenario: First ADR generation

- GIVEN the `adr/profile-generator/` directory does not exist
- WHEN the agent generates the first ADR
- THEN the agent SHALL create `adr/profile-generator/` directory
- AND the first ADR SHALL be numbered ADR-001

### Requirement: Handle Large Files by Sampling

The system SHALL sample rows from large `.csv` and `.xlsx` files rather than loading the entire file into memory.

#### Scenario: Sampling large files

- GIVEN a `.csv` or `.xlsx` file exceeds a configurable row threshold
- WHEN the agent reads the file
- THEN the agent SHALL read only the first N rows (default: 1000)
- AND the agent SHALL document that the profile and problems are based on a sample
- AND the sample size SHALL be configurable

### Requirement: Respect WHAT vs HOW Separation

The spec SHALL define behavioral outcomes and SHALL NOT include implementation details (tool names, workflow steps, language-specific constructs).

#### Scenario: Spec stays at behavioral level

- GIVEN this spec is reviewed for format compliance
- WHEN the content is checked against the spec-format requirements
- THEN all requirements SHALL describe externally observable behavior using SHALL/SHOULD language
- AND implementation details SHALL be referenced only in `## Related Code`

## ADDED Boundaries

### In scope

- Reading `.csv` and `.xlsx` files from `datasets/` for schema and content analysis
- Reading `.md` files from `docs/business-context/` and `docs/system-analysis-document/` for semantic and architectural context
- Generating a single synthetic business profile in English describing an Indonesian business
- Defining business problems in three complexity tiers (beginner, intermediate, advanced)
- Generating business questions for each problem matching the problem's complexity level
- Producing structured Markdown output in `docs/business-profile/` and `docs/business-problems/`
- Generating Architecture Decision Records in `adr/profile-generator/` per `adr/AGENTS.md` conventions

### Out of scope

- Modifying source data in `datasets/`
- Modifying existing reports in `docs/business-context/` or `docs/system-analysis-document/`
- Connecting to external databases or APIs
- Generating more than one business profile per analysis run
- Validating or executing the generated business questions (question answering)
- Producing system analysis, architecture diagrams, or business context (governed by `docs-agent` and `business-context-analyzer` specs)
- Executing OpenSpec planning or methodology tasks
- Analyzing file types other than `.csv`, `.xlsx`, and `.md`

## Related Code

- `.opencode/agents/profile-generator.md` — Agent definition
- `adr/AGENTS.md` — ADR conventions and template
- `openspec/specs/spec-format/spec.md` — Spec format requirements
- `openspec/specs/docs-agent/spec.md` — Complementary upstream capability spec
- `openspec/specs/business-context-analyzer/spec.md` — Complementary upstream capability spec
