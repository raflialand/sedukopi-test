# Stakeholder Analysis — Sedukopi Coffee Chain

> **Comprehensive stakeholder identification with goals, pain points, information needs, and power/interest mapping.**

---

## 1. Stakeholder Identification & Mapping

### Stakeholder Register

| ID | Stakeholder | Type | Role in Ecosystem |
|---|---|---|---|
| S01 | **Business Owners / Founders** | Internal | Strategic decision-makers, investors |
| S02 | **CEO / Executive Management** | Internal | Day-to-day leadership, P&L accountability |
| S03 | **Finance & Accounting** | Internal | Financial reporting, cost control, reconciliation |
| S04 | **Operations Director** | Internal | Outlet operations, SOPs, quality control |
| S05 | **Outlet Managers** | Internal | Individual outlet P&L, staff management |
| S06 | **Supervisors** | Internal | Shift supervision, customer service quality |
| S07 | **Baristas** | Internal | Beverage preparation, order fulfillment |
| S08 | **Cashiers (Kasir)** | Internal | Order processing, payment handling |
| S09 | **Customers** | External | End consumers, revenue source |
| S10 | **Delivery Partners** | External | Third-party delivery (GoFood, GrabFood) |
| S11 | **Payment Providers** | External | QRIS, GoPay, OVO, Kartu Debit networks |
| S12 | **Suppliers** | External | Coffee beans, ingredients, packaging |
| S13 | **System Administrators** | Internal | IT infrastructure, system maintenance |
| S14 | **Marketing & Brand Team** | Internal | Campaigns, social media, brand management |
| S15 | **HR / People Operations** | Internal | Hiring, payroll, staff welfare |
| S16 | **Regulators** | External | Tax authorities, food safety, labor law |
| S17 | **Competitors** | External | Other coffee chains (indirect influence) |
| S18 | **Investors / Potential Franchisees** | External | Future capital partners |

---

## 2. Stakeholder Deep-Dive

### S01 — Business Owners / Founders

| Aspect | Detail |
|---|---|
| **Primary Goals** | ROI maximization, brand valuation growth, expansion readiness, sustainable profitability |
| **Pain Points** | No visibility into customer retention and LTV; 2 closed outlets drain resources; limited data-driven decision-making |
| **Information Needs** | Dashboard: Revenue by outlet (daily), profit margins, growth trends, expansion KPIs, customer acquisition cost (currently unmeasured) |
| **Power** | Very High — Strategic control, capital allocation |
| **Interest** | Very High — Personal wealth tied to business success |
| **Engagement** | Monthly board reports, quarterly strategy reviews |

---

### S02 — CEO / Executive Management

| Aspect | Detail |
|---|---|
| **Primary Goals** | 20% YoY revenue growth; improve operational margins from current levels to industry standard (25-30%); expand to 25 outlets by 2027 |
| **Pain Points** | Cannot measure repeat customer rate; no CRM; lacks data to evaluate outlet closure/expansion decisions; can't quantify delivery channel profitability |
| **Information Needs** | Executive dashboard: MRR (Monthly Recurring Revenue trend), AOV, per-outlet P&L, same-store sales growth, staff cost ratio, digital payment adoption % |
| **Power** | Very High — Operational control, team direction |
| **Interest** | Very High — Career performance tied to results |
| **Engagement** | Weekly operations review, monthly financial review |

**Critical Data Needs:**
- Revenue per outlet (current: available)
- Margin by outlet and channel (current: partial — need cost data)
- Customer acquisition cost (current: not tracked)
- Same-store sales growth (current: can calculate but not done systematically)

---

### S03 — Finance & Accounting

| Aspect | Detail |
|---|---|
| **Primary Goals** | Accurate P&L, timely reconciliation, cost control, tax compliance, fraud detection |
| **Pain Points** | No audit timestamps on transactions; manual reconciliation needed if order_total ≠ subtotal sum; 2 closed outlets complicate accounting; no currency column for future expansion |
| **Information Needs** | Daily revenue summary by outlet, discrepancy reports (order total vs. line items), cost of goods sold analysis, labor cost reports, payment provider settlement reports |
| **Power** | High — Budget control, financial oversight |
| **Interest** | High — Directly responsible for accuracy |
| **Engagement** | Daily reconciliation, weekly P&L updates, monthly management reports |

