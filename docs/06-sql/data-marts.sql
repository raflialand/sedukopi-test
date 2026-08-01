-- [Table orders] --
SELECT *
FROM orders
;
-- [Table order_details] --
SELECT *
FROM order_details
;
-- [Table menu_items] --
SELECT *
FROM menu_items
;
-- [Table customers] --
SELECT *
FROM customers
;
-- [Table orders_customer_link] --
SELECT *
FROM orders_customer_link
;
-- [Table outlets] --
SELECT *
FROM outlets
;
-- [Table staff] --
SELECT *
FROM staff
;
-- --------------------------------------------------------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------------------------------------------------------
# Q01. Descriptive — What is the monthly revenue trend across all outlets?

-- [Data Marts] --
SELECT YEAR(order_date) AS `year`,
	MONTH(order_date) As `month`,
    SUM(total_amount) AS revenue
FROM orders
GROUP BY `year`, `month`
;

-- [Track Sales MoM with Year Filter] --
WITH per_month_sales AS
(
	SELECT YEAR(order_date) AS `year`,
		MONTH(order_date) As `month`,
		SUM(total_amount) AS revenue
	FROM orders
	GROUP BY `year`, `month`
)
SELECT *
FROM per_month_sales
WHERE year = 2022	#choose year
;
-- --------------------------------------------------------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------------------------------------------------------
# Q02. Descriptive — Which outlets generate the highest and lowest revenue?

-- [Data Marts] --
SELECT ot.outlet_id,
	ot.`name`,
	SUM(o.total_amount) AS revenue
FROM orders o
JOIN outlets ot
	ON o.outlet_id = ot.outlet_id
GROUP BY ot.outlet_id, ot.`name`
ORDER BY outlet_id
;

-- [Outlet with The Highest Revenue] --
WITH revenue_outlet (outlet_id, `name`, revenue) AS
(
	SELECT ot.outlet_id,
		ot.`name`,
		SUM(o.total_amount) AS revenue
	FROM orders o
	JOIN outlets ot
		ON o.outlet_id = ot.outlet_id
	GROUP BY ot.outlet_id, ot.`name`
)
SELECT `name` AS 'outlet', revenue
FROM revenue_outlet
ORDER BY revenue DESC
LIMIT 1
;

-- [Outlet with The Lowest Revenue] --
WITH revenue_outlet (outlet_id, `name`, revenue) AS
(
	SELECT ot.outlet_id,
		ot.`name`,
		SUM(o.total_amount) AS revenue
	FROM orders o
	JOIN outlets ot
		ON o.outlet_id = ot.outlet_id
	GROUP BY ot.outlet_id, ot.`name`
)
SELECT `name` AS 'outlet', revenue
FROM revenue_outlet
ORDER BY revenue ASC
LIMIT 1
;
-- --------------------------------------------------------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------------------------------------------------------
# Q03. Diagnostic — Why does Outlet Sedukopi - Margonda have significantly lower revenue than similar-sized outlets?

-- [Check The Opening Date] -- 
SELECT *
FROM outlets
WHERE opening_date > '2023-01-01'
;

-- [Data Marts] --
SELECT ot.outlet_id,
	ot.`name`,
	ot.seating_capacity,
    COUNT(o.order_id) AS total_order,
    SUM(o.total_amount) AS revenue_per_outlet
FROM outlets ot
LEFT JOIN orders o ON o.outlet_id = ot.outlet_id
GROUP BY ot.outlet_id, ot.`name`, ot.seating_capacity
ORDER BY ot.outlet_id
;

-- [Revenue of 50 Seat Capacity Outlet] --
WITH revenue_outlet AS
(
	SELECT ot.outlet_id,
		ot.`name`,
		ot.seating_capacity,
		COUNT(o.order_id) AS total_order,
		SUM(o.total_amount) AS revenue_per_outlet
	FROM outlets ot
	LEFT JOIN orders o ON o.outlet_id = ot.outlet_id
	GROUP BY ot.outlet_id, ot.`name`, ot.seating_capacity
	ORDER BY ot.outlet_id
)
SELECT *,
revenue_per_outlet / seating_capacity AS revenue_per_seating_capacity
FROM revenue_outlet
WHERE seating_capacity = 50
;

-- [Item Sold Quantity Data Marts per Month] --
SELECT YEAR(o.order_date) AS `year`,
	MONTH(o.order_date) AS `month`,
	ot.outlet_id,
	ot.`name` AS outlet_branch,
    od.item_id,
    mi.`name` AS item_name,
    SUM(od.quantity) AS total_quantity
FROM outlets ot
JOIN orders o ON o.outlet_id = ot.outlet_id
JOIN order_details od ON od.order_id = o.order_id
JOIN menu_items mi ON mi.item_id = od.item_id
GROUP BY od.item_id, 
	YEAR(o.order_date),
    MONTH(o.order_date),
	mi.`name`, 
    ot.outlet_id, 
    ot.`name`
ORDER BY YEAR(o.order_date), MONTH(o.order_date), ot.outlet_id, mi.item_id
;

-- [Comparing Sold Item Quantities] --
WITH quantity_sold_items AS
(
	SELECT YEAR(o.order_date) AS `year`,
		MONTH(o.order_date) AS `month`,
		ot.outlet_id,
		ot.`name` AS outlet_branch,
		od.item_id,
		mi.`name` AS item_name,
		SUM(od.quantity) AS total_quantity
	FROM outlets ot
	JOIN orders o ON o.outlet_id = ot.outlet_id
	JOIN order_details od ON od.order_id = o.order_id
	JOIN menu_items mi ON mi.item_id = od.item_id
	GROUP BY od.item_id, 
		YEAR(o.order_date),
		MONTH(o.order_date),
		mi.`name`, 
		ot.outlet_id, 
		ot.`name`
	ORDER BY YEAR(o.order_date), MONTH(o.order_date), ot.outlet_id, mi.item_id
)
SELECT `year`, outlet_id, outlet_branch, COUNT(total_quantity) AS total_quantity_year
FROM quantity_sold_items
GROUP BY `year`, outlet_id, outlet_branch
ORDER BY `year`, total_quantity_year ASC
;
