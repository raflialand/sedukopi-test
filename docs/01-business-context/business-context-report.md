# Business Context Report — Sedukopi Sales

## 1. Purpose

This document describes the business context of the **Sedukopi** coffee shop chain based on the analysis of five operational datasets. Sedukopi is a café chain with 20 outlets across major Indonesian cities, serving coffee, non-coffee beverages, food, and snacks. The datasets capture outlet management, staff administration, menu offerings, sales transactions, and order line-item details.

Together, these datasets enable analysis of:
- Sales performance by outlet, time period, payment method, and order type
- Menu item popularity and profitability
- Staff deployment and labor costs
- Outlet operations and capacity utilization
- Customer ordering preferences (dine-in vs. takeaway vs. delivery)

---

## 2. Tables and Column Semantics

### 2.1 `outlets.csv` — Branch/Outlet Registry

| Column | Type | Business Meaning | Notes |
|---|---|---|---|
| `outlet_id` | String (PK) | Unique outlet identifier, format `OUTNNN` | Primary key; 20 outlets |
| `name` | String | Outlet name (location-based branding), e.g. "Sedukopi - Sudirman" | Named after landmark/neighborhood |
| `city` | String | City where outlet operates | 8 cities represented |
| `province` | String | Province of the outlet | E.g. DKI Jakarta, Jawa Barat |
| `address` | String | Full street address | Free-text |
| `manager_name` | String | Current manager of the outlet | One manager per outlet |
| `opening_date` | Date (YYYY-MM-DD) | Date the outlet began operations | Range: 2019-03-15 to 2023-06-01 |
| `status` | String | `active` or `temporarily_closed` | 18 active, 2 temporarily closed (OUT015, OUT018) |
| `seating_capacity` | Integer | Maximum seated customers | Range: 40–70, avg: 55 |

**Summary**: 20 outlets, 18 active, spanning Jakarta Selatan (5), Bandung (3), Surabaya (3), Jakarta Pusat (2), Makassar (2), Medan (2), Yogyakarta (2), Depok (1).

---

### 2.2 `staff.csv` — Employee Records

| Column | Type | Business Meaning | Notes |
|---|---|---|---|
| `staff_id` | String (PK) | Unique staff identifier, format `STFNNN` | Primary key; 120 staff |
| `name` | String | Staff full name | Indonesia naming conventions |
| `role` | String | Job position | Barista (60), Kasir (30), Supervisor (20), Manager (10) |
| `outlet_id` | String (FK → outlets) | Outlet assignment | All references valid |
| `hire_date` | Date (YYYY-MM-DD) | Employment start date | Earliest: 2019-01-11 |
| `monthly_salary` | Integer (IDR) | Monthly salary in Indonesian Rupiah | Range: 2,801,000–7,953,000 |
| `status` | String | Employment status: `active`, `resigned`, `terminated` | 100 active, 15 resigned, 5 terminated |

**Observations**:
- Role pyramid: Barista (50%) → Kasir (25%) → Supervisor (16.7%) → Manager (8.3%)
- Active staff average salary: ~3,751,890 IDR
- Manager salary range: ~6,051,000–7,953,000 IDR
- Supervisors earn ~4,551,000–5,974,000 IDR

---

### 2.3 `menu_items.csv` — Product Catalog

| Column | Type | Business Meaning | Notes |
|---|---|---|---|
| `item_id` | String (PK) | Unique menu item identifier, format `ITEMNNN` | Primary key; 80 items |
| `name` | String | Menu item display name | E.g. "Espresso", "Nasi Goreng Kampung" |
| `category` | String | Product category | Coffee (30), Non-Coffee (20), Makanan (20), Snack (10) |
| `price` | Integer (IDR) | Selling price to customers | Range: 18,000–73,000 IDR |
| `cost_price` | Integer (IDR) | Cost to produce/purchase | Range: 5,000–22,000 IDR |
| `is_available` | Boolean | Whether item is currently for sale | 70 available, 10 unavailable |
| `calories` | Integer | Calorie count per serving | Range: 11–682 kcal |

**Observations**:
- Price range: 18,000 (Cookies Chocochip, Cinnamon Roll) – 73,000 (Croissant Almond, French Toast)
- Average price: ~38,575 IDR
- Margin: all items have cost_price < price (positive margin)
- 10 unavailable items (e.g., French Press, Kopi Susu Gula Aren, Chicken Rice Bowl)
- Calorie tracking suggests nutritional awareness / potential menu labeling compliance

**Category breakdown**:

| Category | Total | Available | Unavailable |
|---|---|---|---|
| Coffee | 30 | 25 | 5 |
| Non-Coffee | 20 | 18 | 2 |
| Makanan | 20 | 18 | 2 |
| Snack | 10 | 9 | 1 |

---

### 2.4 `orders.csv` — Sales Transactions

