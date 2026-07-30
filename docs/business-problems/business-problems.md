# Business Problems Catalog — Sedukopi Coffee Chain

> **Catalog of business problems organized by domain, with severity ratings, root causes, and dependency mapping.**

---

## Problem Overview

| ID | Domain | Problem | Severity | Complexity |
|---|---|---|---|---|
| OPS-01 | Operations | 2 Outlets Temporarily Closed — Revenue & Brand Gap | High | Moderate |
| OPS-02 | Operations | No Structured Customization Management | Medium | Low |
| OPS-03 | Operations | Takeaway Packaging & Process Efficiency | Medium | Moderate |
| OPS-04 | Operations | Seating Capacity Utilization Unknown | Medium | Moderate |
| SALES-01 | Sales & Revenue | No Customer Loyalty / Retention System | High | High |
| SALES-02 | Sales & Revenue | Delivery Channel Margin Erosion | High | Moderate |
| SALES-03 | Sales & Revenue | Flat Average Order Value | Medium | Moderate |
| SALES-04 | Sales & Revenue | Revenue Concentration Risk by Outlet | Medium | Moderate |
| STAFF-01 | Staff | Staff Scheduling vs. Demand Mismatch | High | High |
| STAFF-02 | Staff | Manager Assignment Ambiguity | Low | Low |
| STAFF-03 | Staff | Staff Turnover Analysis Gap | Medium | Moderate |
| MENU-01 | Menu/Product | 10 Items Unavailable — Menu Optimization Needed | Medium | Moderate |
| MENU-02 | Menu/Product | No Item-Level Profitability Visibility | High | Low |
| MENU-03 | Menu/Product | Calorie Data Not Leveraged | Low | Low |
| TECH-01 | Technology | No Customer Dimension in Data Model | High | High |
| TECH-02 | Technology | Free-Text Modifiers — Analytics Blind Spot | Medium | Low |
| TECH-03 | Technology | Reporting Queries Impact Live Systems | Medium | Medium |
| TECH-04 | Technology | No Audit Timestamps on Transactions | Low | Low |
| TECH-05 | Technology | No Currency Column — Future Expansion Risk | Low | Low |

---

## Operations Problems

### OPS-01: 2 Outlets Temporarily Closed — Revenue & Brand Gap

| Attribute | Detail |
|---|---|
| **Severity** | High |
| **Domain** | Operations |
| **Complexity** | Moderate |

**Description:** Out of 20 outlets, 2 are `temporarily_closed`: OUT015 (Sedukopi - Sudirman Jogja, Yogyakarta) and OUT018 (Sedukopi - Panakkukang, Makassar). These outlets have staff still assigned (7 staff total) and show order activity in 2024–2025, suggesting closure occurred recently or status is not synchronized. Yogyakarta is a high-traffic student and tourist market; Makassar is the gateway to eastern Indonesia. Their closure represents an estimated 10% of network capacity offline.

**Impacted Metrics:**
- Total addressable market reach
- Revenue potential (est. 10–15% contribution lost)
- Brand presence in Yogyakarta and Makassar
- Staff utilization (7 staff in limbo)

**Root Causes:**
- Underperformance at specific locations
- Lease or regulatory issues
- Insufficient working capital or staffing
- Status synchronization lag between operations and system

**Dependencies:**
- DEP-01: OUT015 and OUT018 financial data needed for closure decision
- DEP-02: Market analysis for reopening feasibility

---

### OPS-02: No Structured Customization Management

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Operations |
| **Complexity** | Low |

**Description:** Currently, 14.7% of order line items include customization modifiers stored as free-text in the `notes` column. While the system accepts these notes, they are unstructured, unvalidated, and difficult to analyze at scale. Examples observed include: `panas` (hot), `dingin` (cold), `less ice`, `no ice`, `tanpa gula` (no sugar), `gula sedikit` (little sugar), `extra shot`, `ekstra creamer`, `tambah whip cream`, `tanpa susu` (no milk).

**Impacted Metrics:**
- Modifier popularity analysis (not possible today)
- Inventory forecasting for modifier ingredients
- Quality consistency across outlets
- Customer satisfaction tracking

**Root Causes:**
- POS system accepts free-text instead of structured modifier options
- No standardization of customization options across outlets

**Dependencies:**
- DEP-03: Requires POS system update
- DEP-04: Menu/recipe standardization

---

