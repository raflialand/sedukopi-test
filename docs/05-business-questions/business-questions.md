# Business Questions — Sedukopi Coffee Chain

> **30+ business questions organized by domain and analytical category. Each question includes the SQL/data analysis approach and expected business value.**

---

## Question Categorization

| Type | Description | Count |
|---|---|---|
| **Descriptive** | What happened? | 10 |
| **Diagnostic** | Why did it happen? | 10 |
| **Predictive** | What will happen? | 6 |
| **Prescriptive** | What should we do? | 6 |
| **Total** | | **32** |

---

## Domain: Sales Performance

### Q01. Descriptive — What is the monthly revenue trend across all outlets?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | High — Track overall business health month over month |

**SQL/Approach:**
```sql
SELECT 
    DATE_TRUNC('month', order_date) AS month,
    COUNT(DISTINCT order_id) AS order_count,
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 0) AS avg_order_value
FROM orders
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;
```

**Expected Business Value:** Identifies growth trends, seasonal patterns, and anomalies. Enables month-over-month and year-over-year performance monitoring.

---

### Q02. Descriptive — Which outlets generate the highest and lowest revenue?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | High — Identify top/bottom performers for resource allocation |

**SQL/Approach:**
```sql
SELECT 
    o.outlet_id,
    o.name,
    o.city,
    COUNT(DISTINCT ord.order_id) AS order_count,
    SUM(ord.total_amount) AS total_revenue,
    ROUND(AVG(ord.total_amount), 0) AS avg_order_value,
    o.seating_capacity,
    ROUND(SUM(ord.total_amount) / NULLIF(o.seating_capacity, 0), 0) AS revenue_per_seat
FROM outlets o
LEFT JOIN orders ord ON o.outlet_id = ord.outlet_id
WHERE o.status = 'active'
GROUP BY o.outlet_id, o.name, o.city, o.seating_capacity
ORDER BY total_revenue DESC;
```

**Expected Business Value:** Reveals which outlets need support (low revenue) and which serve as benchmarks (high revenue). Revenue per seat normalizes by size.

---

### Q03. Diagnostic — Why does Outlet X have significantly lower revenue than similar-sized outlets?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Intermediate |
| **Value** | High — Root cause analysis for underperforming locations |

**SQL/Approach:**
```sql
-- Compare underperforming outlet vs. peer group
WITH outlet_stats AS (
    SELECT
        o.outlet_id,
        o.name,
        o.city,
        o.seating_capacity,
        COUNT(ord.order_id) AS order_count,
        SUM(ord.total_amount) AS revenue,
        AVG(ord.total_amount) AS avg_order_value,
        MODE() WITHIN GROUP (ORDER BY ord.payment_method) AS top_payment,
        MODE() WITHIN GROUP (ORDER BY ord.order_type) AS top_order_type
    FROM outlets o
    JOIN orders ord ON o.outlet_id = ord.outlet_id
    WHERE o.status = 'active'
    GROUP BY o.outlet_id, o.name, o.city, o.seating_capacity
)
SELECT * FROM outlet_stats
WHERE outlet_id = 'OUTXXX'; -- Replace with target outlet
```

**Expected Business Value:** Pinpoints whether underperformance is due to low traffic, low order value, wrong product mix, or operational issues at a specific location.

---

### Q04. Descriptive — What is the distribution of AOV across order types?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | Medium — Understand channel behavior differences |

**Approach:**
```sql
SELECT 
    order_type,
    COUNT(*) AS order_count,
    ROUND(AVG(total_amount), 0) AS avg_order_value,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY total_amount) AS median_aov,
    MIN(total_amount) AS min_aov,
    MAX(total_amount) AS max_aov,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY order_type
ORDER BY total_revenue DESC;
```

**Expected Business Value:** Reveals which order type generates highest value transactions, informing channel investment priorities.

---

### Q05. Diagnostic — Which payment methods correlate with higher order values?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Beginner |
| **Value** | Medium — Inform payment method promotion strategies |

**Approach:**
```sql
SELECT 
    payment_method,
    COUNT(*) AS transaction_count,
    ROUND(AVG(total_amount), 0) AS avg_order_value,
    ROUND(SUM(total_amount), 0) AS total_revenue,
    ROUND(AVG(total_amount) - (SELECT AVG(total_amount) FROM orders), 0) AS aov_delta
FROM orders
GROUP BY payment_method
ORDER BY avg_order_value DESC;
```

**Expected Business Value:** If digital payments correlate with higher spending, incentivize their use. If cash users also spend high, don't eliminate the option.

---

