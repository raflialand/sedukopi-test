# ADR-002: Data Model Architecture

## Status

Accepted

## Context

The Sedukopi Sales operational datasets consist of five CSV files representing the core business entities: `outlets`, `staff`, `menu_items`, `orders`, and `order_details`. The system analysis document needed to model these entities and their relationships in a way that:

- Accurately represents the existing data as captured in the source CSVs
- Provides a clear blueprint for a relational database implementation
- Supports the business operations described in the business context report
- Handles the identified data quality observations (e.g., free-text modifiers, textual manager references, missing customer dimension)
- Produces valid Mermaid ERD syntax that renders correctly in compatible Markdown viewers

Several data modeling approaches were considered:

1. **Single-Table Denormalized** — All data in one wide table; simple but violates normalization principles and creates update anomalies
2. **Full Third Normal Form (3NF)** — Fully normalized with junction tables, surrogate keys, and strict referential integrity; robust but may over-engineer for the current scale
3. **Domain-Driven Aggregate Design** — Entities grouped by business domain (Ordering, Menu, Staff, Outlet) with aggregates and value objects; ideal for microservices but adds complexity
4. **Canonical 3NF with Practical Denormalizations** — Standard normalized tables with strategic denormalizations where business value exists (e.g., snapshots in order_details)
5. **Document-Oriented (NoSQL)** — Store orders as documents with embedded line items; flexible but loses relational integrity

## Decision

We decided to adopt a **Canonical 3NF Relational Model with Practical Denormalizations** for the Sedukopi Sales data architecture. The specific decisions are:

### 1. Five-Entity Relational Schema

The data model uses the five entities as-is from the source CSVs, recognizing them as a clean relational decomposition:

- **`outlets`** — Parent entity for outlet-level attributes
- **`staff`** — Employee records with FK to `outlets`
- **`menu_items`** — Product catalog (reference data)
- **`orders`** — Transaction header with FKs to `outlets` and `staff`
- **`order_details`** — Transaction line items with FKs to `orders` and `menu_items`

### 2. Snapshot Pricing in `order_details`

The `unit_price` column in `order_details` stores the price at order time rather than referencing the live `menu_items.price`. This is a **deliberate denormalization** that ensures historical accuracy of financial records even if menu prices change.

### 3. String-Based Primary Keys

All primary keys use formatted string identifiers (`OUT001`, `STF001`, `ITEM001`, `ORD00001`, `DTL00001`) consistent with the source data. This provides human-readable identifiers that encode entity type prefixes, which is common in Indonesian POS systems.

### 4. Relationship Cardinality

All relationships are 1:N (one-to-many):
- `outlets` 1:N `staff`
- `outlets` 1:N `orders`
- `staff` 1:N `orders`
- `orders` 1:N `order_details`
- `menu_items` 1:N `order_details`

No many-to-many relationships exist, which simplifies the model significantly.

### 5. Known Deviations from Ideal Normalization

The following pragmatic decisions are documented as known deviations from strict 3NF:

| Entity | Column | Issue | Rationale |
|---|---|---|---|
| `outlets` | `manager_name` | Textual reference instead of FK to `staff` | Legacy data format; see Recommendation 3 in the system analysis |
| `order_details` | `notes` | Free-text modifiers instead of structured modifiers table | 14.7% usage rate does not yet justify a separate normalized table |

## Consequences

### Positive

- **Clean separation of concerns** — Each entity represents a distinct business domain, making the model easy to understand and maintain
- **Referential integrity** — The 1:N relationships with explicit foreign keys ensure data consistency
- **Historical accuracy** — Snapshot pricing in `order_details` ensures financial reports are accurate regardless of future price changes
- **Query efficiency** — The model supports all required business queries (sales by outlet, by menu item, by time period, by staff) with simple JOIN operations
- **Microservices alignment** — The entity boundaries naturally align with the proposed microservice decomposition (Order Service owns orders/order_details, Menu Service owns menu_items, etc.)

### Negative

- **No customer dimension** — The model cannot track customer identity or loyalty without adding a new entity
- **Textual manager reference** — Reporting on manager assignments requires name-matching rather than a direct FK join
- **Unstructured modifiers** — Analytics on modifier popularity requires text parsing of the `notes` column
- **No audit timestamps** — The model lacks `created_at`/`updated_at` columns for operational auditing

### Risks

- If order volumes grow significantly (e.g., 100,000+ orders), the current string-based PK format may need to be replaced with integers or UUIDs for performance
- The `total_amount` in `orders` must be manually validated against the sum of `order_details.subtotal` — there is no database-level constraint enforcing this consistency
- Adding a customer dimension later would require data migration and backfilling of historical orders

---

*Related: See [ADR-001-system-analysis-approach.md](ADR-001-system-analysis-approach.md) for the overall analysis methodology.*