### OPS-03: Takeaway Packaging & Process Efficiency

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Operations |
| **Complexity** | Moderate |

**Description:** Takeaway accounts for 29.6% of orders (1,479 orders). Without proper analysis of takeaway-specific operational metrics — packaging cost, average preparation time, order accuracy — the chain may be losing margin and customer satisfaction on nearly one-third of orders.

**Impacted Metrics:**
- Takeaway order accuracy rate
- Packaging cost per order
- Preparation time for takeaway vs. dine-in
- Customer satisfaction scores (if tracked)

**Root Causes:**
- No takeaway-specific operational KPIs tracked
- Packaging supply chain not analyzed
- Staff allocation doesn't distinguish dine-in vs. takeaway workflow

**Dependencies:**
- DEP-05: Requires time-motion study across outlets

---

### OPS-04: Seating Capacity Utilization Unknown

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Operations |
| **Complexity** | Moderate |

**Description:** Seating capacity ranges from 40 to 70 per outlet (avg 55), but no data exists on actual seat utilization rates. Dine-in constitutes 51.1% of orders, meaning seating is a critical resource. Without utilization data, Sedukopi cannot optimize seating layout, identify peak congestion, or right-size new outlets.

**Impacted Metrics:**
- Revenue per seat
- Table turnover rate
- Peak hour congestion
- New outlet sizing decisions

**Root Causes:**
- No table management system
- POS doesn't track table assignment or session duration
- No footfall counters at outlets

**Dependencies:**
- DEP-06: Requires table management system integration

---

## Sales & Revenue Problems

### SALES-01: No Customer Loyalty / Retention System

| Attribute | Detail |
|---|---|
| **Severity** | High |
| **Domain** | Sales & Revenue |
| **Complexity** | High |

**Description:** The most critical gap in Sedukopi's business — there is no `customers` table, no customer IDs, no loyalty program. It is impossible to:
- Identify repeat customers
- Calculate Customer Lifetime Value (CLV)
- Run targeted promotions
- Segment customers by behavior
- Measure retention/churn rates

In a competitive coffee market where customer acquisition cost is high and repeat visits are essential, this is a major competitive disadvantage.

**Impacted Metrics:**
- Customer Lifetime Value (CLV)
- Repeat purchase rate (unknown)
- Customer acquisition cost (cannot calculate)
- Marketing ROI (undeterminable)
- Promotional effectiveness (unmeasurable)

**Root Causes:**
- System designed without customer module
- No loyalty program implemented
- POS captures transactions, not customer identity

**Dependencies:**
- DEP-07: Requires new customer module development
- DEP-08: Requires integration with digital payment identifiers (QRIS, GoPay, OVO)

---

### SALES-02: Delivery Channel Margin Erosion

| Attribute | Detail |
|---|---|
| **Severity** | High |
| **Domain** | Sales & Revenue |
| **Complexity** | Moderate |

**Description:** Delivery accounts for 19.3% of orders (966 orders) with an average order value of ~80,000 IDR — slightly higher than dine-in (~79,000 IDR). However, delivery orders likely incur:
- Third-party platform commission fees (20–30% per order via GoFood/GrabFood)
- Additional packaging costs
- No upsell opportunity (no direct customer interaction)

The higher gross revenue from delivery may hide significantly lower net margins.

**Impacted Metrics:**
- Net margin by channel (dine-in vs. takeaway vs. delivery)
- Platform commission costs (not captured in data)
- Customer acquisition cost through delivery platforms
- Long-term customer value of delivery-acquired customers

**Root Causes:**
- Reliance on third-party delivery platforms
- No direct online ordering channel
- No delivery margin analysis being performed

**Dependencies:**
- SALES-01 — Delivery customer data not captured either
- DEP-09: Requires cost data from delivery platforms

---

### SALES-03: Flat Average Order Value

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Sales & Revenue |
| **Complexity** | Moderate |

**Description:** The average order value is ~78,581 IDR across all orders. While not low, there is no evidence of systematic upselling or bundling strategy. Items like cookies (18,000 IDR) or cinnamon rolls (18,000 IDR) are low-cost, high-margin add-ons that could be automatically suggested with coffee orders.

**Impacted Metrics:**
- Average Order Value (AOV) — currently 78,581 IDR
- Items per order — currently ~1.6
- Add-on attachment rate