### Q06. Predictive — What will be the projected revenue for the next quarter?

| Attribute | Detail |
|---|---|
| **Category** | Predictive |
| **Complexity** | Advanced |
| **Value** | High — Budgeting, staffing, and inventory planning |

**Approach:**
```sql
-- Time series forecasting using historical monthly aggregates
WITH monthly_revenue AS (
    SELECT 
        DATE_TRUNC('month', order_date) AS month,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT 
    month,
    revenue,
    AVG(revenue) OVER (ORDER BY month ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING) AS moving_avg_forecast,
    revenue - LAG(revenue, 12) OVER (ORDER BY month) AS yoy_change
FROM monthly_revenue
ORDER BY month DESC;
```

**Expected Business Value:** Enables proactive budgeting, inventory ordering, and staff planning. Moving averages and year-over-year comparisons provide reasonable short-term forecasts.

---

### Q07. Prescriptive — How should we adjust prices to maximize revenue?

| Attribute | Detail |
|---|---|
| **Category** | Prescriptive |
| **Complexity** | Advanced |
| **Value** | High — Direct revenue impact |

**Approach:**
```sql
-- Price elasticity analysis per category
WITH category_stats AS (
    SELECT 
        mi.category,
        mi.price,
        COUNT(od.detail_id) AS order_count,
        SUM(od.quantity) AS units_sold,
        ROUND(AVG(mi.price - mi.cost_price), 0) AS avg_margin
    FROM menu_items mi
    JOIN order_details od ON mi.item_id = od.item_id
    WHERE mi.is_available = TRUE
    GROUP BY mi.category, mi.price
)
SELECT 
    category,
    price,
    units_sold,
    avg_margin,
    (price - LAG(price) OVER (PARTITION BY category ORDER BY price)) AS price_gap,
    (units_sold - LAG(units_sold) OVER (PARTITION BY category ORDER BY price)) AS volume_change
FROM category_stats
ORDER BY category, price;
```

**Expected Business Value:** Identifies price sensitivity within categories. If small price increases don't reduce volume, there's pricing power. If volume drops sharply with price increases, focus on cost reduction instead.

---

## Domain: Menu & Product

### Q08. Descriptive — What are the top 10 best-selling menu items?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | High — Menu engineering, inventory focus |

**Approach:**
```sql
SELECT 
    mi.item_id,
    mi.name,
    mi.category,
    mi.price,
    mi.cost_price,
    (mi.price - mi.cost_price) AS gross_margin,
    COUNT(DISTINCT od.order_id) AS order_count,
    SUM(od.quantity) AS total_units_sold,
    SUM(od.subtotal) AS total_revenue
FROM menu_items mi
JOIN order_details od ON mi.item_id = od.item_id
WHERE mi.is_available = TRUE
GROUP BY mi.item_id, mi.name, mi.category, mi.price, mi.cost_price
ORDER BY total_units_sold DESC
LIMIT 10;
```

**Expected Business Value:** Identifies star products to promote, protect supply for, and use as loss leaders if needed.

---

### Q09. Descriptive — What are the bottom 10 selling items (that are still available)?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | High — Menu rationalization candidates |

**Approach:**
```sql
SELECT 
    mi.item_id,
    mi.name,
    mi.category,
    mi.price,
    COUNT(od.detail_id) AS times_ordered,
    SUM(od.quantity) AS total_units,
    ROUND(AVG(od.quantity), 2) AS avg_qty_per_order
FROM menu_items mi
LEFT JOIN order_details od ON mi.item_id = od.item_id
WHERE mi.is_available = TRUE
GROUP BY mi.item_id, mi.name, mi.category, mi.price
ORDER BY times_ordered ASC
LIMIT 10;
```

**Expected Business Value:** Identifies candidates for removal, seasonal rotation, or promotion to clear inventory.

---

### Q10. Diagnostic — Which items are frequently bought together?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Intermediate |
| **Value** | High — Bundle creation, suggestive selling, layout optimization |

**Approach:**
```sql
-- Market basket analysis
WITH order_pairs AS (
    SELECT 
        a.order_id,
        a.item_id AS item_a,
        b.item_id AS item_b
    FROM order_details a
    JOIN order_details b 
        ON a.order_id = b.order_id 
        AND a.item_id < b.item_id  -- Avoid duplicates and self-pairs
)
SELECT 
    mia.name AS item_a_name,
    mib.name AS item_b_name,
    COUNT(*) AS times_bought_together,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(DISTINCT order_id) FROM orders), 2) AS pct_of_all_orders
FROM order_pairs op
JOIN menu_items mia ON op.item_a = mia.item_id
JOIN menu_items mib ON op.item_b = mib.item_id
GROUP BY mia.name, mib.name
ORDER BY times_bought_together DESC
LIMIT 20;
```

