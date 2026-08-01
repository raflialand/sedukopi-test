# sedukopi-sales

Spec-driven analytics project for the **Sedukopi Coffee Chain** — an Indonesian coffee shop with 20 outlets across 8 cities. Built on an OpenSpec foundation, it combines spec-driven agent development with a data-analysis pipeline that turns raw sales datasets into business context, system analysis, profiles, and dashboards.

**Data period:** 2022-01-01 → 2025-03-31 · 5,000 orders · 8,123 line items · 1,800 registered customers · 392,905,000 IDR revenue · 84.1% digital payments

## Source of Truth

- Root routing rules: `AGENTS.md`
- OpenSpec methodology authority: `openspec/AGENTS.md`
- Living requirements library: `openspec/specs/`
- Format contract: `openspec/specs/spec-format/spec.md`
- Agent definitions: `.opencode/agents/`
- ADR conventions: `adr/AGENTS.md`

## Repository Structure

```text
sedukopi-sales/
├── AGENTS.md              # Agent mandate — intent routing and agent registry
├── README.md              # This file — project overview
├── .gitignore
│
├── .opencode/             # Agent configuration directory
│   ├── agents/            # 5 agent definitions (openspec + 4 domain agents)
│   └── package.json       # Plugin dependency declaration
│
├── adr/                   # Architecture Decision Records (numbered agent subfolders)
│   ├── AGENTS.md          # ADR conventions and template
│   ├── 01-business-context-analyzer/  # ADR-001 (dataset analysis methodology)
│   ├── 02-docs-agent/     # ADR-001, ADR-002, ADR-004 (system analysis, data model, customer)
│   └── 03-profile-generator/  # ADR-003 (profile synthesis)
│
├── blueprints/            # Reusable bootstrap & generation scripts
│   ├── 01-agent-blueprints/  # 7 agent design specs (00–06)
│   ├── 02-openspec-blueprint/openspec-blueprint.md  # OpenSpec scaffold manifest
│   └── generate-dashboard-data.py  # Pre-computes dashboard CSVs
│
├── data/                  # Raw + cleaned sales data
│   ├── 01-raw/            # Raw CSVs + customer copies
│   │   ├── outlets.csv, staff.csv, menu_items.csv, orders.csv, order_details.csv
│   │   └── customers.csv, orders_customer_link.csv
│   └── 02-cleaned/        # customers.csv, orders_customer_link.csv,
│                          # cleaned CSVs + consolidated sedukopi-datasets.xlsx
│
├── docs/                  # Analysis documentation pipeline (numbered by creation order)
│   ├── 01-business-context/       # Column semantics, relationships, business rules
│   ├── 02-system-analysis-document/  # C4/flowchart/sequence/ERD Mermaid diagrams
│   ├── 03-business-profile/       # Synthetic business profile + stakeholder analysis
│   ├── 04-business-problems/      # 19 problem catalog with severity/root cause
│   ├── 05-business-questions/     # 32 questions (descriptive→prescriptive) + SQL
│   ├── 06-sql/                    # Data cleaning, marts, and business-question queries
│   ├── 07-bi-tool/                # Tableau workbook (.twb) + dashboard plan
│   ├── 08-dashboard/              # Pre-computed CSVs + menu-performance-dashboard.html
│   ├── 09-stakeholder-discuss/    # Roleplayed discussion session reports
│   └── 10-notes/                  # Working notes
│
├── .vscode/               # Editor config (local MySQL connection for SQLTools)
│
└── openspec/
    ├── AGENTS.md          # Complete methodology authority
    ├── specs/             # 7 canonical capability specs
    │   ├── spec-format/          # Format guardrail all specs must follow
    │   ├── service-capability-template/
    │   ├── archive-safety/
    │   ├── adr/                   # ADR capability spec
    │   ├── business-context-analyzer/
    │   ├── docs-agent/
    │   └── stakeholder-agent/
    └── changes/
        ├── AGENTS.md      # Change proposal generation instructions
        └── archive/       # 7 archived changes (2026-07-20 → 2026-07-28)
```

## Agents

| Agent | Type | Purpose |
| ----- | ---- | ------- |
| `openspec-agent` | Planning | Formalize plans using the OpenSpec methodology (change proposals, spec deltas, archive lifecycle) |
| `business-context-analyzer` | Domain | Analyze raw `data/01-raw/` → structured business context report + ADR |
| `docs-agent` | Domain | Datasets + business context → system analysis document with Mermaid diagrams (C4, flow, sequence, ERD) + ADR |
| `profile-generator` | Domain | Datasets + upstream docs → business profile, problem catalog, business questions + ADR |
| `stakeholder-agent` | Domain | Roleplay the business stakeholder to clarify requirements → timestamped discussion reports |

