# Stakeholder Discussion Session Report

- **Date:** 2026-07-28
- **Session:** Dashboard Priorities & Requirements
- **Stakeholder:** Business Lead / Sales & Operations Owner (Sedukopi Coffee Chain)
- **Analyst:** Data Analyst (unidentified)
- **Status:** Concluded

---

## 1. Session Overview

Initial discussion to clarify the stakeholder's most urgent dashboard needs. The stakeholder described the broader business pain points across Sales Performance, Menu & Product, Operations, and Delivery Channel domains. The analyst asked clarifying questions to narrow scope and prioritize specific dashboard features.

---

## 2. Topics Discussed

### 2.1 Sales Performance Dashboard — Morning Briefing

The stakeholder identified the Sales Performance dashboard as the top priority — a daily health check that can be scanned in under 30 seconds. Three core views were prioritized:

| Priority | View | Rationale |
|---|---|---|
| 1 (Highest) | **Monthly Revenue Trend** — line chart showing total revenue, order count, and AOV month-over-month | No existing view of business trajectory; need to identify growth/decline, seasonality, and impact of outlet closures |
| 2 | **Outlet Performance Leaderboard** — full list of 18 active outlets sorted by revenue per seat | Identify both top performers (benchmarks) and bottom performers (intervention candidates); surface revenue concentration risk across Jakarta vs outer-island outlets |
| 3 | **Revenue by Order Type** — split across dine-in, takeaway, delivery | Suspect delivery net margins are significantly lower than gross revenue suggests (20–30% platform commissions not captured in data) |

### 2.2 Revenue Per Seat Concept

The analyst asked for clarification on "normalize by revenue per seat." The stakeholder explained:

- Revenue per seat = total outlet revenue ÷ seating capacity
- Seating capacities range from **40 to 70 seats** across outlets — a 75% difference
- Raw revenue comparison unfairly favors larger outlets; revenue per seat reveals true operational efficiency
- Example: 70-seat outlet with 300M IDR (4.3M/seat) vs 40-seat outlet with 200M IDR (5M/seat) — smaller outlet is actually more efficient
- Enables fair cross-outlet benchmarking regardless of physical size

### 2.3 Full Leaderboard vs Top N

The analyst asked whether to show all outlets or just top performers. Stakeholder decision:

- **Show all 18 active outlets** (not just top 3/5). Rationale:
  - Bottom performers are equally important for intervention decisions
  - Revenue concentration risk requires seeing the full distribution
  - Temporarily closed outlets (OUT015, OUT018) should be visible with flags
  - 18 rows is highly scannable — no need to truncate

### 2.4 Dashboard Filters

The analyst asked about filtering capabilities. Stakeholder prioritized:

| Filter | Priority | Why |
|---|---|---|
| **Date Range** | Must-have | Primary analytical action — compare periods, QoQ, YoY |
| **City** | Must-have | 8 cities served; enables geographic analysis |
| **Outlet Status** | Nice-to-have | Toggle to show/hide temporarily closed outlets |
| **Order Type** | Deferred | Better suited for a separate analytical view |
| **Payment Method** | Not needed | Irrelevant for daily revenue monitoring |
| **Staff / Item-level** | Not needed | Too granular for this dashboard |

### 2.5 Data Gaps Identified

No action taken, but noted:

- Delivery platform commission fees (GoFood/GrabFood 20–30%) are not captured in the current data model
- Customer identity data is absent — no repeat purchase or loyalty analysis possible
- Table-level tracking does not exist — revenue per seat is a proxy, not true seat utilization

---

## 3. Key Decisions

1. **Dashboard 1 = Morning Briefing** — Three views: monthly trend, outlet leaderboard (revenue per seat), revenue by order type
2. **Full leaderboard** — All 18 active outlets, sorted descending by revenue per seat, with temporally closed outlets flagged
3. **Filters** — Date range (primary), City (secondary), Outlet status toggle (tertiary)
4. **Scope boundary** — Payment method analysis, price optimization, and revenue projections deferred to future sessions

---

## 4. Action Items

| # | Action | Owner | Status |
|---|---|---|---|
| AI-01 | Build Sales Performance Morning Briefing dashboard with 3 core views | Analyst | Pending |
| AI-02 | Implement date range and city filters as primary filter controls | Analyst | Pending |
| AI-03 | Calculate revenue per seat for each active outlet (revenue ÷ seating_capacity) | Analyst | Pending |
| AI-04 | Flag temporarily closed outlets (OUT015, OUT018) with distinct visual treatment | Analyst | Pending |
| AI-05 | Confirm data supports revenue-per-seat calculation without table-level tracking | Analyst | Pending |

---

## 5. Open Questions / Follow-Up Items

- **Delivery margin analysis** — Need to figure out how to estimate net margin without platform commission data. Scope for a separate discussion.
- **Menu profitability dashboard** — The stakeholder flagged this as a "quick win" (item-level margin data already exists) but scope was not discussed. Deferred to future session.
- **Staff scheduling dashboard** — Hourly order volume and staff efficiency analysis is a medium-term need. Not yet scoped.
- **Temporarily closed outlets decision** — Once revenue per seat data is available, schedule a review session for OUT015 and OUT018 closure decision.

---

## 6. Session Summary

Productive first session. The stakeholder appreciated the analyst's push to prioritize, resulting in a focused Dashboard 1 scope that avoids feature bloat. The stakeholder emphasized **"3 great dashboards that drive decisions over 20 mediocre ones nobody looks at."** The analyst will proceed with building the Morning Briefing dashboard and return with questions or a prototype.

---

*Report generated by stakeholder-agent on 2026-07-28.*