| Column | Type | Business Meaning | Notes |
|---|---|---|---|
| `order_id` | String (PK) | Unique order identifier, format `ORDNNNNN` | Primary key; 5,000 orders |
| `outlet_id` | String (FK → outlets) | Outlet where order was placed | All references valid |
| `order_date` | Date (YYYY-MM-DD) | Calendar date of order | Range: 2022-01-01 to 2025-03-31 |
| `order_time` | Time (HH:mm:ss) | Time of day the order was placed | 24-hour format |
| `total_amount` | Integer (IDR) | Total transaction value | Avg: ~78,581 IDR; Total: 392,905,000 IDR |
| `payment_method` | String | How customer paid | QRIS (1266), GoPay (1185), OVO (993), Tunai (794), Kartu Debit (762) |
| `order_type` | String | How order was fulfilled | dine_in (2555), takeaway (1479), delivery (966) |
| `staff_id` | String (FK → staff) | Staff who processed the order | All references valid |

**Key business metrics**:
- 5,000 orders over ~3.25 years (2022-01-01 to 2025-03-31)
- Average order value: ~78,581 IDR
- Total revenue recorded: 392,905,000 IDR
- Dine-in dominates at 51.1%, takeaway 29.6%, delivery 19.3%
- Digital payments (QRIS + GoPay + OVO + Kartu Debit) account for 84.1% of transactions
- Cash (Tunai): 15.9%

---

### 2.5 `order_details.csv` — Order Line Items

| Column | Type | Business Meaning | Notes |
|---|---|---|---|
| `detail_id` | String (PK) | Unique line-item identifier, format `DTLNNNNN` | Primary key; 8,123 rows |
| `order_id` | String (FK → orders) | Parent order | All references valid; every order has at least 1 detail |
| `item_id` | String (FK → menu_items) | Menu item purchased | All references valid |
| `quantity` | Integer | Number of units ordered | 1 (79.5%), 2 (15.2%), 3 (5.3%) |
| `unit_price` | Integer (IDR) | Price per unit at time of order | Matches menu_items.price |
| `subtotal` | Integer (IDR) | quantity × unit_price | Computed field |
| `notes` | String | Customer modifiers / special instructions | 14.7% of rows have notes |

**Observed modifiers (notes column)**:
- Temperature: `panas` (hot), `dingin` (cold), `extra hot`
- Ice level: `less ice`, `no ice`
- Sweetness: `tanpa gula` (no sugar), `less sugar`, `gula sedikit` (little sugar)
- Add-ons: `extra shot`, `ekstra creamer`, `tambah whip cream`
- Dietary: `tanpa susu` (no milk)

---

## 3. Entity Relationships

### 3.1 Relationship Diagram (Textual)

```
outlets ────1:N──── staff
outlets ────1:N──── orders
staff ──────1:N──── orders
orders ─────1:N──── order_details
menu_items ─1:N──── order_details
```

### 3.2 Detailed Relationships

| Parent | Child | Foreign Key | Cardinality | Rationale |
|---|---|---|---|---|
| `outlets` | `staff` | `staff.outlet_id` → `outlets.outlet_id` | 1:N | One outlet employs many staff (avg ~6 staff per outlet) |
| `outlets` | `orders` | `orders.outlet_id` → `outlets.outlet_id` | 1:N | One outlet processes many orders |
| `staff` | `orders` | `orders.staff_id` → `staff.staff_id` | 1:N | One staff processes many orders |
| `orders` | `order_details` | `order_details.order_id` → `orders.order_id` | 1:N | One order contains multiple line items (avg ~1.6 items per order) |
| `menu_items` | `order_details` | `order_details.item_id` → `menu_items.item_id` | 1:N | One menu item appears in many order details |

### 3.3 Referential Integrity

All foreign key references are **valid** — there are no orphaned records:
- Every `staff.outlet_id` matches an `outlets.outlet_id`
- Every `orders.outlet_id` matches an `outlets.outlet_id`
- Every `orders.staff_id` matches a `staff.staff_id`
- Every `order_details.order_id` matches an `orders.order_id`
- Every `order_details.item_id` matches a `menu_items.item_id`

---

## 4. Business Rules

### 4.1 Operational Rules

1. **Outlet Status**: Outlets can be `active` or `temporarily_closed`. Closed outlets (OUT015, OUT018) still have staff assignments and historical orders, suggesting temporary closures where operations may resume.
2. **Staff Roles**: Four-tier hierarchy: Manager → Supervisor → Kasir/Cashier → Barista. This is a standard café organizational structure.
3. **Staff Status**: Employees can be `active`, `resigned`, or `terminated`. Terminated staff are a small minority (5 of 120).
4. **Menu Availability**: Items can be toggled unavailable (`is_available = false`) without removal from the catalog, supporting seasonal or supply-driven menu changes.

### 4.2 Transactional Rules

