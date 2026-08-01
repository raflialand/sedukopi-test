-- Why does Outlet Sedukopi - Margonda (OUT020) have significantly lower revenue than similar-sized outlets?

SELECT *
FROM outlets
WHERE outlet_id = 'OUT020'
;

SELECT outlet_id, `name`, seating_capacity
FROM outlets
ORDER BY seating_capacity DESC
;

SELECT outlet_id, 
COUNT(order_id) AS total_order
FROM orders
GROUP BY outlet_id
ORDER BY total_order DESC
;

SELECT *
FROM staff
;

SELECT outlet_id,
COUNT(staff_id) AS total_staff
FROM staff
GROUP BY outlet_id
ORDER BY total_staff DESC
;