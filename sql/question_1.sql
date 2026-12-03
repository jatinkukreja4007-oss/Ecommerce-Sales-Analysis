USE sql_practice;

-- Q1: Revenue overview
-- Delivered orders only

SELECT 
	SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi 
	ON o.order_id = oi.order_id
WHERE o.status = 'DELIVERED';