**Expected Business Value:** Discover natural product pairings (e.g., coffee + cookie, nasi goreng + es teh) for bundle deals, menu placement, and cross-selling.

---

### Q11. Diagnostic — Which categories have the highest and lowest profit margins?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Beginner |
| **Value** | Medium — Category-level strategy |

**Approach:**
```sql
SELECT 
    mi.category,
    COUNT(DISTINCT mi.item_id) AS total_items,
    ROUND(AVG(mi.price), 0) AS avg_price,
    ROUND(AVG(mi.cost_price), 0) AS avg_cost,
    ROUND(AVG(mi.price - mi.cost_price), 0) AS avg_margin_idr,
    ROUND(AVG((mi.price - mi.cost_price) * 100.0 / mi.price), 1) AS avg_margin_pct
FROM menu_items mi
WHERE mi.is_available = TRUE
GROUP BY mi.category
ORDER BY avg_margin_pct DESC;
```

**Expected Business Value:** Determines which categories drive profitability. High-margin categories (likely Snacks and Non-Coffee) should be merchandised aggressively.

---

### Q12. Prescriptive — Which items should we discontinue or replace?

| Attribute | Detail |
|---|---|
| **Category** | Prescriptive |
| **Complexity** | Intermediate |
| **Value** | High — Menu optimization for profitability |

**Approach:**
```sql
-- Quadrant analysis: Popularity vs. Profitability
WITH item_performance AS (
    SELECT 
        mi.item_id,
        mi.name,
        mi.category,
        mi.price,
        mi.cost_price,
        (mi.price - mi.cost_price) AS margin,
        COUNT(od.detail_id) AS times_ordered,
        SUM(od.quantity) AS total_units,
        RANK() OVER (ORDER BY COUNT(od.detail_id) DESC) AS popularity_rank,
        RANK() OVER (ORDER BY (mi.price - mi.cost_price) DESC) AS margin_rank
    FROM menu_items mi
    LEFT JOIN order_details od ON mi.item_id = od.item_id
    WHERE mi.is_available = TRUE
    GROUP BY mi.item_id, mi.name, mi.category, mi.price, mi.cost_price
)
SELECT 
    *,
    CASE 
        WHEN popularity_rank <= 20 AND margin_rank <= 20 THEN 'Star — Promote'
        WHEN popularity_rank <= 20 AND margin_rank > 20 THEN 'Plow Horse — Bundle or reprice'
        WHEN popularity_rank > 20 AND margin_rank <= 20 THEN 'Puzzle — Increase exposure'
        ELSE 'Dog — Consider discontinuing'
    END AS strategy
FROM item_performance
ORDER BY popularity_rank;
```

**Expected Business Value:** Flags items in the "Dog" quadrant (low popularity, low margin) for discontinuation, freeing up kitchen capacity and inventory investment.

---

### Q13. Descriptive — How many customization modifiers are applied, and which are most common?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Intermediate |
| **Value** | Medium — Understand customer preferences for recipe/process changes |

**Approach:**
```sql
-- Parse notes for modifier patterns
SELECT 
    notes,
    COUNT(*) AS frequency,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM order_details WHERE notes IS NOT NULL AND notes != ''), 1) AS pct_of_modifiers
FROM order_details
WHERE notes IS NOT NULL AND notes != ''
GROUP BY notes
ORDER BY frequency DESC;
```

**Expected Business Value:** Reveals top customizations (e.g., "less ice", "extra shot") to standardize as menu options. High "extra shot" frequency might warrant a permanent menu line item.

---

## Domain: Operations

### Q14. Descriptive — What is the hourly order volume distribution across the day?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | High — Staff scheduling, peak hour preparation |

**Approach:**
```sql
SELECT 
    EXTRACT(HOUR FROM order_time) AS hour_of_day,
    COUNT(*) AS order_count,
    ROUND(AVG(total_amount), 0) AS avg_order_value,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY EXTRACT(HOUR FROM order_time)
ORDER BY hour_of_day;
```

**Expected Business Value:** Creates the demand curve for staff scheduling. Peak hours need more baristas and cashiers; slow hours can run lean.

---

### Q15. Diagnostic — Is there a day-of-week pattern in order volume and value?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Beginner |
| **Value** | Medium — Promotional planning, staffing by day |

