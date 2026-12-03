USE sql_practice;

-- Q7: Products that have never appeared in a Delivered order

SELECT
	p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi
	ON p.product_id = oi.product_id
LEFT JOIN orders o
	ON oi.order_id = o.order_id
	AND o.status = 'DELIVERED'
WHERE o.order_id IS NULL