## Data Pipeline

```text
data/01-raw/ (5 raw CSVs + customer copies)
   │  business-context-analyzer
   ▼
01-business-context/ ───► docs-agent ────► 02-system-analysis-document/ (Mermaid diagrams)
   │  profile-generator        ▲
   ▼                           │
03-business-profile/ ───► stakeholder-agent ────► 09-stakeholder-discuss/ (requirements)
04-business-problems/
05-business-questions/ ─► 06-sql/ ─► 08-dashboard/ ─► menu-performance-dashboard.html + Tableau
```

Each domain agent writes an Architecture Decision Record (`adr/{NN}-<agent>/ADR-NNN-*.md`) and is governed by a canonical spec in `openspec/specs/`. Domain agents never create OpenSpec change proposals — that is `openspec-agent`'s role.

## System Analysis Document (SAD)

Full document: `docs/02-system-analysis-document/sedukopi-system-analysis.md` (v2.0, regenerated by `docs-agent` on 2026-08-01).

The SAD models the **Sedukopi Sales System** — the technology platform managing order, payment, menu, staff, outlet, customer/membership, and reporting operations across the chain.

### Scale & Key Metrics

| Metric | Value |
|---|---|
| Active Outlets | 18 (of 20 total) |
| Staff (Active) | 100 (of 120 total) |
| Menu Items (Available) | 70 (of 80 total) |
| Total Orders | 5,000 |
| Total Line Items | 8,123 |
| Date Range | 2022-01-01 to 2025-03-31 |
| Total Revenue | 392,905,000 IDR |
| Average Order Value | ~78,581 IDR |
| Digital Payment Share | 84.1% |
| Registered Customers | 1,800 (1,528 active) |
| Orders Linked to a Customer | 3,301 (66.0% of orders) |
| Repeat Purchase Rate (linked customers) | 41.8% |
| Avg Orders per Linked Customer | ~2.44 |

### Architecture

The SAD proposes a microservices-oriented architecture in a domain-driven design, with one service per business capability:

| Service | Responsibility |
|---|---|
| **Order Service** | Order creation, lifecycle management, orchestration |
| **Payment Service** | Payment processing, transaction recording, refunds |
| **Menu Service** | Catalog, availability, pricing, nutritional data |
| **Staff Service** | Staff records, roles, outlet assignments |
| **Outlet Service** | Outlet registry, status, capacity |
| **Customer Service** | Customer registry, membership tiers, order-to-customer linkage (CRM) |
| **Reporting/Analytics Service** | Business intelligence, revenue aggregation, trends |
| **POS (Point of Sale)** | Frontend for staff to process customer orders |

Diagrams included: C4 Context, C4 Container, C4 Component (Order Service), Order Fulfillment Flowchart, End-to-End Order Processing Sequence, and ERD — all in Mermaid format.

### Entity Relationship Diagram (ERD)

```mermaid
erDiagram
    outlets ||--o{ staff : employs
    outlets ||--o{ orders : processes
    staff ||--o{ orders : handles
    orders ||--o{ order_details : contains
    menu_items ||--o{ order_details : includes
    customers ||--o{ orders_customer_link : owns
    orders ||--o| orders_customer_link : linked_by

    outlets {
        string outlet_id PK "OUT001-OUT020"
        string name "Outlet name/location"
        string city "City of operation"
        string province "Province"
        string address "Full street address"
        string manager_name "Manager (textual)"
        date opening_date "YYYY-MM-DD"
        string status "active | temporarily_closed"
        int seating_capacity "40-70 seats"
    }

    staff {
        string staff_id PK "STF001-STF120"
        string name "Full name"
        string role "Barista | Kasir | Supervisor | Manager"
        string outlet_id FK "References outlets.outlet_id"
        date hire_date "Employment start"
        int monthly_salary "IDR 2,801,000-7,953,000"
        string status "active | resigned | terminated"
    }

    menu_items {
        string item_id PK "ITEM001-ITEM080"
        string name "Display name"
        string category "Coffee | Non-Coffee | Makanan | Snack"
        int price "Selling price IDR 18,000-73,000"
        int cost_price "Cost price IDR 5,000-22,000"
        boolean is_available "true | false"
        int calories "kcal per serving"
    }

    orders {
        string order_id PK "ORD00001-ORD09999"
        string outlet_id FK "References outlets.outlet_id"
        date order_date "YYYY-MM-DD"
        time order_time "HH:mm:ss"
        int total_amount "Total in IDR"
        string payment_method "QRIS | GoPay | OVO | Tunai | Kartu Debit"
        string order_type "dine_in | takeaway | delivery"
        string staff_id FK "References staff.staff_id"
    }

    order_details {
        string detail_id PK "DTL00001-DTL09999"
        string order_id FK "References orders.order_id"
        string item_id FK "References menu_items.item_id"
        int quantity "1-3 units"
        int unit_price "Price snapshot in IDR"
        int subtotal "quantity x unit_price"
        string notes "Modifiers (optional)"
    }

    customers {
        string customer_id PK "CUS00001-CUS01800"
        string name "Full name"
        string phone "Contact (optional)"
        string email "Contact (optional)"
        string city "City of residence"
        string province "Province"
        string member_tier "Regular | Silver | Gold | Platinum"
        date registration_date "YYYY-MM-DD"
        string status "active | inactive"
    }

    orders_customer_link {
        string order_id PK, FK "References orders.order_id"
        string customer_id FK "References customers.customer_id"
    }
```