**Critical Data Needs:**
- Order-level total integrity checks (Q28) — some discrepancies may exist
- Item-level cost data integration with actual COGS (beyond standard cost_price)
- Payment gateway settlement reconciliation

---

### S04 — Operations Director

| Aspect | Detail |
|---|---|
| **Primary Goals** | Consistent service quality across 18 outlets; optimize staffing; reduce waste; improve throughput |
| **Pain Points** | 2 closed outlets with unclear reopening timeline; can't analyze seating utilization; delivery orders quality control limited; modifier standardization needed |
| **Information Needs** | Outlet performance rankings, peak hour analysis, staffing optimization model, menu item performance, modifier frequency for process improvement |
| **Power** | High — Day-to-day operational authority |
| **Interest** | High — Directly accountable for outlet performance |
| **Engagement** | Daily operations huddle, weekly cross-outlet reviews |

**Critical Data Needs:**
- Hourly order volume by outlet (Q14) — for staffing optimization
- Item-level sales velocity (Q08, Q09) — for inventory planning
- Modifier frequency (Q13) — for process standardization

---

### S05 — Outlet Managers

| Aspect | Detail |
|---|---|
| **Primary Goals** | Hit monthly revenue targets; maintain staff morale; control food cost; ensure customer satisfaction |
| **Pain Points** | Cannot track their own outlet performance vs. peers; no data on which menu items sell best locally; staff scheduling is guesswork; no customer feedback data |
| **Information Needs** | Their outlet: daily sales, hourly order volume, items sold ranking, staff shift performance, wastage report (not tracked), customer complaints |
| **Power** | Medium — Local operational control |
| **Interest** | High — Bonus/incentive tied to performance |
| **Engagement** | Daily operations, weekly reporting to Operations Director |

**Data Self-Service Needs:**
- A simple outlet manager dashboard would be transformative — showing today's sales vs. yesterday vs. same day last week, top 5 items, current staffing level
- Currently has NO data visibility — runs blind

---

### S06 — Supervisors

| Aspect | Detail |
|---|---|
| **Primary Goals** | Smooth shift operations, quick order fulfillment, quality control |
| **Pain Points** | Manual oversight of barista workflow; no real-time order tracking; can't measure individual throughput; relief management during breaks is ad-hoc |
| **Information Needs** | Real-time POS order queue, staff assignments per shift, current wait times, modifier alerts |
| **Power** | Low-Medium — Shift-level authority |
| **Interest** | Medium — Focused on daily execution |
| **Engagement** | Shift handoffs, daily debriefs |

---

### S07 — Baristas

| Aspect | Detail |
|---|---|
| **Primary Goals** | Prepare quality beverages efficiently; handle customizations correctly; maintain clean station |
| **Pain Points** | Modifiers are free-text notes — easy to miss or misread; no standard recipe guide for customizations; peak hour stress when understaffed |
| **Information Needs** | Incoming order display with highlighted modifiers; recipe reference for less common drinks; peak hour notifications |
| **Power** | Low — Individual contributor |
| **Interest** | Low-Medium — Job performance, tips/satisfaction |
| **Engagement** | Daily standup, training sessions |

---

### S08 — Cashiers (Kasir)

