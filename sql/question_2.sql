USE sql_practice;

-- Q2: Top 5 best-selling products from delivered orders

SELECT 
	oi.product_id, 
    SUM(oi.quantity) AS total_quantity
FROM orders o
JOIN order_items oi
	ON o.order_id = oi.order_id
WHERE o.status = 'DELIVERED'
GROUP BY product_id
ORDER BY total_quantity	DESC
LIMIT 5;