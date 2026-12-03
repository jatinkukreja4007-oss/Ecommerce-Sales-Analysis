USE sql_practice;

-- Q6: Customers who have placed at least 2 Delivered orders

SELECT 
	c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
	ON c.customer_id = o.customer_id
WHERE o.status = 'DELIVERED'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id)> 1
ORDER BY total_orders DESC;