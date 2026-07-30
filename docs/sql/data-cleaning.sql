-- DATA CLEANING

-- table orders
#Checking The Column Type
DESCRIBE orders;

#Checking overall data
SELECT *
FROM orders
;

#Checking per column DISTINCT
SELECT DISTINCT payment_method
FROM orders
;

#Checking per column DISTINCT
SELECT DISTINCT order_type
FROM orders
;

#Checking is there any duplicates
WITH row_num_table AS
(
SELECT *,
ROW_NUMBER() OVER(
	PARTITION BY order_id,
		outlet_id,
        order_date,
        order_time,
        total_amount,
        payment_method,
        order_type,
        staff_id
    ORDER BY order_id) AS row_num
FROM orders
)
SELECT *
FROM row_num_table
WHERE row_num > 1
;

#Change order_date Column Type
START TRANSACTION;
	ALTER TABLE orders
    MODIFY COLUMN order_date DATE;
ROLLBACK;
COMMIT;

#Change order_time Column Type
START TRANSACTION;
	ALTER TABLE orders
    MODIFY COLUMN order_time TIME;
ROLLBACK;
COMMIT;

#table orders DONE

-- table order_details
DESCRIBE order_details;

SELECT * 
FROM order_details
;

WITH dupes_check AS
(
SELECT *,
ROW_NUMBER() OVER(
	PARTITION BY detail_id,
		order_id,
        item_id,
        quantity,
        unit_price, 
        subtotal,
        notes
	ORDER BY detail_id) AS row_num
FROM order_details
)
SELECT *
FROM dupes_check
WHERE row_num > 1
;

#order_details DONE

-- table outlets
DESCRIBE outlets;

START TRANSACTION;
	ALTER TABLE outlets
	MODIFY COLUMN opening_date DATE;
ROLLBACK;
COMMIT;

SELECT *
FROM outlets
;

SELECT DISTINCT `name`
FROM outlets
;

SELECT DISTINCT `city`
FROM outlets
;

SELECT DISTINCT `province`
FROM outlets
;

SELECT DISTINCT status
FROM outlets
;

#outlets DONE

-- table staff
DESCRIBE staff;

START TRANSACTION;
	ALTER TABLE staff
	MODIFY COLUMN hire_date DATE;
ROLLBACK;

SELECT *
FROM staff
;

SELECT DISTINCT role
FROM staff
;

SELECT DISTINCT status
FROM staff
;

#table staff DONE

-- table menu_items
DESCRIBE menu_items;

SELECT *
FROM menu_items
;

WITH dupes_check AS
(
SELECT *,
	ROW_NUMBER() OVER(
		PARTITION BY item_id,
			`name`, 
			category,
			price,
			cost_price,
			is_available,
			calories
        ORDER BY item_id) AS row_num
FROM menu_items
)
SELECT *
FROM dupes_check
WHERE row_num > 1
;

#table menu_items DONE