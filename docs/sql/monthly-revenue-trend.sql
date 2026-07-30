--  What is the monthly revenue trend across all outlets?

SELECT *
FROM orders
;

SELECT YEAR(order_date) AS year,
	MONTH(order_date) AS month, 
	SUM(total_amount) AS revenue
FROM orders
GROUP BY year, month
;
