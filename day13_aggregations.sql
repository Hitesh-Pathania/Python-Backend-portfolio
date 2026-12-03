SELECT SUM(amount) AS total_revenue, 
COUNT(*) AS total_orders FROM orders;


SELECT customer_name, 
COUNT(*) AS order_count FROM orders 
GROUP BY customer_name 
ORDER BY customer_name;

SELECT customer_name, SUM(amount) AS revenue FROM orders 
GROUP BY customer_name ORDER BY customer_name;


SELECT customer_name, AVG(amount) AS avg_amount FROM orders 
GROUP BY customer_name 
ORDER BY customer_name;


SELECT product, SUM(amount) AS revenue FROM orders 
GROUP BY product 
ORDER BY revenue DESC;


SELECT product, COUNT(*) AS order_count FROM orders 
GROUP BY product 
ORDER BY order_count DESC;


SELECT status, COUNT(*) AS order_count FROM orders 
GROUP BY status 
ORDER BY order_count DESC;


SELECT customer_name, SUM(amount) AS revenue FROM orders 
GROUP BY customer_name 
HAVING SUM(amount) > 1500;


SELECT TO_CHAR(order_date, 'YYYY-MM') AS month, SUM(amount) AS revenue, COUNT(*) AS order_count FROM orders 
GROUP BY TO_CHAR(order_date, 'YYYY-MM');