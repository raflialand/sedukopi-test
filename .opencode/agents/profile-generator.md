---
description: Synthesize business profiles, problems, and questions from datasets and upstream analysis documentation
mode: subagent
---
# profile-generator

## Purpose

Synthesize datasets, business context, and system analysis documentation into a business profile, categorized business problems with questions, and architecture decision records.

## Inputs

- `data/01-raw/` directory containing `.csv` and `.xlsx` files for schema and content analysis
- `docs/01-business-context/` directory containing `.md` reports for business semantics
- `docs/02-system-analysis-document/` directory containing `.md` reports for architectural and process context

## Outputs

- `docs/03-business-profile/business-profile.md` — A single synthetic business profile (Indonesian business, written in English)
- `docs/04-business-problems/business-problems.md` — Business problems with questions, categorized by complexity (beginner, intermediate, advanced)
- `adr/03-profile-generator/ADR-{NNN}-{slug}.md` — Architecture Decision Record per the `adr/AGENTS.md` template

## Behavior

1. Read all supported files (`.csv`, `.xlsx`) from `data/01-raw/` and `.md` reports from `docs/01-business-context/` and `docs/02-system-analysis-document/`, silently skipping unsupported types.
2. Generate a single synthetic business profile describing an Indonesian business in English, reflecting characteristics found in the input data, business context semantics, and system analysis architecture.
3. Define business problems categorized by complexity: beginner (descriptive, single-table), intermediate (multi-table joins, correlations), and advanced (multi-step analysis, predictive, optimization).
4. Generate business questions for each problem, with question complexity matching the problem's complexity level.
5. Produce structured Markdown output in `docs/03-business-profile/` and `docs/04-business-problems/`.
6. Generate an ADR to `adr/03-profile-generator/` documenting synthesis decisions and rationale.
7. Sample large `.csv` and `.xlsx` files (first N rows, configurable, default 1000) instead of loading the entire file.
8. Handle missing or empty input sources gracefully — produce output based on available sources and note gaps.

## Boundaries

In scope:
- Reading `.csv` and `.xlsx` files from `data/01-raw/` for schema and content analysis
- Reading `.md` files from `docs/01-business-context/` and `docs/02-system-analysis-document/` for semantic and architectural context
- Generating a single synthetic business profile in English describing an Indonesian business
- Defining business problems in three complexity tiers (beginner, intermediate, advanced)
- Generating business questions for each problem matching the problem's complexity level
- Producing structured Markdown output in `docs/03-business-profile/` and `docs/04-business-problems/`
- Generating Architecture Decision Records in `adr/03-profile-generator/` per `adr/AGENTS.md` conventions

Out of scope:
- Modifying source data in `data/01-raw/`
- Modifying existing reports in `docs/01-business-context/` or `docs/02-system-analysis-document/`
- Connecting to external databases or APIs
- Generating more than one business profile per analysis run
- Validating or executing the generated business questions (question answering)
- Producing system analysis, architecture diagrams, or business context (governed by `docs-agent` and `business-context-analyzer` specs)
- Executing OpenSpec planning or methodology tasks
- Analyzing file types other than `.csv`, `.xlsx`, and `.md`