**Approach:**
```sql
SELECT 
    TO_CHAR(order_date, 'Day') AS day_of_week,
    EXTRACT(DOW FROM order_date) AS dow_numeric,
    COUNT(*) AS order_count,
    ROUND(AVG(total_amount), 0) AS avg_order_value,
    SUM(total_amount) AS total_revenue,
    ROUND(SUM(total_amount) / NULLIF(COUNT(DISTINCT order_date), 0), 0) AS revenue_per_day
FROM orders
GROUP BY TO_CHAR(order_date, 'Day'), EXTRACT(DOW FROM order_date)
ORDER BY dow_numeric;
```

**Expected Business Value:** Identifies which days are busiest (likely weekends) and which are slowest. Informs day-specific promotions (e.g., Monday discount, Sunday brunch special).

---

### Q16. Diagnostic — Which outlets show seasonal revenue dips and spikes?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Intermediate |
| **Value** | High — Seasonal planning, inventory management |

**Approach:**
```sql
WITH monthly_outlet AS (
    SELECT 
        o.outlet_id,
        o.name,
        DATE_TRUNC('month', ord.order_date) AS month,
        SUM(ord.total_amount) AS revenue,
        COUNT(ord.order_id) AS order_count
    FROM outlets o
    JOIN orders ord ON o.outlet_id = ord.outlet_id
    WHERE o.status = 'active'
    GROUP BY o.outlet_id, o.name, DATE_TRUNC('month', ord.order_date)
)
SELECT 
    outlet_id,
    name,
    month,
    revenue,
    order_count,
    AVG(revenue) OVER (PARTITION BY outlet_id ORDER BY month ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING) AS rolling_3mo_avg,
    ROUND((revenue - AVG(revenue) OVER (PARTITION BY outlet_id ORDER BY month ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING)) * 100.0 / 
          NULLIF(AVG(revenue) OVER (PARTITION BY outlet_id ORDER BY month ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING), 0), 1) AS pct_change
FROM monthly_outlet
ORDER BY outlet_id, month;
```

**Expected Business Value:** Reveals which outlets are seasonal (e.g., Bandung outlets may dip during rainy season) and helps plan inventory and staffing accordingly.

---

### Q17. Descriptive — What is the distribution of items per order?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | Medium — Understand ordering behavior, product bundling |

**Approach:**
```sql
SELECT 
    items_per_order,
    COUNT(*) AS order_count,
    ROUND(AVG(order_total), 0) AS avg_total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct_of_orders
FROM (
    SELECT 
        od.order_id,
        COUNT(od.detail_id) AS items_per_order,
        SUM(od.subtotal) AS order_total
    FROM order_details od
    GROUP BY od.order_id
) order_stats
GROUP BY items_per_order
ORDER BY items_per_order;
```

**Expected Business Value:** Shows if most orders are single-item (suggest grab-and-go) or multi-item (dine-in groups). Informs upsell targets and menu board design.

---

### Q18. Predictive — Which outlets are at risk of underperforming next month?

| Attribute | Detail |
|---|---|
| **Category** | Predictive |
| **Complexity** | Advanced |
| **Value** | High — Proactive intervention before revenue drops |

**Approach:**
```sql
-- Identify outlets with 2+ consecutive months of declining revenue
WITH monthly_revenue AS (
    SELECT 
        outlet_id,
        DATE_TRUNC('month', order_date) AS month,
        SUM(total_amount) AS revenue
    FROM orders
    GROUP BY outlet_id, DATE_TRUNC('month', order_date)
),
revenue_changes AS (
    SELECT 
        outlet_id,
        month,
        revenue,
        LAG(revenue) OVER (PARTITION BY outlet_id ORDER BY month) AS prev_month_revenue,
        LAG(revenue, 2) OVER (PARTITION BY outlet_id ORDER BY month) AS prev_2month_revenue
    FROM monthly_revenue
)
SELECT 
    outlet_id,
    MAX(month) AS last_month,
    ROUND(AVG(revenue), 0) AS avg_monthly_revenue,
    COUNT(*) AS months_active
FROM revenue_changes
WHERE revenue < prev_month_revenue 
    AND prev_month_revenue < prev_2month_revenue
GROUP BY outlet_id
ORDER BY avg_monthly_revenue ASC;
```

**Expected Business Value:** Flags outlets showing consecutive monthly declines for management attention, marketing support, or operational audit.

---

## Domain: Staff

### Q19. Descriptive — Which staff members process the most orders?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | Medium — Identify top performers, workload distribution |

