USE sql_practice;

-- Q5: Top 3 customers by total delivered-order spending

SELECT 
	c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
	ON c.customer_id = o.customer_id
JOIN order_items oi
	ON o.order_id = oi.order_id
WHERE o.status = 'DELIVERED'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC
LIMIT 3;