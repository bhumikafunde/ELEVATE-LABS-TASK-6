create table order_table (order_item_id serial primary key, order_id int,	product_id int,
product_name varchar, category varchar, order_date date, quantity int,	amount int);

copy order_table from 'D:\INTERSHIP TASK PROJECT\Task 6/order_table.csv' DELIMITER ',' csv HEADER;

SELECT * FROM order_table;

SELECT 
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(*) AS total_orders
FROM order_table
GROUP BY order_month
ORDER BY order_month;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(*) AS total_orders
FROM order_table
GROUP BY order_year, order_month
ORDER BY order_year, order_month;





SELECT
    SUM(amount) AS total_revenue
FROM order_table



SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM order_table;

select * from order_table 
WHERE order_date 
BETWEEN'2023-03-01' AND '2023-05-31';


SELECT * FROM order_table
ORDER BY product_name ASC;