### Key Observations

**Strengths:** Full referential integrity (no orphans), complete data, snapshot pricing in `order_details`, 84.1% digital adoption, `is_available` menu flexibility, 14.7% of orders carry customization modifiers, and an established customer dimension — a tiered membership registry (Regular → Platinum) with 41.8% repeat-purchase rate among linked customers.

**Gaps & Top Recommendations:** Partial customer linkage (66.0% of orders attributed; 445 dormant records; 21.1% missing phone / 40.3% missing email), free-text `notes` modifiers, textual manager reference instead of an FK, missing audit timestamps and currency column, and monolithic-like reporting reads. Top priorities: close the customer-linkage gap, enrich contact data, standardize modifiers, formalize outlet managers, automate tier progression, and pursue event-driven architecture + a dedicated analytical database as the long-term direction.

## OpenSpec Model

1. Canonical specs live at `openspec/specs/<capability>/spec.md`.
2. New work starts as a change proposal at `openspec/changes/<change-id>/`.
3. Change proposals include `proposal.md`, `design.md`, `tasks.md`, and delta specs under `specs/<capability>/spec.md`.
4. Delta specs use only `## ADDED` / `## MODIFIED` / `## REMOVED Requirements`.
5. After apply and verification, deltas are merged into canonical specs, then archived at `openspec/changes/archive/<YYYY-MM-DD-slug>/`.

## Spec Writing Rules

All canonical specs and deltas must follow `spec-format`:

- Use `SHALL` for mandatory behavior and `SHOULD` for recommendations.
- Every requirement has at least one `#### Scenario:` block.
- Scenario clauses use bullet format: `- GIVEN`, `- WHEN`, `- THEN`, `- AND`.
- Canonical specs include `## Purpose`, `## Requirements`, `## Boundaries`, and `## Related Code`.

## Key Deliverables

- **Business Context Report** — `docs/01-business-context/business-context-report.md`
- **System Analysis Document** — `docs/02-system-analysis-document/sedukopi-system-analysis.md`
- **Business Profile** — `docs/03-business-profile/business-profile.md` (also `stakeholder-analysis.md`)
- **Problem & Question Catalogs** — `docs/04-business-problems/` and `docs/05-business-questions/`
- **Stakeholder Sessions** — `docs/09-stakeholder-discuss/` (e.g. `2026-07-28-dashboard-priorities-discussion.md`)
- **SQL Workbench** — `docs/06-sql/` (data cleaning, marts, revenue trend, Q&A queries)
- **Menu Performance Dashboard** — `docs/08-dashboard/menu-performance-dashboard.html` + pre-computed CSVs; Tableau plan/workbook under `docs/07-bi-tool/`

## How to Use

1. **Planning:** Invoke `@openspec-agent` to formalize a change — it reads `openspec/changes/AGENTS.md` and generates a new change directory with proposal, design, tasks, and delta specs.
2. **Execution:** Invoke the named domain agent (`@business-context-analyzer`, `@docs-agent`, `@profile-generator`, `@stakeholder-agent`) to regenerate or extend a documentation artifact.
3. **Dashboards:** Re-run `blueprints/generate-dashboard-data.py` to recompute `docs/08-dashboard/*.csv`, then refresh `menu-performance-dashboard.html` or the Tableau workbook.
4. **Regenerate cleaned datasets:** Apply `docs/06-sql/data-cleaning.sql` against the MySQL `sedukopi_shop` schema (see `.vscode/settings.json`).

## Notes

- All methodology guidance is centralized in `openspec/AGENTS.md`.
- Domain/execution agents are NOT OpenSpec agents — they never create change proposals.
- `.vscode/settings.json` contains a local MySQL connection for SQLTools; keep credentials out of version control in shared environments.
