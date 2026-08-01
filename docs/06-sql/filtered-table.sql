-- table orders
SELECT *
FROM orders
;
--
SELECT order_id,
	outlet_id,
    order_date,
    total_amount,
    payment_method,
    order_type
FROM orders
ORDER BY order_id
;

-- table order_details
SELECT *
FROM order_details
;
--
SELECT detail_id,
	order_id,
    item_id,
    quantity,
    unit_price,
    subtotal
FROM order_details
ORDER BY detail_id
;

-- table menu_items
SELECT *
FROM menu_items
;
--
SELECT item_id,
	`name`,
    category,
    price,
    cost_price
FROM menu_items
WHERE is_available = 'true'
ORDER BY item_id
;

-- table outlets
SELECT *
FROM outlets
;
--
SELECT outlet_id,
	`name`,
    city,
    province,
    seating_capacity
FROM outlets
WHERE status = 'active'
ORDER BY outlet_id
;

--

SELECT od.detail_id, mi.item_id
FROM order_details od
JOIN menu_items mi
	ON od.item_id = mi.item_id
WHERE mi.is_available = 'false'
;

--

SELECT o.order_id, ot.outlet_id
FROM orders o
JOIN outlets ot
	ON o.outlet_id = ot.outlet_id
WHERE ot.status = 'temporarily_closed'
;