**Root Causes:**
- No structured upsell at POS
- No bundling strategy (meal deals, coffee + pastry combos)
- Staff not incentivized for upselling

**Dependencies:**
- DEP-10: Requires POS configuration changes
- DEP-11: Staff training on suggestive selling

---

### SALES-04: Revenue Concentration Risk by Outlet

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Sales & Revenue |
| **Complexity** | Moderate |

**Description:** Jakarta outlets (Jakarta Pusat + Jakarta Selatan = 7 outlets) represent the highest outlet density and likely contribute a disproportionate share of revenue. If economic conditions or competition intensify in Jakarta, overall chain revenue could be significantly impacted.

**Impacted Metrics:**
- Revenue share by city/region
- Revenue per outlet
- Growth rate by region
- Market penetration by city

**Root Causes:**
- Historical Jakarta-centrism in expansion strategy
- Newer outer-island outlets (Medan, Makassar) still maturing

**Dependencies:**
- DEP-12: Requires regional performance benchmark analysis

---

## Staff Problems

### STAFF-01: Staff Scheduling vs. Demand Mismatch

| Attribute | Detail |
|---|---|
| **Severity** | High |
| **Domain** | Staff |
| **Complexity** | High |

**Description:** With 5,000 orders across 18 active outlets over 3.25 years, there is clear demand variability by hour, day, and season. Yet staff scheduling appears static — each outlet has a fixed roster with no alignment to order volume patterns. Outlets may be overstaffed during slow hours and understaffed during peak periods.

**Impacted Metrics:**
- Labor cost as % of revenue
- Orders per staff-hour
- Wait times during peak hours
- Staff overtime costs
- Customer satisfaction during peak (inferred)

**Root Causes:**
- No time-based staffing model
- Staff schedules not informed by data
- No correlation between order volume and shift assignments

**Dependencies:**
- DEP-13: Requires order-by-hour analysis to build demand curves
- DEP-14: Staff availability and skill matrix data

---

### STAFF-02: Manager Assignment Ambiguity

| Attribute | Detail |
|---|---|
| **Severity** | Low |
| **Domain** | Staff |
| **Complexity** | Low |

**Description:** The `outlets.manager_name` field stores the manager's name as free text, while manager records also exist in the `staff` table (role = Manager). There is no formal FK link between these. The manager staff_id can be inferred by name-matching (e.g., Siti Marlina in OUT005 → STF027), but this is unreliable over time.

**Impacted Metrics:**
- Organizational chart accuracy
- Manager accountability tracking
- Succession planning capability

**Root Causes:**
- Legacy data model design
- No normalization of manager reference

**Dependencies:**
- None significant

---

### STAFF-03: Staff Turnover Analysis Gap

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Staff |
| **Complexity** | Moderate |

**Description:** With 20 inactive staff (15 resigned, 5 terminated) out of 120 total, the chain has a ~16.7% turnover rate over 3.25 years (~5.1% annually). However, there is no systematic analysis of:
- Which roles have highest turnover
- Which outlets experience most turnover
- Tenure before resignation
- Correlation between salary and retention
- Exit reasons (not captured)

**Impacted Metrics:**
- Staff turnover rate by role/outlet
- Average tenure
- Replacement cost per staff
- Outlet performance correlation with turnover

**Root Causes:**
- No HR analytics process
- No exit interview data
- Salary benchmarking not performed

**Dependencies:**
- DEP-15: Requires HR data enrichment (exit interviews, satisfaction surveys)

---

## Menu/Product Problems

### MENU-01: 10 Items Unavailable — Menu Optimization Needed

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Menu/Product |
| **Complexity** | Moderate |

**Description:** 10 of 80 menu items (12.5%) are marked as unavailable. While seasonal rotation is common in F&B, such a high percentage suggests potential issues:
- Ingredient supply chain problems (Hazelnut Latte, Kopi Susu Gula Aren)
- Low demand items maintained in catalog (French Press, Jasmine Tea)
- Recipe reformulation in progress

The lack of data on WHY items are unavailable makes it impossible to distinguish between deliberate strategy and operational problems.

**Impacted Metrics:**
- Available SKU count
- Customer disappointment rate (not tracked)
- Supply chain reliability score
- Waste/spoilage costs

**Root Causes:**
- No systematic item performance review process
- Supply chain reliability issues
- Menu decisions not data-driven

**Dependencies:**
- MENU-02 — Profitability data needed for rationalization
- DEP-16: Requires weekly item performance dashboard