| Aspect | Detail |
|---|---|
| **Primary Goals** | Fast and accurate order processing; correct payment handling; suggestive selling |
| **Pain Points** | No customer recognition (can't identify regulars); no upsell prompts in POS; payment reconciliation at end of shift is manual |
| **Information Needs** | POS fields: customer name (if registered), suggested add-ons based on order items, payment confirmation, shift totals |
| **Power** | Low — Transaction executor |
| **Interest** | Low — Process-focused role |
| **Engagement** | Shift handoffs, training |

---

### S09 — Customers

| Aspect | Detail |
|---|---|
| **Type** | External |

**Customer Persona Matrix:**

| Persona | Demographics | Behavior | Needs |
|---|---|---|---|
| **Urban Professional** | 25-40, office worker, Jakarta/Bandung/Surabaya | Morning coffee run, lunch meetings, afternoon pick-me-up | Speed, consistency, QRIS payment, loyalty rewards |
| **Student** | 18-24, university student, Bandung/Yogyakarta | Study sessions, group hangouts, budget-conscious | Affordable prices, Wi-Fi, power outlets, student discounts |
| **Digital Native** | 20-35, tech-savvy, major cities | Orders via delivery apps, customizes drinks, uses GoPay/OVO | Delivery reliability, menu variety, promo codes |
| **Weekend Family** | 30-50, families, all cities | Weekend brunch, group outings | Kid-friendly menu, spacious seating, parking |
| **Coffee Enthusiast** | 25-45, coffee lover, Jakarta/Bandung | Specialty coffee (V60, Cold Brew), appreciates quality | Manual brew options, bean origin info, barista interaction |

**Primary Goals:**
- Fast, accurate, friendly service
- Consistent quality across all outlets
- Convenient payment options
- Value for money
- Recognition/reward for loyalty (currently absent)

**Pain Points:**
- No loyalty program — no incentive to return vs. competitors
- Customization requests may be missed (free-text notes)
- Inconsistent experience across outlets (likely — no SOP enforcement data)
- No digital ordering app for repeat customers
- Delivery orders lack Sedukopi touch (handled by third parties)

**Power:** High — Customer choice directly drives revenue

**Interest:** Medium — Coffee is a frequent but not essential purchase

**Satisfaction Levers:**
- Implement loyalty program (10th drink free, points system)
- Digital order-ahead functionality
- Consistent QRIS + GoPay + OVO integration
- A mobile app or web ordering portal

---

### S10 — Delivery Partners

| Aspect | Detail |
|---|---|
| **Type** | External |
| **Entities** | GoFood (Gojek), GrabFood (Grab), ShopeeFood |
| **Primary Goals** | Reliable order fulfillment, timely pickup, accurate packaging |
| **Pain Points** | Order accuracy issues due to free-text modifiers; packaging not optimized for delivery (leakage, temperature loss); integration gaps in order handoff |
| **Information Needs** | Order volume forecasts (for driver allocation), peak times, average preparation time, outlet readiness status |
| **Power** | High — Gatekeepers of delivery channel |
| **Interest** | Medium — Sedukopi is one of many restaurant partners |
| **Engagement** | Contractual SLAs, periodic business reviews |

---

### S11 — Payment Providers

| Aspect | Detail |
|---|---|
| **Type** | External |
| **Entities** | QRIS (Bank Indonesia system), GoPay, OVO, Kartu Debit (banks/Visa/Mastercard) |
| **Primary Goals** | Transaction volume growth, reliable processing, fraud prevention |
| **Pain Points** | Settlement discrepancies (manual reconciliation), chargeback handling (no data captured), cash management at outlets |
| **Information Needs** | Transaction volume reports, settlement confirmations, refund tracking |
| **Power** | High — Payment infrastructure |
| **Interest** | Medium — Sedukopi is a merchant among many |
| **Engagement** | Monthly settlements, compliance updates |

---

### S12 — Suppliers

| Aspect | Detail |
|---|---|
| **Type** | External |
| **Entities** | Coffee bean roasters, dairy suppliers, food ingredient distributors, packaging vendors |
| **Primary Goals** | Consistent volume orders, timely payments, long-term contracts |
| **Pain Points** | No demand forecasting data shared by Sedukopi; stockouts of key ingredients (e.g., 10 unavailable menu items may link to supply gaps); seasonal demand changes not communicated |
| **Information Needs** | Sales forecasts, inventory levels (not tracked in provided data), promotional calendars |
| **Power** | Medium — Critical resource dependency |
| **Interest** | Medium-High — Sedukopi is a growth customer |
| **Engagement** | Purchase orders, quarterly reviews |

---

### S13 — System Administrators

| Aspect | Detail |
|---|---|
| **Primary Goals** | System uptime, data integrity, performance, security |
| **Pain Points** | Reporting queries slow down live systems (no dedicated analytics DB); no audit timestamps complicate debugging; free-text modifiers create data quality issues; no customer dimension limits CRM integrations |
| **Information Needs** | System performance metrics, error logs, database size/query performance |
| **Power** | Medium — Technical control |
| **Interest** | Low-Medium — Operational focus |
| **Engagement** | Incident response, scheduled maintenance |

**Technical Pain Points:**
- Reporting Service reads from operational databases
- Need for dedicated analytics platform (ClickHouse/read replica)
- Schema migrations needed: modifiers standardization, customer dimension, audit timestamps

---

### S14 — Marketing & Brand Team

| Aspect | Detail |
|---|---|
| **Primary Goals** | Brand awareness, customer acquisition, campaign ROI, social media engagement |
| **Pain Points** | Cannot target promotions (no customer data); can't measure campaign effectiveness (no repeat purchase tracking); can't segment customers; limited data to create buyer personas |
| **Information Needs** | Customer segments (inferred), popular items for promotion, peak times for ad scheduling, outlet-level traffic for geo-targeting |
| **Power** | Medium — Brand influence, campaign budget |
| **Interest** | High — Data-driven marketing is the goal |
| **Engagement** | Campaign planning, performance reporting |

**Key Data Gaps:**
- No customer email/phone for direct marketing
- No loyalty program to measure campaign ROI
- No social media <> sales correlation data

---

### S15 — HR / People Operations

| Aspect | Detail |
|---|---|
| **Primary Goals** | Recruit and retain quality staff; manage labor costs; ensure compliance |
| **Pain Points** | No staff performance data beyond order count; can't correlate salary with productivity; turnover analysis is manual; no skills matrix for cross-training |
| **Information Needs** | Staff productivity metrics, turnover rates by outlet/role, salary benchmarking, training needs analysis |
| **Power** | Medium — People decisions |
| **Interest** | Medium — Operational support role |
| **Engagement** | Payroll cycle, hiring pipeline, annual reviews |

---

### S16 — Regulators

| Aspect | Detail |
|---|---|
| **Type** | External |
| **Entities** | Indonesian tax authority (DJP), BPOM (food safety), Ministry of Manpower, local government |
| **Primary Goals** | Tax compliance, food safety standards, labor law adherence, business licensing |
| **Pain Points** | No audit data for tax reconciliation; calorie data exists but not displayed (potential labeling regulation); cash transactions may have underreporting risk |
| **Information Needs** | Sales reports, tax filings, food safety certifications, employment records |
| **Power** | Very High — Legal authority, can shut down operations |
| **Interest** | Low — One business among thousands |
| **Engagement** | Periodic filings, audits |

---

### S17 — Competitors

| Aspect | Detail |
|---|---|
| **Type** | External |
| **Entities** | Kopi Kenangan, Fore Coffee, Janji Jiwa, Starbucks Indonesia, local independent cafés |
| **Primary Goals** | Market share growth, customer acquisition |
| **Relevance** | Competitive pressure drives need for loyalty program, digital innovation, and customer experience improvement |
| **Power** | Low-Medium (indirect — market forces) |
| **Interest** | Low — Sedukopi is one competitor |
| **Engagement** | Market research, competitive benchmarking |

---

### S18 — Investors / Potential Franchisees

| Aspect | Detail |
|---|---|
| **Type** | External (future) |
| **Primary Goals** | Growth potential, unit economics, ROI clarity |
| **Pain Points** | No standardized performance data per outlet; can't validate store-level profitability; 2 closed outlets raise concerns |
| **Information Needs** | Per-outlet P&L, same-store growth, customer metrics, market penetration data, expansion roadmap |
| **Power** | High — Capital providers |
| **Interest** | High (if engaged) — Growth stakeholders |
| **Engagement** | Pitch decks, due diligence, board representation |

---

## 3. Power / Interest Grid

```
                      HIGH POWER
                          │
                          │
    S16 — Regulators      │     S01 — Owners/Founders
                          │     S02 — CEO / Exec Mgmt
                          │     S03 — Finance & Acct
                          │     S04 — Ops Director
    S17 — Competitors     │     
    S10 — Delivery Partners│     S18 — Investors/Franchisees
    S11 — Payment Providers│     
                          │     
    ───────────────────────┼──────────────────────────
                          │     
                          │     
    S12 — Suppliers       │     S05 — Outlet Managers
                          │     S14 — Marketing Team
    S13 — Sys Admin       │     S09 — Customers
    S06 — Supervisors     │     
    S07 — Baristas        │     
    S08 — Cashiers        │     
    S15 — HR              │     
                          │     
                      LOW POWER
```

### Quadrant Strategy

| Quadrant | Stakeholders | Engagement Strategy |
|---|---|---|
| **HIGH POWER + HIGH INTEREST** | S01, S02, S03, S04, S18 | **Manage Closely** — Monthly strategic reviews, executive dashboards, involve in major decisions (loyalty program, expansion) |
| **HIGH POWER + LOW INTEREST** | S16 (Regulators), S10 (Delivery), S11 (Payment) | **Keep Satisfied** — Compliance reports, periodic relationship reviews, ensure their needs are met without over-engaging |
| **LOW POWER + HIGH INTEREST** | S05, S09, S14 | **Keep Informed** — Provide outlet dashboards, customer surveys, marketing analytics. Build self-service reporting for these groups |
| **LOW POWER + LOW INTEREST** | S06, S07, S08, S12, S13, S15, S17 | **Monitor** — Regular communication as needed, address specific requests, ensure tools work for them |

---

## 4. Information Needs by Stakeholder

| Stakeholder | What They Need | Current State | Gap | Priority |
|---|---|---|---|---|
| Owners / CEO | Revenue, profit, growth, customer retention | Revenue data exists; profit partial; retention = 0 | **Critical** | P0 |
| Finance | P&L, reconciliation, cost data | Revenue data OK; cost data basic; no reconciliation tool | **High** | P1 |
| Ops Director | Outlet rankings, peak analysis, item performance | Some data exists but no unified dashboard | **High** | P1 |
| Outlet Managers | Daily sales, hourly orders, staff perf, item rankings | **NO visibility** — completely blind | **Critical** | P0 |
| Marketing | Customer segments, campaign ROI, top items | **NO customer data** — impossible to measure | **Critical** | P0 |
| HR | Staff productivity, turnover, salary benchmarks | Basic data exists; no analytics applied | **Medium** | P2 |
| Sys Admin | Performance metrics, data quality | Manual monitoring; no automated alerts | **Medium** | P2 |
| Customers | Loyalty program, order history, rewards | **Nonexistent** — no customer system | **Critical** | P0 |

### Priority Information Products

| Priority | Product | Audience | Value |
|---|---|---|---|
| **P0** | Outlet Manager Dashboard (daily sales, items, staff) | S05 (Outlet Managers) | Immediate operational improvement |
| **P0** | Customer Loyalty Program with basic CRM | S09 (Customers), S02 (CEO) | Revenue retention, competitive necessity |
| **P0** | Marketing Analytics Base (item trends, peak hours) | S14 (Marketing) | Campaign effectiveness |
| **P1** | Executive Dashboard (revenue, margins, same-store) | S01, S02 (Leadership) | Strategic decision-making |
| **P1** | Per-Outlet P&L with cost breakdown | S03 (Finance) | Profitability management |
| **P2** | Staff Productivity & Turnover Dashboard | S15 (HR) | Workforce optimization |
| **P2** | Supply Chain Demand Forecasting | S12 (Suppliers) | Inventory optimization |

---

## 5. Stakeholder Conflict Matrix

| Stakeholders | Potential Conflict | Resolution Approach |
|---|---|---|
| Outlet Manager vs. Ops Director | Manager wants local menu flexibility; Ops wants standardization | Data-driven compromise — test local items in high-performing outlets |
| Finance vs. Marketing | Finance wants margin improvement; Marketing wants promotional discounts | Set up A/B testing framework to measure promotion ROI |
| Baristas vs. Sys Admin | Baristas want simpler modifier entry; Sys Admin wants structured data | Structured modifier dropdowns = win-win |
| Delivery Partners vs. Ops | Delivery wants faster prep; Ops wants quality control | Transaction time SLA monitoring, peak-hour staffing |
| Customers vs. Finance | Customers want lower prices; Finance wants higher margins | Value-engineered menu (premium + affordable options) |

---

## 6. Key Insights for the Profile Generator Agent

1. **Outlet Managers are the most underserved stakeholder** — they have ZERO data visibility despite being closest to operations. A simple daily dashboard would have outsized impact.

2. **Customer data gap is the single biggest missed opportunity** — every competitor with a loyalty program (Kopi Kenangan, Starbucks) has an advantage Sedukopi must address.

3. **The 3 highest-power stakeholders (Owners, CEO, Finance) are data-hungry but lack a unified view** — disconnected spreadsheets and manual compilation waste time.

4. **Operational stakeholders (Managers, Supervisors) need real-time or daily data** — not monthly reports. The system architecture currently doesn't support this.

5. **External stakeholders (Customers, Delivery Partners) have unmet needs that directly impact revenue** — loyalty programs, delivery order accuracy.

6. **The 2 closed outlets create anxiety for Investors and Operations alike** — a transparent analysis of what went wrong and the reopening plan would help.

---

*This stakeholder analysis is based on the Sedukopi dataset structure, business context report, and system analysis document. Stakeholder needs are inferred from data gaps and common F&B industry patterns.*