5. **Order Fulfillment**: Three order types — `dine_in`, `takeaway`, `delivery` — with distinct operational workflows.
6. **Payment Methods**: Five accepted methods — QRIS, GoPay, OVO, Kartu Debit, Tunai — digital payments dominate (84.1%).
7. **Line Item Calculation**: `subtotal = quantity × unit_price`. The `unit_price` mirrors the current `menu_items.price` at time of order (snapshot pricing, not live reference).
8. **Order-Level Total**: `orders.total_amount` should equal `SUM(order_details.subtotal)` for the order. This is a critical consistency check for financial reporting.
9. **Order Modifiers**: 14.7% of line items carry customization notes covering temperature, ice level, sweetness, and add-ons — indicating a significant degree of product customization.

### 4.3 Pricing Rules

10. **Positive Margin**: For all 80 menu items, `cost_price < price`, ensuring positive gross margin on every item.
11. **Price Range Consistency**: Snack items (18,000–34,000 IDR) are cheapest; Makanan items (38,000–73,000 IDR) are most expensive, reflecting their higher cost base.

### 4.4 Data Integrity Rules

12. **Every order must have at least one detail line**: Confirmed — all 5,000 orders have corresponding `order_details` entries.
13. **Quantities are positive integers (1–3)**: No zero or negative quantities found.

---

## 5. Data Quality Observations

### 5.1 Strengths

| Aspect | Finding |
|---|---|
| **Referential integrity** | All foreign keys resolve correctly. No orphan records across any relationship. |
| **Completeness** | No missing critical values detected in any table. All columns populated. |
| **Consistency** | `unit_price` in order_details consistently matches `menu_items.price`. No negative amounts, prices, or quantities. |
| **Date coverage** | Orders span a continuous 3.25-year period (Jan 2022 – Mar 2025). |
| **Cardinality validation** | Every order has ≥1 detail line (avg 1.6). All 5,000 orders represented. |

### 5.2 Observations / Potential Issues

| Issue | Detail | Severity |
|---|---|---|
| **Temporarily closed outlets with recent orders** | OUT015 (Yogyakarta) and OUT018 (Makassar) are `temporarily_closed` but have orders in 2024–2025. The closure may have occurred after the order data, or the `status` field may lag. | Low — likely chronological: closure post-dates latest orders. |
| **Notes column is free-text** | 12 unique modifier strings identified. As a free-text field, it may accumulate inconsistent spellings or undocumented values over time. | Medium — consider standardizing to a modifiers lookup table. |
| **No explicit audit timestamps** | Neither `orders` nor `order_details` have `created_at` / `updated_at` timestamps. The `order_date` + `order_time` in `orders` captures transaction time, but system-level auditing is absent. | Low — business-level timestamps suffice for sales analysis. |
| **No customer dimension** | There is no `customers` table. Customer identity, loyalty, and repeat behavior cannot be analyzed from these datasets alone. | Medium — limits CRM and retention analytics. |
| **`outlets.manager_name` is textual** | Manager names are stored as text in the outlets table, while manager identity exists in the staff table. There is no formal FK linking `outlets.manager_name` → `staff.name`. Cross-referencing is fuzzy (name-matching only). | Medium — consider a `manager_staff_id` FK column. |
| **Outlet opening date format** | Clean ISO 8601 dates (YYYY-MM-DD). Consistent. | None |
| **No currency column** | All monetary values are implicitly IDR. If the chain expands internationally, a currency qualifier would be needed. | Low — currently a single-currency operation. |

### 5.3 Recommendations

1. **Standardize order modifiers** — Replace the free-text `notes` column with a structured modifiers table or JSON column with validated values.
2. **Add audit timestamps** — Introduce `created_at` and `updated_at` columns to `orders` and `order_details` for operational auditing.
3. **Formalize outlet manager relationship** — Replace `manager_name` (text) with `manager_staff_id` (FK → `staff.staff_id`).
4. **Consider a customer dimension** — Adding customer profiles would enable loyalty, segmentation, and repeat-purchase analysis.
5. **Monitor temporarily_closed outlets** — Ensure outlet status updates are synchronized with order system cutoffs to prevent ambiguity.

---

## 6. Summary Statistics

| Metric | Value |
|---|---|
| Outlets | 20 (18 active) |
| Staff | 120 (100 active) |
| Menu Items | 80 (70 available) |
| Orders | 5,000 |
| Order Line Items | 8,123 |
| Date Range | 2022-01-01 to 2025-03-31 |
| Total Revenue | 392,905,000 IDR |
| Average Order Value | ~78,581 IDR |
| Cities | 8 (Jakarta Pusat, Jakarta Selatan, Bandung, Surabaya, Yogyakarta, Medan, Makassar, Depok) |
| Payment Methods | QRIS, GoPay, OVO, Tunai, Kartu Debit |
| Order Types | dine_in, takeaway, delivery |
