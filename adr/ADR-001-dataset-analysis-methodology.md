# ADR-001: Dataset Analysis Methodology for Sedukopi Business Context

## Status

Accepted

## Context

The business-context-analyzer agent was tasked with analyzing five raw CSV datasets (`outlets.csv`, `staff.csv`, `menu_items.csv`, `orders.csv`, `order_details.csv`) from the Sedukopi coffee shop chain to produce structured business context documentation. The datasets reflect a multi-outlet café business operating across 8 Indonesian cities with 5,000+ transactions spanning ~3.25 years.

The analysis needed to:
1. Infer column semantics and business meaning from raw CSV data
2. Detect relationships and cardinality between tables
3. Identify business rules implicit in the data
4. Assess data quality and integrity
5. Produce a structured business context report and an ADR documenting analytical decisions

Key constraints:
- No external metadata (data dictionary, schema documentation, or business glossary) was available
- All semantics had to be inferred from column names, data patterns, and business domain knowledge
- The analysis must be reproducible and the methodology documented

## Decision

We adopted the following methodology for dataset analysis:

### 1. Column Semantic Analysis

Each column was classified by:
- **Physical type**: Inferred from CSV representation (string, integer, date, boolean)
- **Business meaning**: Derived from column name conventions, value patterns, and domain context
- **Key classification**: PK (primary key) or FK (foreign key) based on naming patterns and value formats (e.g., `OUT001`, `ORD00001`)
- **Constraint discovery**: Unique values, ranges, nullability inferred from data scanning

### 2. Referential Integrity Verification

For every inferred foreign key relationship, we executed full cross-table validation to confirm:
- Every FK value has a matching PK in the parent table
- No orphan records exist
- Relationship cardinality (1:1 vs 1:N) was determined by checking for duplicate FK values in the child table

### 3. Business Rule Discovery

Business rules were extracted by:
- Analyzing value distributions (e.g., payment methods, order types)
- Computing derived fields (subtotal = quantity × unit_price)
- Checking invariant constraints (cost_price < price for all items)
- Identifying status lifecycles (outlet status, staff status)
- Cross-referencing order types against fulfillment logic

### 4. Data Quality Assessment

Quality was evaluated across five dimensions:
- **Completeness**: Missing value detection per column
- **Consistency**: Cross-field validation (e.g., unit_price vs menu price)
- **Integrity**: Foreign key coverage
- **Validity**: Range checks (negative prices, zero quantities)
- **Timeliness**: Date range coverage assessment

### 5. Documentation Outputs

Two artifacts were produced:
- **Business Context Report** (`docs/01-business-context/business-context-report.md`): A structured document covering purpose, column semantics, relationships, business rules, and data quality
- **Architecture Decision Record** (this file): Documenting the analytical methodology and key decisions

### 6. Tooling

Analysis was performed using PowerShell with `Import-Csv` for data loading, `Group-Object` for distribution analysis, `Measure-Object` for aggregation, and custom validation scripts for referential integrity checks. The 5000-order dataset was processed in full (no sampling) due to its manageable size.

## Consequences

### Positive

- **Comprehensive understanding**: The methodology produced a thorough business context report covering all five datasets with no prior documentation
- **Data quality confidence**: Full referential integrity verification confirmed that all cross-table relationships are clean — no orphan records, no missing foreign keys
- **Business rule catalog**: 13 explicit business rules were documented, providing a foundation for downstream analytics, reporting, and system design
- **Actionable recommendations**: Five data quality improvement recommendations were produced, including standardizing order modifiers and formalizing the outlet-manager relationship
- **Reproducible**: The methodology is fully documented and can be re-applied as datasets grow or new tables are added

### Negative

- **Manual analysis effort**: The PowerShell-based approach required custom scripts per analysis task. A schema inference tool or data profiling library (e.g., Great Expectations, Pandas Profiling) could automate parts of this process.
- **No customer dimension**: The current datasets lack a customer dimension table, limiting the depth of business analysis possible (no repeat purchase tracking, no customer lifetime value)
- **Static snapshot**: This analysis represents a point-in-time view. Ongoing data quality monitoring would require automated validation pipelines.

### Risks

- **Inferred semantics may diverge from actual business intent**: Without a formal data dictionary, some column interpretations could be incorrect. For example, `notes` may have structured sub-types we did not detect, or `is_available` may have different semantics (e.g., out-of-stock vs. discontinued).
- **Assumption that unit_price = menu_items.price at order time**: We validated that current values match, but if the menu_items price changes over time, historical unit_price in order_details may differ from the current catalog price — which is actually correct behavior (order snapshot), not an error.
