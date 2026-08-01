# ADR-004: Customer Dimension & CRM Service

## Status

Accepted

## Context

The Sedukopi Sales dataset was expanded on 2026-07-30 with two new tables: `customers.csv` (1,800 customer records with membership tiers, contact data, and registration dates) and `orders_customer_link.csv` (3,301 rows linking orders to customers). This resolves the previously documented gap — the system analysis document (v1.0) and ADR-002 explicitly noted "No Customer Dimension" and recommended adding one.

The new data introduces:

- A **customer registry** with tiered membership (Regular / Silver / Gold / Platinum) and lifecycle status (active / inactive)
- An **order-to-customer linkage** table implementing a customers 1:N orders relationship (each order links to at most one customer; a customer may have many orders)
- New analytical potential for loyalty, segmentation, and repeat-purchase analytics (41.8% of linked customers are repeat purchasers)

The architecture must be updated to reflect this new business capability while preserving the established microservices-oriented, domain-driven decomposition documented in ADR-001 and ADR-002.

## Decision

1. **Introduce a `customers` entity and a `orders_customer_link` join table** into the canonical 3NF relational model defined in ADR-002.

2. **Add a Customer Service container** ("Customer Service", Node.js / Go) owning the customer domain: customer registry, membership tiers, and order-to-customer linkage. This follows the existing "single source of truth" principle — no other service writes customer data.

3. **Add a Customer Database container** (PostgreSQL) storing the `customers` table. The `orders_customer_link` table is stored in the Order Database alongside `orders`, because the Order Service is the authoritative owner of order lifecycle data and writes the linkage at order time.

4. **Extend the Order Service** with a Customer Client component that validates and links a customer profile during order creation (via `GET /customers/{id}`) and persists the linkage in `orders_customer_link` when a customer is identified.

5. **Model the link table as a pure join table** with exactly two columns (`order_id` PK/FK, `customer_id` FK) — it carries no extra attributes in the source data. Cardinality: `customers` 1:N `orders_customer_link`, `orders` 1:0..1 `orders_customer_link`.

6. **Keep the customer relationship optional at the order level**: the data shows 34.0% of orders are unlinked, so customer association must not become mandatory in the order creation flow.

## Consequences

### Positive

- **Customer dimension established** — loyalty tiers, segmentation, and repeat-purchase analytics are now possible
- **Consistent with existing architecture** — the Customer Service follows the same container/database pattern as the other domain services
- **Single source of truth preserved** — customer data ownership is unambiguous
- **No migration of historical orders required** — linkage is additive via the join table; existing orders remain valid without a customer

### Negative

- **Partial linkage** — 34.0% of orders cannot be attributed to a customer; analytics on customer behavior are only representative of linked orders
- **Join table overhead** — a separate table adds a JOIN for order-to-customer queries; acceptable at current scale (5,000 orders)
- **Incomplete contact data** — 21.1% missing phone, 40.3% missing email limit CRM capabilities until backfilled

### Risks

- If membership grows, the tier model (currently a static string column) may need normalization into a `tiers` reference table
- The Customer Service introduces a new inter-service dependency in the order path; resilience (caching, fallback) is needed so customer lookup failures do not block order processing
- Customer linkage quality depends on POS capture discipline — operations must enforce customer lookup to raise the 66.0% linkage rate

---

*Related: Extends [ADR-002-data-model-architecture.md](ADR-002-data-model-architecture.md). See [ADR-001-system-analysis-approach.md](ADR-001-system-analysis-approach.md) for the analysis methodology.*
