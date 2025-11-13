--Basic Queries
--Show all customers who live in the state of "California".
SELECT *
FROM customers
WHERE state = 'CA';

--List all orders where total_price > 5000.
SELECT *
FROM orders
WHERE total_price > 5000;

--Find all orders made in the year 2003.
SELECT *
FROM orders
WHERE year = 2003;

--Count the number of orders each customer has made.
SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders;

--Calculate the total sales per product line.
SELECT p.product_line, SUM(o.total_price) AS total_sales
FROM products p
JOIN orders o
ON p.product_code = o.product_code
GROUP BY p.product_line
ORDER BY total_sales;

--List all orders with the customer name and city.
SELECT c.customer_name, c.city, o.*
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

--Find the top 5 customers by total sales
WITH total_sale_cte AS (
	SELECT 
	c.customer_id,
	c.customer_name,
	SUM(o.total_price) AS total_sales
	FROM customers c
	JOIN orders o 
	ON c.customer_id = o.customer_id
	GROUP BY c.customer_id, c.customer_name
)

SELECT customer_id, customer_name, total_sales
FROM total_sale_cte
ORDER BY total_sales DESC
LIMIT 5; 

--Show cumulative sales per customer, ordered by order_date
SELECT c.customer_id, c.customer_name, o.order_date, o.total_price,
SUM(o.total_price)
OVER (
	PARTITION BY c.customer_id
	ORDER BY o.order_date
) AS cumulative_sales
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;