---

### MENU-02: No Item-Level Profitability Visibility

| Attribute | Detail |
|---|---|
| **Severity** | High |
| **Domain** | Menu/Product |
| **Complexity** | Low |

**Description:** While gross margin per item can be calculated (price - cost_price), there is no visibility into:
- Which items drive the most revenue
- Which items have highest order frequency
- Item-level contribution margin after accounting for preparation time/labor
- Slow-moving inventory holding costs
- Cross-selling patterns (what items are bought together)

This means menu engineering is done blind.

**Impacted Metrics:**
- Revenue by item
- Gross profit by item
- Order frequency by item
- Contribution margin by item

**Root Causes:**
- No item-level analytics dashboard
- Order data exists but not analyzed dimensionally
- No integration of cost data beyond COGS

**Dependencies:**
- DEP-17: Requires item sales aggregation and visualization

---

### MENU-03: Calorie Data Not Leveraged

| Attribute | Detail |
|---|---|
| **Severity** | Low |
| **Domain** | Menu/Product |
| **Complexity** | Low |

**Description:** Menu items include calorie data (range 11–682 kcal), suggesting nutritional awareness. However, this data is not used for:
- Menu labeling (increasingly required in Indonesia)
- Health-conscious marketing campaigns
- Dietary filtering on POS or delivery platforms
- Customer-facing nutritional information

**Impacted Metrics:**
- Compliance with potential nutrition labeling regulations
- Customer awareness/education
- Differentiation from competitors

**Root Causes:**
- Calorie data collected but not exposed to customers
- No regulatory mandate yet (but coming)

**Dependencies:**
- None urgent — but regulatory awareness needed

---

## Technology Problems

### TECH-01: No Customer Dimension in Data Model

| Attribute | Detail |
|---|---|
| **Severity** | High |
| **Domain** | Technology |
| **Complexity** | High |

**Description:** The data model has no `customers` table. Every transaction is anonymous. This prevents:
- Repeat purchase analysis
- Customer segmentation
- Loyalty program implementation
- Personalized marketing
- Customer lifetime value calculation
- Cohort analysis

This is both a business problem (SALES-01) and a technical debt problem.

**Impacted Metrics:**
- All customer-related metrics (CLV, repeat rate, retention)
- Marketing effectiveness
- Personalization capability

**Root Causes:**
- System was built as transaction-only POS
- Customer module was out of initial scope
- No integration with payment provider APIs for customer identification

**Dependencies:**
- TECH-02, TECH-03, TECH-04 (cumulative technical debt)
- DEP-18: Requires new data model, APIs, and database migration

---

### TECH-02: Free-Text Modifiers — Analytics Blind Spot

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Technology |
| **Complexity** | Low |

**Description:** The `notes` column in `order_details` stores customization instructions as unstructured free text. 14.7% of rows have notes. As order volume grows, this will become increasingly difficult to analyze. Inconsistent spellings (e.g., `ekstra creamer` vs. `extra creamer`) will compound.

**Impacted Metrics:**
- Modifier analytics capability
- Data quality score
- Reporting accuracy on customization trends

**Root Causes:**
- Quick implementation — POS added a notes field instead of modifier options
- No validation or standardization layer
- No migration to structured format planned

**Dependencies:**
- DEP-19: Requires database schema change
- DEP-20: POS frontend update

---

### TECH-03: Reporting Queries Impact Live Systems

| Attribute | Detail |
|---|---|
| **Severity** | Medium |
| **Domain** | Technology |
| **Complexity** | Medium |

**Description:** The Reporting/Analytics Service currently reads directly from the operational databases (order_db, menu_db, outlet_db, staff_db). This means analytical queries compete with transaction processing for database resources — potentially slowing down POS operations during peak hours when reports are run.

**Impacted Metrics:**
- POS transaction latency during reporting
- Report generation speed
- Database CPU/memory utilization

**Root Causes:**
- No dedicated analytics database
- No event-driven data pipeline
- Reporting was an afterthought, not architected

**Dependencies:**
- DEP-21: Requires analytics database deployment (ClickHouse, Redshift, or PostgreSQL replica)
- DEP-22: Event bus implementation (Kafka/RabbitMQ)

---

### TECH-04: No Audit Timestamps on Transactions

