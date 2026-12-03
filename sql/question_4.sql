USE sql_practice;

-- Q4: Monthly revenue trend

SELECT 
	DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity* oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi 
	ON o.order_id = oi.order_id
WHERE o.status = 'DELIVERED'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month ASC;
