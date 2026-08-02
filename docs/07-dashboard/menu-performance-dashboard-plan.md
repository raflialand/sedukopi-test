# Menu Performance Dashboard Plan

## Problem
MENU-02 — No Item-Level Profitability Visibility

## Questions Answered
Q08 (top sellers), Q09 (bottom sellers), Q10 (bought together), Q11 (margin by category), Q12 (discontinue items), Q27 (gross profit by category), Q29 (optimal pricing)

## Data Sources
- `data/01-raw/menu_items.csv` — item_id, category, price, cost_price, is_available
- `data/01-raw/order_details.csv` — order_id, item_id, quantity, subtotal
- `data/01-raw/orders.csv` — order_id, order_date

## Pre-computed Tables
| File | Purpose |
|------|---------|
| item-summary.csv | Per-item: revenue, margin, units, ranks, BCG quadrant |
| category-summary.csv | Per-category: revenue, cost, profit, margin % |
| monthly-item-trend.csv | Monthly revenue/orders per item |
| item-pairs.csv | Market basket top 50 pairs |
| bcg-matrix.csv | Scatter-ready: popularity_rank × margin_rank |
| menu-overview-kpi.csv | Summary KPIs |

## Dashboard Layout (4 Tabs)

### Tab 1 — Menu Overview
- KPI cards: total items, avg price, avg margin %, total revenue
- BCG Scatter: popularity_rank vs margin_rank, colored by category
- Top 10 revenue table

### Tab 2 — Category Profitability
- Stacked bar: revenue vs cost vs profit
- Donut: revenue share
- Category KPIs table

### Tab 3 — Item Deep-Dive
- Item selector filter
- Monthly sales trend line
- Item detail card (price, cost, margin, orders)
- Frequently bought with list

### Tab 4 — Menu Rationalization
- BCG quadrant with Dogs highlighted
- Bottom 10 items table
- Unavailable items list (10 items)
- Price × volume scatter

## Implementation
1. Run `blueprints/generate-dashboard-data.py` to produce CSVs
2. Connect CSVs to Tableau (existing `sedukopi-visualization.twb`)
3. Build sheets per tab using the pre-computed fields