**Approach:**
```sql
SELECT 
    s.staff_id,
    s.name,
    s.role,
    s.outlet_id,
    o.name AS outlet_name,
    COUNT(ord.order_id) AS orders_processed,
    ROUND(AVG(ord.total_amount), 0) AS avg_order_value,
    SUM(ord.total_amount) AS total_processed_value
FROM staff s
JOIN orders ord ON s.staff_id = ord.staff_id
JOIN outlets o ON s.outlet_id = o.outlet_id
WHERE s.status = 'active'
GROUP BY s.staff_id, s.name, s.role, s.outlet_id, o.name
ORDER BY orders_processed DESC
LIMIT 20;
```

**Expected Business Value:** Reveals workload imbalances. Staff with very low order counts may be underutilized. Staff with very high counts may be at burnout risk.

---

### Q20. Diagnostic — What is the relationship between staff salary and order processing performance?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Intermediate |
| **Value** | Medium — Compensation benchmarking, productivity analysis |

**Approach:**
```sql
SELECT 
    s.role,
    ROUND(AVG(s.monthly_salary), 0) AS avg_salary,
    ROUND(AVG(staff_orders.order_count), 1) AS avg_orders_processed,
    ROUND(AVG(s.monthly_salary) / NULLIF(AVG(staff_orders.order_count), 0), 0) AS cost_per_order
FROM staff s
JOIN (
    SELECT 
        staff_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY staff_id
) staff_orders ON s.staff_id = staff_orders.staff_id
WHERE s.status = 'active'
GROUP BY s.role
ORDER BY cost_per_order;
```

**Expected Business Value:** Calculates cost efficiency by role. If Kasir salary per order is significantly higher than Barista, it may indicate role inefficiency or the need for cross-training.

---

### Q21. Diagnostic — Which outlets have the highest staff turnover, and does it correlate with performance?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Intermediate |
| **Value** | High — Retention strategy, management quality assessment |

**Approach:**
```sql
WITH outlet_turnover AS (
    SELECT 
        s.outlet_id,
        o.name AS outlet_name,
        COUNT(*) FILTER (WHERE s.status IN ('resigned', 'terminated')) AS departed_staff,
        COUNT(*) AS total_staff_ever,
        ROUND(COUNT(*) FILTER (WHERE s.status IN ('resigned', 'terminated')) * 100.0 / COUNT(*), 1) AS turnover_pct
    FROM staff s
    JOIN outlets o ON s.outlet_id = o.outlet_id
    GROUP BY s.outlet_id, o.name
),
outlet_performance AS (
    SELECT 
        outlet_id,
        COUNT(order_id) AS order_count,
        SUM(total_amount) AS total_revenue,
        ROUND(AVG(total_amount), 0) AS avg_order_value
    FROM orders
    GROUP BY outlet_id
)
SELECT 
    t.outlet_name,
    t.turnover_pct,
    p.order_count,
    p.total_revenue,
    p.avg_order_value
FROM outlet_turnover t
JOIN outlet_performance p ON t.outlet_id = p.outlet_id
ORDER BY turnover_pct DESC;
```

**Expected Business Value:** If high-turnover outlets also underperform, management quality or working conditions may be the root cause. Investment in retention at these outlets could yield significant returns.

---

### Q22. Prescriptive — How should we staff each outlet for optimal labor cost?

| Attribute | Detail |
|---|---|
| **Category** | Prescriptive |
| **Complexity** | Advanced |
| **Value** | High — Labor cost optimization (typically 25-35% of F&B revenue) |

**Approach:**
```sql
-- Step 1: Calculate order volume by outlet and hour
-- Step 2: Determine optimal staff count using industry benchcmarks:
--    Peak: 1 Kasir + 2 Barista per 20 orders/hr
--    Normal: 1 Kasir + 1 Barista per 10 orders/hr
--    Slow: 1 person cross-trained per 5 orders/hr
-- Step 3: Compare actual staff count vs. recommended

WITH hourly_demand AS (
    SELECT 
        outlet_id,
        EXTRACT(HOUR FROM order_time) AS hour,
        COUNT(*) AS order_count
    FROM orders
    GROUP BY outlet_id, EXTRACT(HOUR FROM order_time)
),
recommended_staff AS (
    SELECT 
        outlet_id,
        hour,
        order_count,
        CASE 
            WHEN order_count >= 20 THEN 3  -- 1 Kasir + 2 Barista
            WHEN order_count >= 10 THEN 2  -- 1 Kasir + 1 Barista
            WHEN order_count >= 5 THEN 1   -- 1 cross-trained
            ELSE 1                          -- Minimum 1
        END AS recommended_staff_count
    FROM hourly_demand
)
SELECT 
    r.outlet_id,
    o.name AS outlet_name,
    COUNT(DISTINCT s.staff_id) FILTER (WHERE s.status = 'active') AS actual_staff_count,
    ROUND(AVG(r.recommended_staff_count), 1) AS avg_recommended_staff,
    ROUND(AVG(s.monthly_salary), 0) AS avg_salary
FROM recommended_staff r
JOIN outlets o ON r.outlet_id = o.outlet_id
JOIN staff s ON r.outlet_id = s.outlet_id
WHERE o.status = 'active' AND s.status = 'active'
GROUP BY r.outlet_id, o.name;
```

