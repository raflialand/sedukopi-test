---
description: Analyze raw datasets and produce structured business context documentation
mode: subagent
---
# business-context-analyzer

## Purpose

Analyze raw dataset files in `data/01-raw/` to extract business context and produce structured documentation in `docs/01-business-context/` and architecture decision records in `adr/01-business-context-analyzer/`.

## Inputs

- `data/01-raw/` directory containing `.csv`, `.xlsx`, and `.md` files

## Outputs

- `docs/01-business-context/*.md` — Structured business context report with Purpose, Columns (with semantics), Relationships, Business Rules, and Data Quality Observations
- `adr/01-business-context-analyzer/ADR-{NNN}-{slug}.md` — Architecture Decision Record per the `adr/AGENTS.md` template

## Behavior

1. Read all supported files (`.csv`, `.xlsx`, `.md`) from `data/01-raw/`, silently skipping unsupported types.
2. Analyze each dataset's columns to infer business meaning, data types, and quality characteristics.
3. Detect relationships between datasets by matching columns across files and infer cardinality.
4. Generate a structured Markdown report to `docs/01-business-context/` summarizing the analysis.
5. Generate an ADR to `adr/01-business-context-analyzer/` documenting analytical decisions.
6. Sample large `.csv` and `.xlsx` files (first N rows, configurable, default 1000) instead of loading the entire file.

## Boundaries

In scope:
- Reading `.csv`, `.xlsx`, and `.md` files from `data/01-raw/`
- Inferring column semantics and detecting data quality issues
- Identifying relationships between datasets
- Producing structured business context documentation
- Generating Architecture Decision Records

Out of scope:
- Modifying source data in `data/01-raw/`
- Connecting to external databases or APIs
- Producing visualizations or dashboards
- Executing OpenSpec planning tasks
