-- Which outlets generate the highest and lowest revenue?

SELECT *
FROM outlets
WHERE name = 'Sedukopi - Sudirman Jogja' OR name = 'Sedukopi - Panakkukang'
;

SELECT *
FROM orders
WHERE outlet_id = 'OUT015' OR outlet_id = 'OUT018'
;

SELECT ol.outlet_id, ol.name, SUM(od.total_amount) AS revenue
FROM outlets ol
INNER JOIN orders od
	ON od.outlet_id = ol.outlet_id
GROUP BY ol.outlet_id, ol.name
ORDER BY revenue DESC
;