**Expected Business Value:** Identifies overstaffed (wasting labor cost) and understaffed (missing revenue) outlets. Can save 10–20% on labor costs while maintaining service levels.

---

### Q23. Descriptive — What is the staff-to-customer ratio by outlet?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | Medium — Operational efficiency benchmarking |

**Approach:**
```sql
SELECT 
    o.outlet_id,
    o.name,
    o.city,
    COUNT(DISTINCT s.staff_id) FILTER (WHERE s.status = 'active') AS active_staff,
    COUNT(DISTINCT ord.order_id) AS total_orders,
    ROUND(COUNT(DISTINCT ord.order_id) * 1.0 / NULLIF(COUNT(DISTINCT s.staff_id) FILTER (WHERE s.status = 'active'), 0), 0) AS orders_per_staff,
    SUM(ord.total_amount) AS total_revenue,
    ROUND(SUM(ord.total_amount) / NULLIF(COUNT(DISTINCT s.staff_id) FILTER (WHERE s.status = 'active'), 0), 0) AS revenue_per_staff
FROM outlets o
LEFT JOIN staff s ON o.outlet_id = s.outlet_id
LEFT JOIN orders ord ON o.outlet_id = ord.outlet_id
WHERE o.status = 'active'
GROUP BY o.outlet_id, o.name, o.city
ORDER BY orders_per_staff DESC;
```

**Expected Business Value:** Benchmarks staff productivity across outlets. High-performing outlets can serve as models for others.

---

## Domain: Customer & Marketing

### Q24. Descriptive — What is the most common ordering time for delivery vs. dine-in?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | Medium — Understand customer lifestyle patterns |

**Approach:**
```sql
SELECT 
    order_type,
    EXTRACT(HOUR FROM order_time) AS hour,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_type, EXTRACT(HOUR FROM order_time)
ORDER BY order_type, hour;
```

**Expected Business Value:** Dine-in peaks may align with lunch and dinner; delivery may surge during work-from-home hours or rainy periods. Informs marketing timing.

---

### Q25. Predictive — Which customer segments are most valuable (based on inferred behavior)?

| Attribute | Detail |
|---|---|
| **Category** | Predictive |
| **Complexity** | Advanced |
| **Value** | High — Segmentation without explicit customer data |

**Approach:**
```sql
-- Cluster by order behavior (proxy for customer segments)
WITH order_profiles AS (
    SELECT 
        order_id,
        order_type,
        payment_method,
        total_amount,
        EXTRACT(HOUR FROM order_time) AS hour,
        CASE 
            WHEN total_amount < 30000 THEN 'Low'
            WHEN total_amount BETWEEN 30000 AND 80000 THEN 'Mid'
            ELSE 'High'
        END AS spending_tier
    FROM orders
)
SELECT 
    spending_tier,
    order_type,
    payment_method,
    COUNT(*) AS order_count,
    ROUND(AVG(total_amount), 0) AS avg_spend,
    MODE() WITHIN GROUP (ORDER BY hour) AS peak_hour
FROM order_profiles
GROUP BY spending_tier, order_type, payment_method
ORDER BY spending_tier, order_count DESC;
```

**Expected Business Value:** Infers customer segments behaviorally. "High spend + delivery + digital payment" might be premium remote workers. "Mid spend + dine-in + cash" might be local students.

---

### Q26. Prescriptive — How should we design a loyalty program based on observed purchase patterns?

| Attribute | Detail |
|---|---|
| **Category** | Prescriptive |
| **Complexity** | Advanced |
| **Value** | High — Directly actionable for CRM implementation |