| Attribute | Detail |
|---|---|
| **Severity** | Low |
| **Domain** | Technology |
| **Complexity** | Low |

**Description:** The `orders` and `order_details` tables lack `created_at` and `updated_at` audit columns. While `order_date` + `order_time` captures business transaction time, system-level auditing is absent — making debugging, data reconciliation, and change tracking difficult.

**Impacted Metrics:**
- Data reconciliation capability
- Debugging speed for order issues
- Compliance readiness

**Root Causes:**
- Initial schema omitted audit columns
- No ORM-level timestamp configuration

**Dependencies:**
- None significant — low effort fix

---

### TECH-05: No Currency Column — Future Expansion Risk

| Attribute | Detail |
|---|---|
| **Severity** | Low |
| **Domain** | Technology |
| **Complexity** | Low |

**Description:** All monetary values in the database are implicitly Indonesian Rupiah (IDR). If Sedukopi expands internationally (e.g., to Malaysia, Singapore, Timor-Leste), the absence of a currency column will require a data migration.

**Impacted Metrics:**
- International expansion readiness
- Multi-currency reporting capability

**Root Causes:**
- Single-currency assumption during design
- No future-proofing for multi-currency

**Dependencies:**
- None immediate — monitor for expansion plans

---

## Problem Dependency Graph

```
TECH-01 (No Customer Dimension) ──► SALES-01 (No Loyalty System)
                                        │
                                        └──► SALES-02 (Delivery Margin Erosion)
                                        └──► SALES-03 (Flat AOV)

TECH-02 (Free-text Modifiers) ──► OPS-02 (No Structured Customization)

TECH-03 (Reporting Impacts Live) ──► SALES-04 (Revenue Concentration Blindness)
                                        └──► MENU-02 (No Profitability Visibility)

OPS-01 (2 Outlets Closed) ──► SALES-04 (Revenue Concentration)

STAFF-01 (Scheduling Mismatch) ──► OPS-04 (Seating Utilization)
                                        └──► SALES-03 (Flat AOV via poor service)

MENU-01 (Unavailable Items) ──► MENU-02 (Profitability Blindness)
```

### Critical Path

The most impactful chain of problems to address:

1. **TECH-01** (Customer Dimension) → **SALES-01** (Loyalty System) → Revenue growth
2. **MENU-02** (Profitability Visibility) → **MENU-01** (Menu Optimization) → Cost savings
3. **TECH-02** (Modifiers Structure) → **OPS-02** (Customization Mgmt) → Operational efficiency
4. **STAFF-01** (Scheduling) → Sales optimization → Labor cost reduction

---

## Quick Wins (Low Effort, High Impact)

| Problem | Quick Win Action | Effort | Impact |
|---|---|---|---|
| MENU-02 | Build a 1-page item sales dashboard from existing data | 1 day | High |
| TECH-04 | Add audit timestamps to orders/order_details tables | 2 hours | Low-Medium |
| STAFF-02 | Add `manager_staff_id` FK to outlets table | 1 day | Low |
| TECH-02 | Add JSON modifiers column alongside `notes` | 2 days | Medium |
| MENU-03 | Publish calorie info on menu boards | 1 week | Low |

---

## Medium-Term Initiatives

| Problem | Initiative | Timeline | Resources |
|---|---|---|---|
| TECH-01, SALES-01 | Customer module + loyalty program | 3–6 months | Dev team, marketing |
| OPS-01 | Outlet closure analysis & decision | 1–2 months | Operations, finance |
| STAFF-01 | Data-driven staff scheduling system | 2–3 months | Ops, HR, analytics |
| SALES-02 | Delivery channel margin analysis | 2–4 weeks | Finance |
| TECH-03 | Analytics database & event pipeline | 3–4 months | Engineering |

---

## Strategic Bets (Long-Term)

| Problem | Initiative | Timeline | Strategic Value |
|---|---|---|---|
| SALES-01 | Full CRM ecosystem | 6–12 months | Competitive differentiation |
| TECH-03 | Event-driven architecture + data lake | 6–12 months | Scalability, real-time insights |
| OPS-04 | Smart seating & table management | 4–6 months | Revenue per square meter |
| MENU-01 | AI-driven menu optimization | 6–9 months | Margin improvement |

---

*This problem catalog is derived from analysis of 5 datasets, the Business Context Report, and System Analysis Document. Each problem is grounded in observable data patterns, not hypothetical scenarios.*
