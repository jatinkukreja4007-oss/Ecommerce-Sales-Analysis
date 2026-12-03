USE sql_practice;

-- Q3: Revenue by product category

SELECT 
	p.category,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi 
	ON o.order_id = oi.order_id
JOIN products p 
	ON oi.product_id = p.product_id
WHERE o.status = 'DELIVERED'
GROUP BY p.category
ORDER BY total_revenue DESC;