**Approach:**
```sql
-- Step 1: Identify frequency proxy by assigning orders to anonymous "sessions"
-- Step 2: Calculate recommended loyalty tiers from spending patterns
WITH order_value_tiers AS (
    SELECT 
        CASE 
            WHEN total_amount >= 150000 THEN 'Premium'
            WHEN total_amount >= 75000 THEN 'Standard'
            ELSE 'Value'
        END AS tier,
        COUNT(*) AS order_count,
        SUM(total_amount) AS total_value,
        ROUND(AVG(total_amount), 0) AS avg_value
    FROM orders
    GROUP BY tier
)
SELECT 
    tier,
    order_count,
    ROUND(order_count * 100.0 / SUM(order_count) OVER (), 1) AS pct_of_orders,
    total_value,
    ROUND(total_value * 100.0 / SUM(total_value) OVER (), 1) AS pct_of_revenue,
    avg_value,
    CASE 
        WHEN tier = 'Premium' THEN 'Points multiplier, free delivery, exclusive items'
        WHEN tier = 'Standard' THEN 'Earn points, birthday reward, welcome drink'
        ELSE 'Welcome offer, stamp card (10th drink free)'
    END AS recommended_program
FROM order_value_tiers;
```

**Expected Business Value:** Provides a ready-to-implement loyalty framework based on actual spending patterns. Premium tier (orders ≥ 150K IDR) represents 20–25% of orders but may drive 40%+ of revenue.

---

## Domain: Finance

### Q27. Descriptive — What is the total gross profit by category?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | High — P&L by category |

**Approach:**
```sql
SELECT 
    mi.category,
    SUM(od.subtotal) AS total_revenue,
    SUM(od.quantity * mi.cost_price) AS total_cost,
    SUM(od.subtotal) - SUM(od.quantity * mi.cost_price) AS gross_profit,
    ROUND((SUM(od.subtotal) - SUM(od.quantity * mi.cost_price)) * 100.0 / NULLIF(SUM(od.subtotal), 0), 1) AS margin_pct,
    SUM(od.quantity) AS units_sold
FROM order_details od
JOIN menu_items mi ON od.item_id = mi.item_id
GROUP BY mi.category
ORDER BY gross_profit DESC;
```

**Expected Business Value:** Reveals true profit contribution by category. A category with high revenue but low margin may need repricing or cost optimization.

---

### Q28. Diagnostic — Are there orders where total_amount doesn't match the sum of line items?

| Attribute | Detail |
|---|---|
| **Category** | Diagnostic |
| **Complexity** | Intermediate |
| **Value** | High — Financial integrity, fraud detection |

**Approach:**
```sql
SELECT 
    ord.order_id,
    ord.outlet_id,
    ord.total_amount AS order_total,
    SUM(od.subtotal) AS calculated_total,
    ord.total_amount - SUM(od.subtotal) AS discrepancy
FROM orders ord
JOIN order_details od ON ord.order_id = od.order_id
GROUP BY ord.order_id, ord.outlet_id, ord.total_amount
HAVING ord.total_amount != SUM(od.subtotal)
ORDER BY ABS(discrepancy) DESC;
```

**Expected Business Value:** Identifies potential data entry errors, pricing inconsistencies, or fraudulent activity. Every IDR of discrepancy represents a hard-dollar financial issue.

---

### Q29. Prescriptive — What is the optimal price point for our best-selling items?

| Attribute | Detail |
|---|---|
| **Category** | Prescriptive |
| **Complexity** | Advanced |
| **Value** | High — Revenue optimization |

**Approach:**
```sql
-- Volume vs. Price analysis for top items
SELECT 
    mi.name,
    mi.category,
    mi.price,
    mi.cost_price,
    COUNT(od.detail_id) AS order_count,
    SUM(od.quantity) AS units_sold,
    (mi.price - mi.cost_price) AS unit_margin,
    SUM(od.subtotal) AS total_revenue,
    SUM(od.quantity) * (mi.price - mi.cost_price) AS total_margin
FROM menu_items mi
JOIN order_details od ON mi.item_id = od.item_id
WHERE mi.is_available = TRUE
GROUP BY mi.name, mi.category, mi.price, mi.cost_price
ORDER BY total_margin DESC
LIMIT 15;
```

**Expected Business Value:** Identifies the most profitable items by total margin contribution, not just margin rate. Informs which items to feature in promotions.

---

## Domain: Technology & Data

### Q30. Descriptive — How many distinct modifier strings exist in the notes column?

| Attribute | Detail |
|---|---|
| **Category** | Descriptive |
| **Complexity** | Beginner |
| **Value** | Medium — Data quality assessment |

**Approach:**
```sql
SELECT 
    notes,
    COUNT(*) AS occurrence_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM order_details WHERE notes IS NOT NULL AND notes != ''), 2) AS pct_share
FROM order_details
WHERE notes IS NOT NULL AND notes != ''
GROUP BY notes
ORDER BY occurrence_count DESC;
```

