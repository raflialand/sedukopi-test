# Q01. Descriptive — What is the monthly revenue trend across all outlets?
SELECT *
FROM orders
;

-- Monthly Revenue Trends

SELECT YEAR(order_date) AS `year`,
	MONTH(order_date) As `month`,
    SUM(total_amount) AS revenue
FROM orders
GROUP BY `year`, `month`
;

# Q02. Descriptive — Which outlets generate the highest and lowest revenue?
SELECT ot.outlet_id,
	ot.`name`,
	SUM(o.total_amount) AS revenue
FROM orders o
JOIN outlets ot
	ON o.outlet_id = ot.outlet_id
GROUP BY ot.outlet_id, ot.`name`
ORDER BY outlet_id
;

-- Highest Outlet Revenue
 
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

-- Lowest Outlet Revenue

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

# Q03. Diagnostic — Why does Outlet Sedukopi - Margonda have significantly lower revenue than similar-sized outlets?

-- The only metric that defines the physical size is seating capacity, so we will check the revenue by seating capacity = 50

SELECT *
FROM orders
;

SELECT *
FROM outlets
;

SELECT ot.outlet_id,
	ot.seating_capacity,
    COUNT(o.order_id) AS total_order,
    SUM(o.total_amount) AS revenue_per_outlet
FROM outlets ot
LEFT JOIN orders o ON o.outlet_id = ot.outlet_id
GROUP BY ot.outlet_id, ot.seating_capacity
ORDER BY ot.outlet_id
;

-- Searching the revenue per seat filtered by seating capacity = 50
-- The fact is, it is OUT020 have the lowest order count, total revenue and revenue per seating, but the gap with the 2nd lowest isn't too high

WITH revenue_outlet AS
(
SELECT ot.outlet_id,
	ot.seating_capacity,
    COUNT(o.order_id) AS total_order,
    SUM(o.total_amount) AS revenue_per_outlet
FROM outlets ot
LEFT JOIN orders o ON o.outlet_id = ot.outlet_id
GROUP BY ot.outlet_id, ot.seating_capacity
ORDER BY ot.outlet_id
)
SELECT *,
revenue_per_outlet / seating_capacity AS revenue_per_seating_capacity
FROM revenue_outlet
WHERE seating_capacity = 50
;

-- Have The Lowest Order Count

SELECT outlet_id, 
	COUNT(order_id) AS order_count, 
	SUM(total_amount) AS revenue
FROM orders
GROUP BY outlet_id
ORDER BY order_count
;

-- Checking the item quantity order to track which item that not sold as many as the other similar sized Margonda outlet
 
SELECT ot.outlet_id,
	ot.`name`,
    od.item_id,
    mi.`name`,
    SUM(od.quantity) AS total_quantity
FROM outlets ot
JOIN orders o ON o.outlet_id = ot.outlet_id
JOIN order_details od ON od.order_id = o.order_id
JOIN menu_items mi ON mi.item_id = od.item_id
GROUP BY od.item_id, mi.`name`, ot.outlet_id, ot.`name`
ORDER BY ot.outlet_id, mi.item_id
;