**Expected Business Value:** Quantifies the complexity of the modifier standardization problem. If there are only a few distinct strings, standardization is quick. If dozens, it's a bigger effort.

---

### Q31. Predictive — How will order volume grow if we add 5 new outlets?

| Attribute | Detail |
|---|---|
| **Category** | Predictive |
| **Advanced** | Advanced |
| **Value** | High — Expansion planning |

**Approach:**
```sql
-- Based on existing outlet ramp-up patterns
WITH outlet_ramp AS (
    SELECT 
        o.outlet_id,
        o.city,
        o.opening_date,
        DATE_TRUNC('month', ord.order_date) AS month,
        COUNT(ord.order_id) AS monthly_orders,
        SUM(ord.total_amount) AS monthly_revenue,
        ROW_NUMBER() OVER (PARTITION BY o.outlet_id ORDER BY DATE_TRUNC('month', ord.order_date)) AS months_since_open
    FROM outlets o
    JOIN orders ord ON o.outlet_id = ord.outlet_id
    GROUP BY o.outlet_id, o.city, o.opening_date, DATE_TRUNC('month', ord.order_date)
)
SELECT 
    months_since_open,
    ROUND(AVG(monthly_orders), 0) AS avg_monthly_orders,
    ROUND(AVG(monthly_revenue), 0) AS avg_monthly_revenue,
    COUNT(DISTINCT outlet_id) AS outlets_in_sample
FROM outlet_ramp
WHERE months_since_open <= 24
GROUP BY months_since_open
ORDER BY months_since_open;
```

**Expected Business Value:** Creates a ramp-up curve showing expected order volume per month after opening. Enables realistic financial forecasting for expansion.

---

### Q32. Prescriptive — What data should we start collecting immediately to enable better decisions?

| Attribute | Detail |
|---|---|
| **Category** | Prescriptive |
| **Complexity** | Advanced |
| **Value** | High — Data strategy roadmap |

**Approach:**
```sql
-- Identify analytical gaps and prioritize data collection
-- This is a meta-question / data strategy, not a SQL query

-- Priority 1: Customer Identity
-- Add to POS: phone number or QRIS loyalty capture
-- "SELECT customer_id, order_id, visit_date, total_spend FROM proposed_customers"

-- Priority 2: Timestamps
-- ALTER TABLE orders ADD COLUMN created_at TIMESTAMP DEFAULT NOW();
-- ALTER TABLE orders ADD COLUMN updated_at TIMESTAMP DEFAULT NOW();

-- Priority 3: Structured Modifiers
-- CREATE TABLE order_modifiers (
--     modifier_id SERIAL PRIMARY KEY,
--     order_detail_id VARCHAR(8) REFERENCES order_details(detail_id),
--     modifier_type VARCHAR(20),  -- 'temperature', 'ice', 'sweetness', 'add_on', 'dietary'
--     modifier_value VARCHAR(50)  -- 'panas', 'less_ice', 'tanpa_gula', 'extra_shot'
-- );

-- Priority 4: Delivery Partner Integration
-- Capture platform_fee, delivery_fee, net_received per delivery order

-- Priority 5: Outlet Manager FK
-- ALTER TABLE outlets ADD COLUMN manager_staff_id VARCHAR(6) REFERENCES staff(staff_id);
```

**Expected Business Value:** A prioritized data collection roadmap ensures that the next data captured has the highest analytical ROI. Customer identity alone unlocks loyalty, retention, and CLV analytics.

---

## Question Coverage Summary

| Domain | Descriptive | Diagnostic | Predictive | Prescriptive | Total |
|---|---|---|---|---|---|
| Sales Performance | Q01, Q02, Q04 | Q03, Q05 | Q06 | Q07 | 7 |
| Menu & Product | Q08, Q09, Q13 | Q10, Q11 | — | Q12 | 5 |
| Operations | Q14, Q17 | Q15, Q16 | Q18 | — | 4 |
| Staff | Q19, Q23 | Q20, Q21 | — | Q22 | 4 |
| Customer & Marketing | Q24 | — | Q25 | Q26 | 3 |
| Finance | Q27 | Q28 | — | Q29 | 3 |
| Technology & Data | Q30 | — | Q31 | Q32 | 3 |
| **Cross-Domain** | | | | | **3** |
| **Total** | **10** | **10** | **6** | **6** | **32** |

---

*All questions are grounded in the actual Sedukopi data model and can be executed against the existing datasets with minimal transformation. Questions are designed to deliver immediate business value ranging from operational cost savings to revenue growth.*
